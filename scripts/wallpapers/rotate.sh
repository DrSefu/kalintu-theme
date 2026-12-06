#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
asset_dir="$project/assets/wallpapers"

# Alternate deterministically every ten minutes, including after login or resume.
slot=$(( $(date +%s) / 600 % 2 + 1 ))
printf -v suffix '%02d' "$slot"

light="$asset_dir/light-$suffix.png"
dark="$asset_dir/dark-$suffix.png"
test -r "$light"
test -r "$dark"

light_uri=$(python3 -c 'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$light")
dark_uri=$(python3 -c 'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$dark")

gsettings set org.gnome.desktop.background picture-uri "$light_uri"
gsettings set org.gnome.desktop.background picture-uri-dark "$dark_uri"
printf 'Wallpaper-Slot %s aktiv: Light und Dark aktualisiert.\n' "$suffix"
