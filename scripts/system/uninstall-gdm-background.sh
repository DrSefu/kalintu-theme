#!/usr/bin/env bash
set -euo pipefail

projekt=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
dconf_datei=/usr/share/gdm/dconf/95-kalintu-login-background
sicherung="$projekt/backups/gdm-login-background/95-kalintu-login-background.before"
ziel=/usr/local/share/backgrounds/kalintu/gdm-login-dark-blurred.png

if (( EUID != 0 )); then
    printf 'Dieser Rollback-Schritt benötigt Root-Rechte.\n' >&2
    exit 1
fi

if [[ -e "$sicherung" ]]; then
    install -m 0644 "$sicherung" "$dconf_datei"
else
    rm -f -- "$dconf_datei"
fi
rm -f -- "$ziel"
/usr/share/gdm/generate-config
printf 'Projektänderung am GDM-Hintergrund zurückgenommen.\n'

