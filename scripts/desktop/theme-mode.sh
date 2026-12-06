#!/usr/bin/env bash
set -euo pipefail
umask 077

projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
konfig=${XDG_CONFIG_HOME:-$HOME/.config}
backup_root=${KALINTU_BACKUP_DIR:-$projekt/backups}
modus=${1:-}
vorschau=${2:---dry-run}
if (( $# > 2 )) || [[ ! $modus =~ ^(dark|light)$ || ! $vorschau =~ ^--(dry-run|apply)$ ]]; then
    printf 'Aufruf: %s dark|light [--dry-run|--apply]\n' "$0" >&2
    exit 2
fi

theme=Yaru
shell_theme=Yaru
gtk_dunkel=0
case $modus in
    dark) theme=Yaru-dark; shell_theme=Yaru-dark; gtk_dunkel=1; farbschema=prefer-dark; ptyxis=dark; palette='Vs Code' ;;
    light) farbschema=prefer-light; ptyxis=light; palette=Ubuntu ;;
esac

# Use only palettes bundled with Ptyxis. Light follows Ubuntu's traditional
# aubergine terminal while dark retains the requested VS Code palette.

icons=$theme
ordner_icons=Kalintu
icon_source="$projekt/assets/icons/$ordner_icons"
icon_target="${XDG_DATA_HOME:-$HOME/.local/share}/icons/$ordner_icons"
test -r "$icon_source/index.theme"
if [[ $vorschau == --apply ]]; then
    install -d -m 0755 -- "$icon_target"
    cp -a -- "$icon_source/." "$icon_target/"
fi
icons=$ordner_icons

test -r "/usr/share/gnome-shell/theme/$shell_theme/gnome-shell.css"
test -r "/usr/share/themes/$theme/gtk-3.0/gtk.css"
if [[ $icons != Kalintu ]]; then
    test -r "/usr/share/icons/$icons/index.theme"
fi

