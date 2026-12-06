#!/usr/bin/env bash
set -euo pipefail
umask 077

skripte=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
vorlage="$skripte/../ptyxis/window.css"
ziel="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-4.0/gtk.css"

projektstil_installiert() {
    [[ ! -L $ziel ]] &&
        { cmp -s -- "$vorlage" "$ziel" ||
            "$skripte/nautilus-window.sh" --check ||
            cmp -s -- <(cat -- "$vorlage" "$skripte/nautilus-window.css") "$ziel" ||
            cmp -s -- <(cat -- "$vorlage"; sed 's/^window\.view /window.nautilus-window /' "$skripte/nautilus-window.css") "$ziel"; }
}

case "${1:---check}" in
    --apply)
        if [[ ! -e $ziel && ! -L $ziel ]]; then
            mkdir -p -- "$(dirname -- "$ziel")"
            temporaer=$(mktemp -- "$ziel.neu.XXXXXXXX")
            trap 'rm -f -- "$temporaer"' EXIT
            cat -- "$vorlage" > "$temporaer"
            ln -T -- "$temporaer" "$ziel"
        fi
        if ! projektstil_installiert; then
            printf 'Vorhandene GTK-Datei erfordert eine manuelle Zusammenführung: %s\n' "$ziel" >&2
            exit 1
        fi
        printf 'Ptyxis-Fensterstil installiert: %s\n' "$ziel"
        ;;
    --rollback|--rollback-preview)
        if [[ ! -L $ziel ]] && cmp -s -- "$vorlage" "$ziel"; then
            printf 'Ptyxis-Fensterstil entfernen: %s\n' "$ziel"
            if [[ $1 == --rollback ]]; then rm -- "$ziel"; fi
        fi
        ;;
    --check)
        projektstil_installiert
        ;;
    *) printf 'Aufruf: %s [--check|--apply|--rollback|--rollback-preview]\n' "$0" >&2; exit 2 ;;
esac
