#!/usr/bin/env bash
set -euo pipefail
umask 077

projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
konfig=${XDG_CONFIG_HOME:-$HOME/.config}
backup_root=${KALINTU_BACKUP_DIR:-$projekt/backups}
sicherung="$backup_root/gtk-cursor"
modus=${1:---check}

schluessel='gtk-cursor-theme-name'
vorher=breeze_cursors
nachher=Yaru
if [[ ${2:-} == --typografie ]]; then
    sicherung="$backup_root/gtk-typografie"
    schluessel='gtk-font-name'
    vorher='Ubuntu 11'
    nachher='Ubuntu Sans 11'
elif (( $# > 1 )); then
    exit 2
fi

projektwert() {
    sed "s/^$schluessel=$vorher$/$schluessel=$nachher/" "$1"
}

ersetzen() (
    local datei=$1
    shift
    local temp
    temp=$(mktemp -- "$datei.neu.XXXXXXXX")
    trap 'rm -f -- "$temp"' EXIT
    "$@" > "$temp"
    chmod --reference="$datei" "$temp"
    mv -T -- "$temp" "$datei"
)

case "$modus" in
    --check|--apply|--rollback|--rollback-preview) ;;
    *) printf 'Aufruf: %s [--check|--apply|--rollback|--rollback-preview] [--typografie]\n' "$0" >&2; exit 2 ;;
esac

if [[ $modus == --apply ]]; then
    if [[ $schluessel == gtk-font-name ]]; then
        [[ $(fc-match -f '%{family}' 'Ubuntu Sans') == 'Ubuntu Sans' ]]
    else
        test -r /usr/share/icons/Yaru/cursors/left_ptr
    fi
    for gtk in gtk-3.0 gtk-4.0; do
        datei="$konfig/$gtk/settings.ini"
        [[ -f $datei && ! -L $datei && -w ${datei%/*} ]] || {
            printf 'Kein Schreibzugriff auf die GTK-Konfiguration: %s\n' "$datei" >&2
            exit 1
        }
        if [[ $(grep -c "^$schluessel=" "$datei") != 1 ]] ||
            ! grep -Eq "^$schluessel=($vorher|$nachher)$" "$datei"; then
            printf 'Unerwarteter GTK-Wert: %s\n' "$datei" >&2
            exit 1
        fi
        if [[ -f $sicherung/$gtk ]] && ! cmp -s -- "$sicherung/$gtk" "$datei" &&
            ! cmp -s -- <(projektwert "$sicherung/$gtk") "$datei"; then
            printf 'GTK-Konfiguration weicht vom gesicherten Stand ab: %s\n' "$datei" >&2
            exit 1
        fi
    done
fi

for gtk in gtk-3.0 gtk-4.0; do
    datei="$konfig/$gtk/settings.ini"
    original="$sicherung/$gtk"
    case "$modus" in
        --check) grep -H "^$schluessel=" "$datei" ;;
        --apply)
            if grep -Fxq "$schluessel=$nachher" "$datei"; then continue; fi
            mkdir -p -- "$sicherung"
            if [[ ! -e $original ]]; then (set -o noclobber; cat -- "$datei" > "$original"); fi
            cmp -s -- "$original" "$datei"
            ersetzen "$datei" projektwert "$original"
            grep -H "^$schluessel=" "$datei"
            ;;
        --rollback|--rollback-preview)
            if [[ -L $datei || ! -f $original ]] || ! cmp -s -- <(projektwert "$original") "$datei"; then
                continue
            fi
            printf 'GTK-Wert %s wiederherstellen (%s)\n' "$schluessel" "$gtk"
            if [[ $modus == --rollback ]]; then ersetzen "$datei" cat -- "$original"; fi
            ;;
    esac
done
