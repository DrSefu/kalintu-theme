#!/usr/bin/env bash
set -euo pipefail
umask 077

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
backup_root=${KALINTU_BACKUP_DIR:-$project/backups}
codex_home=${CODEX_HOME:-$HOME/.codex}
database="$codex_home/.codex-global-state.sqlite"
backup_dir="$backup_root/codex-appearance"
backup="$backup_dir/global-state.sqlite"
mode=${1:---check}

case "$mode" in
    --check|--apply|--rollback|--rollback-preview) ;;
    *) printf 'Usage: %s [--check|--apply|--rollback|--rollback-preview]\n' "$0" >&2; exit 2 ;;
esac

command -v sqlite3 >/dev/null || {
    printf 'sqlite3 is required for Codex appearance integration.\n' >&2
    exit 1
}
[[ -f $database && ! -L $database ]] || {
    printf 'Codex state database not found; integration skipped: %s\n' "$database"
    exit 0
}

# Codex documents this setting as system/light/dark. The desktop app stores
# explicit values as JSON in its global settings table; absence means default.
current=$(sqlite3 "$database" \
    "SELECT value FROM settings WHERE scope='global' AND key='appearanceTheme';")
effective=${current:-'"system"'}

if [[ $mode == --check ]]; then
    printf 'Codex appearanceTheme: %s (target: "system")\n' "$effective"
    [[ $effective == '"system"' ]]
    exit
fi

if [[ $mode == --rollback* ]]; then
    [[ -f $backup ]] || exit 0
    printf 'Restore the Codex appearance setting backup.\n'
    [[ $mode == --rollback ]] || exit 0
    original=$(sqlite3 "$backup" \
        "SELECT value FROM settings WHERE scope='global' AND key='appearanceTheme';")
    if [[ -n $original ]]; then
        [[ $original == '"system"' || $original == '"light"' || $original == '"dark"' ]] || {
            printf 'Unexpected Codex appearance value in backup.\n' >&2
            exit 1
        }
        sqlite3 "$database" \
            "INSERT INTO settings(scope,key,value) VALUES('global','appearanceTheme','$original') ON CONFLICT(scope,key) DO UPDATE SET value=excluded.value;"
    else
        sqlite3 "$database" \
            "DELETE FROM settings WHERE scope='global' AND key='appearanceTheme';"
    fi
    exit
fi

[[ $effective != '"system"' ]] || exit 0
install -d -m 0700 -- "$backup_dir"
if [[ ! -e $backup ]]; then
    sqlite3 "$database" ".backup '$backup'"
    chmod 0600 -- "$backup"
fi
sqlite3 "$database" \
    "INSERT INTO settings(scope,key,value) VALUES('global','appearanceTheme','\"system\"') ON CONFLICT(scope,key) DO UPDATE SET value=excluded.value;"
[[ $(sqlite3 "$database" "SELECT value FROM settings WHERE scope='global' AND key='appearanceTheme';") == '"system"' ]]
printf 'Codex appearance is configured to follow the system theme.\n'

