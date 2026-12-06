#!/usr/bin/env bash
set -euo pipefail

# Install a static, pre-blurred login background for GDM. The source image is
# pre-blurred because the greeter does not inherit the user's lock-screen blur.

projekt=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
quelle="$projekt/assets/wallpapers/gdm-login-dark-blurred.png"
ziel_verzeichnis=/usr/local/share/backgrounds/kalintu
ziel="$ziel_verzeichnis/gdm-login-dark-blurred.png"
dconf_datei=/usr/share/gdm/dconf/95-kalintu-login-background
sicherung="$projekt/backups/gdm-login-background"

if [[ ${1:-} != --apply ]]; then
    printf 'Nur Prüfung. Zum Anwenden: sudo %q --apply\n' "$0"
    [[ -r "$quelle" ]] || { printf 'Fehlendes Bild: %s\n' "$quelle" >&2; exit 1; }
    command -v dconf >/dev/null
    command -v install >/dev/null
    printf 'Quelle: %s\nZiel: %s\nGDM-Overlay: %s\n' "$quelle" "$ziel" "$dconf_datei"
    exit 0
fi

if (( EUID != 0 )); then
    printf 'Dieser Installationsschritt benötigt Root-Rechte.\n' >&2
    exit 1
fi

[[ -r "$quelle" ]] || { printf 'Fehlendes Bild: %s\n' "$quelle" >&2; exit 1; }
install -d -m 0700 -o drsefu -g drsefu "$sicherung"

if [[ -e "$dconf_datei" && ! -e "$sicherung/95-kalintu-login-background.before" ]]; then
    install -m 0600 -o drsefu -g drsefu "$dconf_datei" \
        "$sicherung/95-kalintu-login-background.before"
fi
if [[ ! -e "$sicherung/manifest.txt" ]]; then
    printf 'GDM overlay existed before installation: %s\n' "$([[ -e "$dconf_datei" ]] && printf yes || printf no)" \
        >"$sicherung/manifest.txt"
    chown drsefu:drsefu "$sicherung/manifest.txt"
    chmod 0600 "$sicherung/manifest.txt"
fi

install -d -m 0755 "$ziel_verzeichnis"
install -m 0644 "$quelle" "$ziel"
install -m 0644 /dev/stdin "$dconf_datei" <<EOF
# Managed by Ubuntu Desktop Experience.
[org/gnome/desktop/background]
picture-uri='file://$ziel'
picture-uri-dark='file://$ziel'
picture-options='zoom'
primary-color='#000000'
secondary-color='#000000'
color-shading-type='solid'
EOF

/usr/share/gdm/generate-config
printf 'GDM-Login-Hintergrund installiert. Wirksam beim nächsten GDM-Start bzw. nach Abmeldung.\n'

