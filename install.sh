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

packages=(ptyxis yaru-theme-gtk yaru-theme-gnome-shell yaru-theme-icon fonts-ubuntu sqlite3)
payload=(
    VERSION LICENSE README.md CHANGELOG.md kalintu-theme theme rollback.sh
    apply-desktop-profile.sh ptyxis-bashrc.sh scripts share references assets
)

require_command apt-get
require_command dpkg-query
require_command gsettings
require_command dconf
require_command gdbus
require_command install
require_safe_install_path

[[ -r /etc/os-release ]] || fail '/etc/os-release fehlt.'
# Kali is a hard boundary: Ubuntu packages and other distributions have not
# been tested for this port and must never be modified automatically.
distribution=$(. /etc/os-release; printf '%s' "${ID:-}")
[[ $distribution == kali ]] || fail "Unterstützt wird Kali Linux; erkannt: ${distribution:-unbekannt}"

info 'Geplante Paketinstallation (APT-Simulation)'
apt-get -o Debug::NoLocking=1 --simulate install "${packages[@]}"

info "Installationsziel: $kalintu_install_dir"
info "Sicherungsziel: $kalintu_backup_dir"
printf 'Nutzdaten:\n'
printf '  %s\n' "${payload[@]}"

if [[ $mode == --dry-run ]]; then
    info 'Vorschau beendet; es wurde nichts verändert.'
    printf 'Zum Anwenden: %s --apply\n' "$0"
    exit 0
fi

require_user_session

# Only APT requires elevated privileges. Desktop changes and backups continue
# under the original user identity.
info 'Paketinstallation'
sudo -n true 2>/dev/null || sudo -v
sudo apt-get install --no-remove "${packages[@]}"

staging=$(mktemp -d "${TMPDIR:-/tmp}/kalintu-install.XXXXXXXX")
trap 'rm -rf -- "$staging"' EXIT
install -d -m 0700 -- "$staging/root" "$kalintu_backup_dir" "$kalintu_bin_home"
for item in "${payload[@]}"; do
    cp -a -- "$project/$item" "$staging/root/"
done

# Build the complete payload first, then move it atomically into place. Never
# overwrite an existing installation silently.
if [[ -e $kalintu_install_dir || -L $kalintu_install_dir ]]; then
    fail "Installationsziel existiert bereits: $kalintu_install_dir"
fi
install -d -m 0700 -- "$(dirname -- "$kalintu_install_dir")"
mv -T -- "$staging/root" "$kalintu_install_dir"
ln -s -- "$kalintu_install_dir/kalintu-theme" "$kalintu_bin_home/kalintu-theme"
ln -s -- "$kalintu_install_dir/theme" "$kalintu_bin_home/theme"

export KALINTU_BACKUP_DIR="$kalintu_backup_dir"
info 'Desktopprofil anwenden'
"$kalintu_install_dir/scripts/wallpapers/playlist.sh" --generate
"$kalintu_install_dir/scripts/wallpapers/install-rotation.sh" --apply
"$kalintu_install_dir/apply-desktop-profile.sh"
"$kalintu_install_dir/scripts/ptyxis/window.sh" --apply
"$kalintu_install_dir/scripts/gtk/nautilus-window.sh" --apply
"$kalintu_install_dir/scripts/gtk/cursor.sh" --apply
"$kalintu_install_dir/scripts/gtk/cursor.sh" --apply --typografie
"$kalintu_install_dir/scripts/desktop/appearance.py" apply
"$kalintu_install_dir/scripts/desktop/appearance.py" apply --obere-leiste
"$kalintu_install_dir/scripts/desktop/appearance.py" apply --dock-groesse
"$kalintu_install_dir/scripts/desktop/appearance.py" apply --typografie
"$kalintu_install_dir/scripts/desktop/appearance.py" apply --akzentfarbe
"$kalintu_install_dir/scripts/desktop/appearance.py" apply --ptyxis-bash
"$kalintu_install_dir/scripts/desktop/theme-mode.sh" dark --apply
"$kalintu_install_dir/scripts/desktop/codex-appearance.sh" --apply
"$kalintu_install_dir/scripts/dock/install-switcher.sh" --apply

info 'Installation abgeschlossen. Ein Neustart wurde nicht ausgeführt.'
printf 'Status prüfen: %s/theme status\n' "$kalintu_bin_home"

