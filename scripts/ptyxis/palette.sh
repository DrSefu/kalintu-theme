#!/usr/bin/env bash
set -euo pipefail
umask 077

projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
backup_root=${KALINTU_BACKUP_DIR:-$projekt/backups}
sicherung="$backup_root/ptyxis-vs-code"
ziel="'Vs Code'"
modus=${1:---check}

case "$modus" in
    --check|--apply|--rollback|--rollback-preview) ;;
    *) printf 'Aufruf: %s [--check|--apply|--rollback|--rollback-preview]\n' "$0" >&2; exit 2 ;;
esac

if [[ $modus == --rollback* ]]; then
    [[ -d $sicherung ]] || exit 0
    (cd "$sicherung" && sha256sum -c SHA256SUMS)
    read -r schluessel < "$sicherung/key"
    [[ $schluessel =~ ^/org/gnome/Ptyxis/Profiles/[[:xdigit:]]{32}/palette$ ]]
    [[ $(dconf read "$schluessel") == "$ziel" ]] || exit 0
    printf 'Vorherigen Palettenwert wiederherstellen: %s\n' "$schluessel"
    [[ $modus == --rollback ]] || exit 0
    original=$(<"$sicherung/value")
    if [[ -n $original ]]; then
        dconf write "$schluessel" "$original"
    else
        dconf reset "$schluessel"
    fi
    exit 0
fi

gresource extract "$(command -v ptyxis)" '/org/gnome/Ptyxis/palettes/Vs Code.palette' >/dev/null
profil=$(gsettings get org.gnome.Ptyxis default-profile-uuid)
profil=${profil//\'/}
[[ $profil =~ ^[[:xdigit:]]{32}$ ]]
schluessel="/org/gnome/Ptyxis/Profiles/$profil/palette"
schema="org.gnome.Ptyxis.Profile:${schluessel%palette}"
aktuell=$(gsettings get "$schema" palette)
printf 'Ptyxis-Standardprofil: %s. Palette: %s. Sollwert: %s.\n' "$profil" "$aktuell" "$ziel"
[[ $aktuell != "$ziel" ]] || exit 0
[[ $modus == --apply ]] || exit 1

gdbus call --session --dest org.freedesktop.DBus \
    --object-path /org/freedesktop/DBus --method org.freedesktop.DBus.GetId >/dev/null
if [[ -d $sicherung ]]; then
    (cd "$sicherung" && sha256sum -c SHA256SUMS)
    [[ $(<"$sicherung/key") == "$schluessel" ]]
else
    install -d -m 0700 -- "$backup_root"
    vorbereitet=$(mktemp -d "$backup_root/.ptyxis-vs-code.XXXXXXXX")
    trap 'rm -f -- "$vorbereitet/key" "$vorbereitet/value" "$vorbereitet/SHA256SUMS"; rmdir -- "$vorbereitet" 2>/dev/null || true' EXIT
    printf '%s\n' "$schluessel" > "$vorbereitet/key"
    dconf read "$schluessel" > "$vorbereitet/value"
    (cd "$vorbereitet" && sha256sum key value > SHA256SUMS && sha256sum -c SHA256SUMS)
    mv -T -- "$vorbereitet" "$sicherung"
fi
dconf write "$schluessel" "$ziel"
[[ $(gsettings get "$schema" palette) == "$ziel" ]]
