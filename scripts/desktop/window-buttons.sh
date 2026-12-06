#!/usr/bin/env bash
set -euo pipefail
umask 077

projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
backup_root=${KALINTU_BACKUP_DIR:-$projekt/backups}
sicherung="$backup_root/fensterknopfe"
schema=org.gnome.desktop.wm.preferences
schluessel=/org/gnome/desktop/wm/preferences/button-layout
ziel="':minimize,maximize,close'"
modus=${1:---check}

case "$modus" in
    --check|--apply|--rollback|--rollback-preview) ;;
    *) printf 'Aufruf: %s [--check|--apply|--rollback|--rollback-preview]\n' "$0" >&2; exit 2 ;;
esac
if [[ $modus == --apply || $modus == --rollback ]]; then
    gdbus call --session --dest org.freedesktop.DBus \
        --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.GetId >/dev/null
fi

if [[ $modus == --rollback* ]]; then
    [[ -d $sicherung ]] || exit 0
    (cd "$sicherung" && sha256sum -c SHA256SUMS)
    [[ $(dconf read "$schluessel") == "$ziel" ]] || exit 0
    printf 'Vorherige Anordnung der Fensterknöpfe wiederherstellen.\n'
    [[ $modus == --rollback ]] || exit 0
    original=$(<"$sicherung/value")
    if [[ -n $original ]]; then
        dconf write "$schluessel" "$original"
    else
        dconf reset "$schluessel"
    fi
    exit 0
fi

aktuell=$(gsettings get "$schema" button-layout)
printf 'Fensterknöpfe. Istwert %s, Sollwert %s.\n' "$aktuell" "$ziel"
[[ $aktuell != "$ziel" ]] || exit 0
[[ $modus == --apply ]] || exit 1

if [[ -d $sicherung ]]; then
    (cd "$sicherung" && sha256sum -c SHA256SUMS)
else
    install -d -m 0700 -- "$backup_root"
    vorbereitet=$(mktemp -d "$backup_root/.fensterknopfe.XXXXXXXX")
    trap 'rm -f -- "$vorbereitet/value" "$vorbereitet/SHA256SUMS"; rmdir -- "$vorbereitet" 2>/dev/null || true' EXIT
    dconf read "$schluessel" > "$vorbereitet/value"
    (cd "$vorbereitet" && sha256sum value > SHA256SUMS && sha256sum -c SHA256SUMS)
    mv -T -- "$vorbereitet" "$sicherung"
    trap - EXIT
fi
gsettings set "$schema" button-layout "$ziel"
[[ $(gsettings get "$schema" button-layout) == "$ziel" ]]
