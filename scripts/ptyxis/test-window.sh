#!/usr/bin/env bash
set -euo pipefail

skripte=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
case "${1:---new-window}" in
    --new-window|--tab) modus=${1:---new-window} ;;
    *) printf 'Aufruf: %s [--new-window|--tab]\n' "$0" >&2; exit 2 ;;
esac
(( $# <= 1 )) || exit 2
exec ptyxis "$modus" --working-directory "$skripte" \
    --title "Ptyxis-Sichtprüfung" --execute 'bash --rcfile ./terminal-test.bash -i'
