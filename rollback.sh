#!/usr/bin/env bash
set -euo pipefail
umask 077

projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
backup_root=${KALINTU_BACKUP_DIR:-$projekt/backups}
marker="$backup_root/active-profile-backup"
if [[ -f $marker && ! -L $marker ]]; then
    sicherung=$(<"$marker")
else
    # Legacy migration: only complete backups with a checksum are eligible
    # when an older project tree does not yet have an active-backup marker.
    sicherung=
    while IFS= read -r kandidat; do
        if [[ -f $kandidat/SHA256SUMS ]]; then sicherung=$kandidat; break; fi
    done < <(find "$backup_root" -maxdepth 1 -type d -name 'profile-before.*' \
        -printf '%T@ %p\n' | sort -rn | cut -d' ' -f2-)
    [[ -n $sicherung ]] || {
        printf 'Keine aktive Profilsicherung gefunden: %s\n' "$marker" >&2
        exit 1
    }
fi
[[ $sicherung == "$backup_root"/profile-before.* && -d $sicherung ]] || {
    printf 'Ungültiger Sicherungspfad im Marker.\n' >&2
    exit 1
}
konfig=${XDG_CONFIG_HOME:-$HOME/.config}
dark_wallpaper_uri=$(python3 -c 'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' \
    "$projekt/assets/wallpapers/kalintu-dark.xml")
modus=${1:---dry-run}
if (( $# > 1 )) || [[ $modus != --dry-run && $modus != --apply ]]; then
    printf 'Aufruf: %s [--dry-run|--apply]\n' "$0" >&2
    exit 2
fi

(cd "$sicherung" && sha256sum -c SHA256SUMS)
if [[ $modus == --apply ]]; then
    gdbus call --session --dest org.freedesktop.DBus \
        --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.GetId >/dev/null
fi

if [[ $modus == --apply ]]; then
    "$projekt/scripts/ptyxis/palette.sh" --rollback
    "$projekt/scripts/desktop/window-buttons.sh" --rollback
    "$projekt/scripts/gtk/cursor.sh" --rollback --typografie
    "$projekt/scripts/gtk/cursor.sh" --rollback
    "$projekt/scripts/gtk/nautilus-window.sh" --rollback
    "$projekt/scripts/ptyxis/window.sh" --rollback
    "$projekt/scripts/desktop/appearance.py" rollback --obere-leiste
    "$projekt/scripts/desktop/appearance.py" rollback
    "$projekt/scripts/desktop/appearance.py" rollback --dock-groesse
    "$projekt/scripts/desktop/appearance.py" rollback --typografie
    "$projekt/scripts/desktop/appearance.py" rollback --akzentfarbe
    "$projekt/scripts/desktop/appearance.py" rollback --ptyxis-bash
    "$projekt/scripts/desktop/codex-appearance.sh" --rollback
else
    "$projekt/scripts/ptyxis/palette.sh" --rollback-preview
    "$projekt/scripts/desktop/window-buttons.sh" --rollback-preview
    "$projekt/scripts/gtk/cursor.sh" --rollback-preview --typografie
    "$projekt/scripts/gtk/cursor.sh" --rollback-preview
    "$projekt/scripts/gtk/nautilus-window.sh" --rollback-preview
    "$projekt/scripts/ptyxis/window.sh" --rollback-preview
    "$projekt/scripts/desktop/appearance.py" rollback-preview --obere-leiste
    "$projekt/scripts/desktop/appearance.py" rollback-preview
    "$projekt/scripts/desktop/appearance.py" rollback-preview --dock-groesse
    "$projekt/scripts/desktop/appearance.py" rollback-preview --typografie
    "$projekt/scripts/desktop/appearance.py" rollback-preview --akzentfarbe
    "$projekt/scripts/desktop/appearance.py" rollback-preview --ptyxis-bash
    "$projekt/scripts/desktop/codex-appearance.sh" --rollback-preview
fi

aktion() {
    printf '%s: %s\n' "$modus" "$1"
    shift
    if [[ $modus == --apply ]]; then "$@"; fi
}

while IFS=$'\t' read -r schluessel original; do
    case "$schluessel" in
        /org/gnome/desktop/interface/gtk-theme|/org/gnome/desktop/interface/icon-theme|/org/gnome/shell/extensions/user-theme/name) erwartet="'Yaru-dark'" ;;
        /org/gnome/desktop/interface/color-scheme) erwartet="'prefer-dark'" ;;
        /org/gnome/desktop/interface/font-name) erwartet="'Ubuntu 11'" ;;
        /org/gnome/desktop/interface/monospace-font-name) erwartet="'Ubuntu Mono 13'" ;;
        /org/gnome/shell/extensions/dash-to-dock/dock-position) erwartet="'LEFT'" ;;
        /org/gnome/shell/extensions/dash-to-dock/dock-fixed|/org/gnome/shell/extensions/dash-to-dock/extend-height|/org/gnome/shell/extensions/dash-to-dock/show-show-apps-button) erwartet=true ;;
        /org/gnome/Ptyxis/interface-style) erwartet="'dark'" ;;
        /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/command) erwartet="'xdg-terminal-exec'" ;;
        /org/gnome/desktop/background/picture-uri|/org/gnome/desktop/background/picture-uri-dark) erwartet="'$dark_wallpaper_uri'" ;;
        *) printf 'Unbekannter Eintrag: %s\n' "$schluessel" >&2; exit 1 ;;
    esac
    aktuell=$(dconf read "$schluessel")
    if [[ $original == '<kein Benutzerwert>' ]]; then original=; fi
    if [[ $aktuell == "$original" ]]; then continue; fi
    if [[ $aktuell != "$erwartet" ]]; then
        printf 'Übersprungen (aktueller Wert weicht vom Projektwert ab): %s\n' "$schluessel"
    elif [[ -z $original ]]; then
        aktion "$schluessel zurücksetzen" dconf reset "$schluessel"
    else
        aktion "$schluessel wiederherstellen" dconf write "$schluessel" "$original"
    fi
