#!/usr/bin/env bash
set -euo pipefail
umask 077

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=scripts/core/common.sh
source "$project/scripts/core/common.sh"

mode=${1:---dry-run}
if (( $# > 1 )) || [[ $mode != --dry-run && $mode != --apply ]]; then
    printf 'Aufruf: %s [--dry-run|--apply]\n' "$0" >&2
    exit 2
fi

require_safe_install_path

[[ -x $kalintu_install_dir/rollback.sh ]] || fail "Keine Installation gefunden: $kalintu_install_dir"
export KALINTU_BACKUP_DIR="$kalintu_backup_dir"

info 'Rollback-Vorschau'
"$kalintu_install_dir/rollback.sh" --dry-run
printf 'Danach würden entfernt:\n  %s\n  %s\n  %s\n  %s\n' \
    "$kalintu_bin_home/theme" "$kalintu_bin_home/kalintu-theme" \
    "$kalintu_bin_home/kalintu-theme-switcher" "$kalintu_install_dir"
printf 'Sicherungen bleiben erhalten: %s\n' "$kalintu_state_dir"

[[ $mode == --apply ]] || exit 0
require_user_session
"$kalintu_install_dir/rollback.sh" --apply

dock_backup="$kalintu_state_dir/dock-switcher"
desktop_file="$kalintu_data_home/applications/org.gnome.GTK4ThemeSwitcher.desktop"
if [[ -f $desktop_file ]] &&
    cmp -s -- "$kalintu_install_dir/share/applications/org.gnome.GTK4ThemeSwitcher.desktop" "$desktop_file"; then
    if [[ -f $dock_backup/org.gnome.GTK4ThemeSwitcher.desktop ]]; then
        cp -p -- "$dock_backup/org.gnome.GTK4ThemeSwitcher.desktop" "$desktop_file"
    else
        rm -- "$desktop_file"
    fi
fi

# Remove only the expected symlink and the exact installation directory.
if [[ -L $kalintu_bin_home/kalintu-theme ]] &&
    [[ $(readlink -- "$kalintu_bin_home/kalintu-theme") == "$kalintu_install_dir/kalintu-theme" ]]; then
    unlink -- "$kalintu_bin_home/kalintu-theme"
fi
if [[ -L $kalintu_bin_home/theme ]] &&
    [[ $(readlink -- "$kalintu_bin_home/theme") == "$kalintu_install_dir/theme" ]]; then
    unlink -- "$kalintu_bin_home/theme"
fi
if [[ -L $kalintu_bin_home/kalintu-theme-switcher ]] &&
    [[ $(readlink -- "$kalintu_bin_home/kalintu-theme-switcher") == "$kalintu_install_dir/scripts/dock/theme-switcher.py" ]]; then
    unlink -- "$kalintu_bin_home/kalintu-theme-switcher"
elif [[ -f $kalintu_bin_home/kalintu-theme-switcher ]] &&
    grep -Fq -- "KALINTU_THEME_COMMAND=$kalintu_install_dir/theme" "$kalintu_bin_home/kalintu-theme-switcher"; then
    if [[ -f $dock_backup/kalintu-theme-switcher ]]; then
        cp -p -- "$dock_backup/kalintu-theme-switcher" "$kalintu_bin_home/kalintu-theme-switcher"
    else
        rm -- "$kalintu_bin_home/kalintu-theme-switcher"
    fi
fi
rm -rf -- "$kalintu_install_dir"
info "Deinstallation abgeschlossen; Sicherungen liegen in $kalintu_state_dir"

