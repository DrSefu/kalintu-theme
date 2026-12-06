#!/usr/bin/env bash
set -euo pipefail
projekt=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
case ${1:-apps} in
    apps)
        ziel="$projekt/references/ubuntu-26.04-lts-apps.png"
        quelle='https://ubuntu.com/wp-content/uploads/1c6c/Ubuntu-26.04-LTS-Apps.png'
        ;;
    wallpaper-light)
        ziel="$projekt/references/ubuntu-26.04-wallpaper-light.png"
        quelle='https://git.launchpad.net/ubuntu-wallpapers/plain/warty-final-ubuntu.png'
        ;;
    *)
        printf 'Aufruf: %s [apps|wallpaper-light]\n' "$0" >&2
        exit 2
        ;;
esac
umask 077
temp=$(mktemp "$projekt/references/.referenzbild.XXXXXXXX")
trap 'rm -f -- "$temp"' EXIT
curl --proto '=https' --proto-redir '=https' --fail --silent --show-error \
    --location --max-time 45 --output "$temp" \
    "$quelle"
/usr/bin/python3 - "$temp" <<'PY'
import sys
from PIL import Image

with Image.open(sys.argv[1]) as image:
    if image.format != "PNG":
        sys.exit("Die Quelle hat kein PNG geliefert.")
    print(f"{image.width} × {image.height} px")
    image.verify()
PY
ln -- "$temp" "$ziel"
sha256sum -- "$ziel"
