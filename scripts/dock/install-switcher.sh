#!/usr/bin/env bash
set -euo pipefail
umask 077

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
data_home=${XDG_DATA_HOME:-$HOME/.local/share}
bin_home=${XDG_BIN_HOME:-$HOME/.local/bin}
state_home=${XDG_STATE_HOME:-$HOME/.local/state}
backup_dir="$state_home/kalintu-theme/dock-switcher"
desktop_target="$data_home/applications/org.gnome.GTK4ThemeSwitcher.desktop"
command_target="$bin_home/kalintu-theme-device"
mode=${1:---dry-run}

if (( $# > 1 )) || [[ $mode != --dry-run && $mode != --apply ]]; then
    printf 'Usage: %s [--dry-run|--apply]\n' "$0" >&2
    exit 2
fi

printf '%s -> %s\n' "$project/share/applications/org.gnome.GTK4ThemeSwitcher.desktop" "$desktop_target"
printf 'Direct device-mode launcher -> %s\n' "$command_target"
[[ $mode == --apply ]] || exit 0

install -d -m 0700 -- "$backup_dir" "$bin_home"
install -d -m 0755 -- "$data_home/applications"
if [[ -f $desktop_target && ! -e $backup_dir/org.gnome.GTK4ThemeSwitcher.desktop ]]; then
    cp -p -- "$desktop_target" "$backup_dir/org.gnome.GTK4ThemeSwitcher.desktop"
fi
if [[ -f $command_target && ! -e $backup_dir/kalintu-theme-device ]]; then
    cp -p -- "$command_target" "$backup_dir/kalintu-theme-device"
fi
launcher=$(mktemp "$bin_home/.kalintu-theme-device.XXXXXXXX")
trap 'rm -f -- "$launcher"' EXIT
printf '%s\n' \
    '#!/usr/bin/env bash' \
    'set -euo pipefail' \
    "export KALINTU_THEME_PROJECT=$(printf '%q' "$project")" \
    "exec $(printf '%q' "$project/scripts/dock/device-toggle.sh")" > "$launcher"
chmod 0755 -- "$launcher"
mv -T -- "$launcher" "$command_target"
trap - EXIT
printf '%s\n' \
    '[Desktop Entry]' \
    'Type=Application' \
    'Name=Kalintu Theme umschalten' \
    'Comment=Toggle between the light and dark Kalintu desktop profiles' \
    'Icon=preferences-desktop-theme' \
    "Exec=$command_target" \
    'Terminal=false' \
    'StartupNotify=true' \
    'Categories=Settings;DesktopSettings;' \
    'Keywords=theme;toggle;light;dark;' > "$desktop_target"
chmod 0644 -- "$desktop_target"
update-desktop-database "$data_home/applications" 2>/dev/null || true
printf 'Kalintu dock switcher installed.\n'