done < "$sicherung/original-values.tsv"

for gtk in gtk-3.0 gtk-4.0; do
    ini="$konfig/$gtk/settings.ini"
    if sed -e 's/^gtk-application-prefer-dark-theme=.*/gtk-application-prefer-dark-theme=1/' \
        -e 's/^gtk-theme-name=.*/gtk-theme-name=Yaru-dark/' \
        -e 's/^gtk-icon-theme-name=.*/gtk-icon-theme-name=Yaru-dark/' \
        -e 's/^gtk-font-name=.*/gtk-font-name=Ubuntu 11/' "$sicherung/$gtk/settings.ini" |
        cmp -s -- - "$ini"; then
        aktion "$ini wiederherstellen" cp -- "$sicherung/$gtk/settings.ini" "$ini"
    elif ! cmp -s -- "$sicherung/$gtk/settings.ini" "$ini"; then
        printf 'Übersprungen (abweichende Datei): %s\n' "$ini"
    fi

    css="$konfig/$gtk/gtk.css"
    if { [[ ! -e $css && ! -L $css ]] ||
        { [[ $modus == --dry-run && $gtk == gtk-4.0 ]] &&
            { [[ -n $("$projekt/scripts/gtk/nautilus-window.sh" --rollback-preview) ]] ||
                [[ -n $("$projekt/scripts/ptyxis/window.sh" --rollback-preview) ]]; }; }; } &&
        cmp -s -- "$css.before-ubuntu" "$sicherung/$gtk/gtk.css"; then
        aktion "$css wiederherstellen" mv -n -- "$css.before-ubuntu" "$css"
    elif [[ -e $css.before-ubuntu || -L $css.before-ubuntu ]]; then
        printf 'Übersprungen (abweichender CSS-Bestand): %s\n' "$css"
    fi
done

for liste in xdg-terminals.list gnome-xdg-terminals.list; do
    datei="$konfig/$liste"
    if [[ -f $sicherung/$liste.present ]]; then
        if { printf 'org.gnome.Ptyxis.desktop\n'; cat -- "$sicherung/$liste"; } |
            cmp -s -- - "$datei"; then
            aktion "$datei wiederherstellen" cp -- "$sicherung/$liste" "$datei"
        elif ! cmp -s -- "$sicherung/$liste" "$datei"; then
            printf 'Übersprungen (abweichende Datei): %s\n' "$datei"
        fi
    elif [[ -f $datei ]] && [[ $(<"$datei") == org.gnome.Ptyxis.desktop ]]; then
        aktion "$datei entfernen" rm -- "$datei"
    elif [[ -e $datei || -L $datei ]]; then
        printf 'Übersprungen (abweichende Datei): %s\n' "$datei"
    fi
done
