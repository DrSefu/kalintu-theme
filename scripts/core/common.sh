#!/usr/bin/env bash
# Shared path and output helpers. Sourcing this file has no side effects.

kalintu_data_home=${XDG_DATA_HOME:-$HOME/.local/share}
kalintu_state_home=${XDG_STATE_HOME:-$HOME/.local/state}
# shellcheck disable=SC2034 # Exported to scripts that source this helper.
kalintu_bin_home=${XDG_BIN_HOME:-$HOME/.local/bin}

kalintu_install_dir=${KALINTU_INSTALL_DIR:-$kalintu_data_home/kalintu-theme}
kalintu_state_dir=${KALINTU_STATE_DIR:-$kalintu_state_home/kalintu-theme}
# shellcheck disable=SC2034 # Exported to scripts that source this helper.
kalintu_backup_dir=${KALINTU_BACKUP_DIR:-$kalintu_state_dir/backups}

info() {
    printf '==> %s\n' "$*"
}

fail() {
    printf 'Fehler: %s\n' "$*" >&2
    exit 1
}

require_command() {
    command -v "$1" >/dev/null 2>&1 || fail "Erforderlicher Befehl fehlt: $1"
}

require_user_session() {
    [[ ${EUID:-$(id -u)} -ne 0 ]] || fail 'Nicht als root ausführen.'
    [[ -n ${HOME:-} && $HOME == /* ]] || fail 'HOME ist nicht verwendbar.'
    gdbus call --session --dest org.freedesktop.DBus \
        --object-path /org/freedesktop/DBus \
        --method org.freedesktop.DBus.GetId >/dev/null
}

require_safe_install_path() {
    # Destructive cleanup is allowed only for the dedicated directory below
    # the current user's data home, even when callers override environment vars.
    [[ $kalintu_install_dir == "$kalintu_data_home"/kalintu-theme ]] ||
        fail "Unsafe installation path: $kalintu_install_dir"
    [[ $kalintu_install_dir != / && $kalintu_install_dir != "$HOME" ]] ||
        fail "Refusing broad installation path: $kalintu_install_dir"
}

