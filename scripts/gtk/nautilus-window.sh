#!/usr/bin/env bash
set -euo pipefail
umask 077

skripte=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
ziel="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-4.0/gtk.css"
backup_root=${KALINTU_BACKUP_DIR:-$skripte/../../backups}
sicherung="$backup_root/nautilus-gtk4-vorher.css"
basis="$skripte/../ptyxis/window.css"
zusatz="$skripte/nautilus-window.css"

gemeinsamer_stil() {
    cat -- "$basis" "$zusatz" "$skripte/nautilus-colors.css" "$skripte/nautilus-buttons.css"
}

alter_stil_installiert() {
    [[ ! -L $ziel ]] && cmp -s -- "$sicherung" "$basis" &&
        { cmp -s -- <(cat -- "$basis" "$zusatz" "$skripte/nautilus-colors.css"
                     sed '/^@media (prefers-color-scheme: light) {$/,/^}$/d' "$skripte/nautilus-buttons.css") "$ziel" ||
            cmp -s -- <(cat -- "$basis" "$zusatz" "$skripte/nautilus-colors.css"
                     sed '/^@media (prefers-color-scheme: light) {$/,/^}$/ { /:backdrop > image,/d; /\.close:backdrop > image {/d; s/\.close > image,$/.close > image {/; }' "$skripte/nautilus-buttons.css") "$ziel" ||
            cmp -s -- <(cat -- "$basis" "$zusatz" "$skripte/nautilus-colors.css"
                     sed '/^@media (prefers-color-scheme: light) {$/,/^}$/d' "$skripte/nautilus-buttons.css" | sed 's/background: transparent;/background: alpha(var(--headerbar-fg-color), 0.1);/') "$ziel" ||
            cmp -s -- <(cat -- "$basis" "$zusatz" "$skripte/nautilus-colors.css") "$ziel" ||
            cmp -s -- <(cat -- "$basis" "$zusatz") "$ziel" ||
            cmp -s -- <(cat -- "$basis"; sed 's/^window\.view /window.nautilus-window /' "$zusatz") "$ziel"; }
}

installieren() (
    local temporaer
    temporaer=$(mktemp -- "$ziel.neu.XXXXXXXX")
    trap 'rm -f -- "$temporaer"' EXIT
    "$@" > "$temporaer"
    mv -T -- "$temporaer" "$ziel"
)

case "${1:---check}" in
    --apply)
        install -d -m 0700 -- "$backup_root"
        if alter_stil_installiert; then
            installieren gemeinsamer_stil
            printf 'Nautilus-Fensterstil aktualisiert.\n'
            exit 0
        fi
        if [[ -L $ziel ]] || ! cmp -s -- "$basis" "$ziel"; then
            if [[ ! -L $ziel ]] && cmp -s -- <(gemeinsamer_stil) "$ziel" &&
                cmp -s -- "$sicherung" "$basis"; then exit 0; fi
            printf 'GTK-CSS weicht vom gesicherten Projektstand ab: %s\n' "$ziel" >&2
            exit 1
        fi
        if [[ ! -e $sicherung ]]; then
            (set -o noclobber; cat -- "$ziel" > "$sicherung")
        fi
        cmp -s -- "$sicherung" "$ziel"
        installieren gemeinsamer_stil
        printf 'Nautilus-Fensterstil installiert.\n'
        ;;
    --rollback|--rollback-preview)
        if alter_stil_installiert ||
            { [[ ! -L $ziel ]] && cmp -s -- <(gemeinsamer_stil) "$ziel" &&
                cmp -s -- "$sicherung" "$basis"; }; then
            printf 'Nautilus-Fensterstil entfernen.\n'
            if [[ $1 == --rollback ]]; then installieren cat -- "$sicherung"; fi
        fi
        ;;
    --check)
        [[ ! -L $ziel ]] && cmp -s -- <(gemeinsamer_stil) "$ziel"
        ;;
    *) printf 'Aufruf: %s [--check|--apply|--rollback|--rollback-preview]\n' "$0" >&2; exit 2 ;;
esac
