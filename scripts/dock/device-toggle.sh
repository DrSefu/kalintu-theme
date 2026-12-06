#!/usr/bin/env bash
set -euo pipefail

project=${KALINTU_THEME_PROJECT:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)}
state_home=${XDG_STATE_HOME:-$HOME/.local/state}
log_dir="$state_home/kalintu-theme"
log_file="$log_dir/dock-switcher.log"
target=${KALINTU_THEME_TARGET:-toggle}

install -d -m 0700 -- "$log_dir"
printf '%s pid=%s target=%s project=%q display=%q wayland_display=%q\n' \
    "$(date --iso-8601=seconds)" "$$" "$target" "$project" \
    "${DISPLAY-}" "${WAYLAND_DISPLAY-}" >> "$log_file"
chmod 0600 -- "$log_file"

terminal=$(command -v ptyxis) || {
    printf '%s error=ptyxis-not-found\n' "$(date --iso-8601=seconds)" >> "$log_file"
    printf 'Ptyxis wurde nicht gefunden.\n' >&2
    exit 1
}

printf '%s terminal=%q\n' "$(date --iso-8601=seconds)" "$terminal" >> "$log_file"
printf -v project_q '%q' "$project"
printf -v target_q '%q' "$target"
shell_command="cd $project_q && ./theme $target_q; result=\$?; printf '\\nModuswechsel beendet (Status %s). Taste drücken zum Schließen.' \"\$result\"; read -r _"
exec "$terminal" -- bash -lc "$shell_command"