gresource extract "$(command -v ptyxis)" "/org/gnome/Ptyxis/palettes/$palette.palette" >/dev/null
profil=$(gsettings get org.gnome.Ptyxis default-profile-uuid)
profil=${profil//\'/}
if [[ ! $profil =~ ^[[:xdigit:]]{32}$ ]]; then
    printf 'Ptyxis-Standardprofil konnte nicht ermittelt werden.\n' >&2
    exit 1
fi

# Resolve GNOME Terminal's default profile and mirror the selected Ptyxis
# palette so both terminal applications present the same mode-specific colors.
gnome_terminal_schema=org.gnome.Terminal.Legacy.Profile
gnome_terminal_uuid=$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'")
gnome_terminal_path="/org/gnome/terminal/legacy/profiles:/:$gnome_terminal_uuid"
gnome_terminal_palette=$(gresource extract "$(command -v ptyxis)" "/org/gnome/Ptyxis/palettes/$palette.palette" | python3 -c '
import configparser, sys
config = configparser.ConfigParser()
config.read_file(sys.stdin)
section = "Dark" if "Dark" in config else "Palette"
print("[" + ", ".join("\"" + config[section][f"Color{i}"] + "\"" for i in range(16)) + "]")
')
gnome_terminal_background=$(gresource extract "$(command -v ptyxis)" "/org/gnome/Ptyxis/palettes/$palette.palette" | python3 -c 'import configparser,sys; p=configparser.ConfigParser(); p.read_file(sys.stdin); s="Dark" if "Dark" in p else "Palette"; print(p[s]["Background"])')
gnome_terminal_foreground=$(gresource extract "$(command -v ptyxis)" "/org/gnome/Ptyxis/palettes/$palette.palette" | python3 -c 'import configparser,sys; p=configparser.ConfigParser(); p.read_file(sys.stdin); s="Dark" if "Dark" in p else "Palette"; print(p[s]["Foreground"])')
gnome_terminal_background_variant="'rgb(${gnome_terminal_background:1:2},${gnome_terminal_background:3:2},${gnome_terminal_background:5:2})'"
gnome_terminal_foreground_variant="'rgb(${gnome_terminal_foreground:1:2},${gnome_terminal_foreground:3:2},${gnome_terminal_foreground:5:2})'"

interface=/org/gnome/desktop/interface
schluessel=(
    "$interface/gtk-theme"
    "$interface/icon-theme"
    "$interface/color-scheme"
    /org/gnome/shell/extensions/user-theme/name
    /org/gnome/Ptyxis/interface-style
    /org/gnome/terminal/legacy/theme-variant
    "/org/gnome/Ptyxis/Profiles/$profil/palette"
    "$gnome_terminal_path/palette"
    "$gnome_terminal_path/background-color"
    "$gnome_terminal_path/foreground-color"
    "$gnome_terminal_path/use-theme-colors"
    "$gnome_terminal_path/use-transparent-background"
)
werte=("'$theme'" "'$icons'" "'$farbschema'" "'$shell_theme'" "'$ptyxis'" "'$ptyxis'" "'$palette'" \
    "$gnome_terminal_palette" "$gnome_terminal_background_variant" "$gnome_terminal_foreground_variant" false false)
# Use a real image URI for immediate and reliable GNOME updates. The user
# timer changes the numbered image independently every ten minutes.
wallpaper_slot=$(( $(date +%s) / 600 % 2 + 1 ))
printf -v wallpaper_suffix '%02d' "$wallpaper_slot"
helles_bild="$projekt/assets/wallpapers/light-$wallpaper_suffix.png"
dunkles_bild="$projekt/assets/wallpapers/dark-$wallpaper_suffix.png"
bild="$helles_bild"
if [[ $modus == dark ]]; then bild="$dunkles_bild"; fi
if [[ -r $bild ]]; then
    schluessel+=(/org/gnome/desktop/background/picture-uri)
    bild_uri=$(python3 -c 'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$bild")
    werte+=("'$bild_uri'")
    if [[ $modus == dark ]]; then
        schluessel+=(/org/gnome/desktop/background/picture-uri-dark)
        werte+=("'$bild_uri'")
    fi
else
    printf 'Hintergrund bleibt beim bisherigen Bild. Erwartete Datei: %s\n' "$bild"
fi

gtk_eintraege=(gtk-application-prefer-dark-theme gtk-theme-name gtk-icon-theme-name)
gtk_werte=("$gtk_dunkel" "$theme" "$icons")
gtk_versionen=(gtk-3.0 gtk-4.0)
for gtk in "${gtk_versionen[@]}"; do
    datei="$konfig/$gtk/settings.ini"
    test -f "$datei" && test ! -L "$datei" || exit 1
    for eintrag in "${gtk_eintraege[@]}"; do
        if [[ $(grep -c "^$eintrag=" "$datei") != 1 ]]; then
            printf 'GTK-Eintrag fehlt oder ist mehrdeutig: %s in %s\n' "$eintrag" "$datei" >&2
            exit 1
        fi
    done
    printf '%s → GTK %s, Icons %s, Dunkelvorgabe %s\n' "$datei" "$theme" "$icons" "$gtk_dunkel"
done
for i in "${!schluessel[@]}"; do
    printf '%s → %s\n' "${schluessel[i]}" "${werte[i]}"
done
[[ $vorschau == --apply ]] || exit 0

if ! gdbus call --session --dest org.freedesktop.DBus \
    --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.GetId >/dev/null; then
    printf 'Keine schreibbare GNOME-Benutzersitzung erreichbar. Bitte den Befehl in einem Terminal der laufenden GNOME-Sitzung ausführen.\n' >&2
    exit 1
fi
install -d -m 0700 -- "$backup_root"
exec 9>"$backup_root/.desktop-modus.lock"
flock -n 9

sicherung=$(mktemp -d "$backup_root/desktop-modus.XXXXXXXX")
for gtk in "${gtk_versionen[@]}"; do
    cp -p -- "$konfig/$gtk/settings.ini" "$sicherung/$gtk.ini"
done
vorher=()
for pfad in "${schluessel[@]}"; do
    vorher+=("$(dconf read "$pfad")")
done
for i in "${!schluessel[@]}"; do
    printf '%s\t%s\n' "${schluessel[i]}" "${vorher[i]}"
done > "$sicherung/werte.tsv"
(cd "$sicherung" && sha256sum gtk-3.0.ini gtk-4.0.ini werte.tsv > SHA256SUMS && sha256sum -c SHA256SUMS)
printf 'Sicherung: %s\n' "$sicherung"

geaenderte_schluessel=()
geaenderte_gtk_dateien=()
entwurf=
abschluss() {
    local status=$? index gtk
    trap - EXIT INT TERM
    if [[ -n $entwurf ]]; then rm -f -- "$entwurf"; fi
    if (( status != 0 )); then
        set +e
        for index in "${geaenderte_schluessel[@]}"; do
            if [[ -n ${vorher[index]} ]]; then
                dconf write "${schluessel[index]}" "${vorher[index]}"
            else
                dconf reset "${schluessel[index]}"
            fi
        done
        for gtk in "${geaenderte_gtk_dateien[@]}"; do
            cp -p -- "$sicherung/$gtk.ini" "$konfig/$gtk/settings.ini"
        done
        printf 'Moduswechsel fehlgeschlagen. Sicherung: %s\n' "$sicherung" >&2
    fi
    exit "$status"
}
trap abschluss EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

for gtk in "${gtk_versionen[@]}"; do
    datei="$konfig/$gtk/settings.ini"
    entwurf=$(mktemp "$konfig/$gtk/.desktop-modus.XXXXXXXX")
    sed -e "s/^gtk-application-prefer-dark-theme=.*/gtk-application-prefer-dark-theme=${gtk_werte[0]}/" \
        -e "s/^gtk-theme-name=.*/gtk-theme-name=${gtk_werte[1]}/" \
        -e "s/^gtk-icon-theme-name=.*/gtk-icon-theme-name=${gtk_werte[2]}/" \
        "$sicherung/$gtk.ini" > "$entwurf"
    chmod --reference="$datei" "$entwurf"
    geaenderte_gtk_dateien+=("$gtk")
    mv -fT -- "$entwurf" "$datei"
    entwurf=
done
for i in "${!schluessel[@]}"; do
    if [[ ${vorher[i]} == "${werte[i]}" ]]; then continue; fi
    geaenderte_schluessel+=("$i")
    dconf write "${schluessel[i]}" "${werte[i]}"
done

# Install the per-user rotation timer lazily so an existing dock launcher gains
# wallpaper rotation without requiring a second installation step.
if ! systemctl --user is-enabled kalintu-wallpaper-rotation.timer >/dev/null 2>&1; then
    "$projekt/scripts/wallpapers/install-rotation.sh" --apply
fi
printf 'Desktop-Modus aktiv: %s\n' "$modus"
