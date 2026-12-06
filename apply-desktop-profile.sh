#!/usr/bin/env bash
set -euo pipefail
umask 077

project_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
config_dir=${XDG_CONFIG_HOME:-$HOME/.config}
backup_root=${KALINTU_BACKUP_DIR:-$project_dir/backups}
install -d -m 0700 -- "$backup_root"
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$(id -u)}
export DBUS_SESSION_BUS_ADDRESS=${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}

gnome-shell --version
gnome-extensions list
gnome-extensions list --enabled
test -r /usr/share/gnome-shell/theme/Yaru-dark/gnome-shell.css
test -r /usr/share/themes/Yaru-dark/gtk-3.0/gtk.css
test -r /usr/share/applications/org.gnome.Ptyxis.desktop

backup_dir=$(mktemp -d "$backup_root/profile-before.XXXXXXXX")
printf 'Sicherung: %s\n' "$backup_dir"
dconf dump / > "$backup_dir/dconf.ini"
dconf dump /org/gnome/terminal/legacy/profiles:/ > "$backup_dir/gnome-terminal.ini"
cp -a -- "$config_dir/gtk-3.0" "$config_dir/gtk-4.0" "$backup_dir/"
for terminal_list in xdg-terminals.list gnome-xdg-terminals.list; do
    if [[ -f $config_dir/$terminal_list && ! -L $config_dir/$terminal_list ]]; then
        cp -a -- "$config_dir/$terminal_list" "$backup_dir/"
        : > "$backup_dir/$terminal_list.present"
    fi
done

set_setting() {
    local schema=$1 path=$2 key=$3 value=$4 original
    original=$(dconf read "$path/$key")
    printf '%s\t%s\n' "$path/$key" "${original:-<kein Benutzerwert>}" >> "$backup_dir/original-values.tsv"
    gsettings set "$schema" "$key" "$value"
    gsettings get "$schema" "$key"
}

interface=/org/gnome/desktop/interface
set_setting org.gnome.desktop.interface "$interface" gtk-theme Yaru-dark
set_setting org.gnome.desktop.interface "$interface" icon-theme Yaru-dark
set_setting org.gnome.desktop.interface "$interface" color-scheme prefer-dark
set_setting org.gnome.desktop.interface "$interface" font-name "'Ubuntu 11'"
set_setting org.gnome.desktop.interface "$interface" monospace-font-name "'Ubuntu Mono 13'"
set_setting org.gnome.shell.extensions.user-theme /org/gnome/shell/extensions/user-theme name Yaru-dark

dock=/org/gnome/shell/extensions/dash-to-dock
set_setting org.gnome.shell.extensions.dash-to-dock "$dock" dock-position LEFT
set_setting org.gnome.shell.extensions.dash-to-dock "$dock" dock-fixed true
set_setting org.gnome.shell.extensions.dash-to-dock "$dock" extend-height true
set_setting org.gnome.shell.extensions.dash-to-dock "$dock" show-show-apps-button true

for gtk_dir in "$config_dir/gtk-3.0" "$config_dir/gtk-4.0"; do
    sed -i -e 's/^gtk-application-prefer-dark-theme=.*/gtk-application-prefer-dark-theme=1/' \
        -e 's/^gtk-theme-name=.*/gtk-theme-name=Yaru-dark/' \
        -e 's/^gtk-icon-theme-name=.*/gtk-icon-theme-name=Yaru-dark/' \
        -e 's/^gtk-font-name=.*/gtk-font-name=Ubuntu 11/' "$gtk_dir/settings.ini"
    if [[ -f "$gtk_dir/gtk.css" ]] && grep -Fxq "@import 'colors.css';" "$gtk_dir/gtk.css"; then
        mv -- "$gtk_dir/gtk.css" "$gtk_dir/gtk.css.before-ubuntu"
    fi
done

set_setting org.gnome.Ptyxis /org/gnome/Ptyxis interface-style dark
"$project_dir/scripts/ptyxis/palette.sh" --apply
"$project_dir/scripts/desktop/window-buttons.sh" --apply
printf 'org.gnome.Ptyxis.desktop\n' > "$config_dir/xdg-terminals.list"
shortcut=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0
shortcut_schema=org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$shortcut/
if [[ $(gsettings get "$shortcut_schema" binding) == "'<Control><Alt>t'" ]]; then
    set_setting "$shortcut_schema" "$shortcut" command xdg-terminal-exec
else
    printf 'Strg+Alt+T wurde nicht verändert: custom0 verwendet eine andere Belegung.\n'
fi

gnome-extensions list --enabled
gsettings get org.gnome.desktop.input-sources sources
xdg-terminal-exec --print-id

# Activate the profile backup only after a successful run so an interrupted
# installation can never advertise an incomplete rollback set.
(cd "$backup_dir" &&
    find . -type f ! -name SHA256SUMS -print0 | sort -z |
    xargs -0 sha256sum > SHA256SUMS && sha256sum -c SHA256SUMS)
marker_temp=$(mktemp "$backup_root/.active-profile-backup.XXXXXXXX")
printf '%s\n' "$backup_dir" > "$marker_temp"
mv -T -- "$marker_temp" "$backup_root/active-profile-backup"
