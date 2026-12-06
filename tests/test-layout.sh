#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

required=(
    README.md LICENSE VERSION install.sh uninstall.sh kalintu-theme theme rollback.sh
    docs/ARCHITECTURE.md docs/PROJECT-WORKFLOW.md docs/SECURITY.md
    scripts/core/common.sh scripts/dock/theme-switcher.py scripts/desktop/codex-appearance.sh
    scripts/wallpapers/playlist.sh assets/wallpapers/light-01.png
    scripts/wallpapers/rotate.sh scripts/wallpapers/install-rotation.sh
    scripts/dock/device-toggle.sh
    assets/wallpapers/light-02.png assets/wallpapers/dark-01.png
    assets/wallpapers/dark-02.png assets/wallpapers/SHA256SUMS
    share/themes/Kalintu-Light/gnome-shell/gnome-shell.css
    assets/icons/Kalintu/index.theme assets/icons/Kalintu/COPYRIGHT
    share/applications/org.gnome.GTK4ThemeSwitcher.desktop
)
for path in "${required[@]}"; do
    [[ -e $project/$path ]] || {
        printf 'Erforderlicher Projektpfad fehlt: %s\n' "$path" >&2
        exit 1
    }
done

for executable in install.sh uninstall.sh kalintu-theme theme rollback.sh scripts/core/quality-check.sh scripts/wallpapers/playlist.sh scripts/wallpapers/rotate.sh scripts/wallpapers/install-rotation.sh; do
    [[ -x $project/$executable ]] || {
        printf 'Datei ist nicht ausführbar: %s\n' "$executable" >&2
        exit 1
    }
done

# The public installer must remain read-only unless --apply is explicit.
grep -Fq 'mode=${1:---dry-run}' "$project/install.sh"
grep -Fq 'apt-get -o Debug::NoLocking=1 --simulate' "$project/install.sh"
grep -Fq 'KALINTU_BACKUP_DIR' "$project/rollback.sh"
grep -Fq 'device)' "$project/kalintu-theme"
grep -Fq 'toggle)' "$project/kalintu-theme"

printf 'Strukturtests erfolgreich.\n'

