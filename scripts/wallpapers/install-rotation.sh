#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
unit_dir=${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user
mode=${1:---dry-run}

if (( $# > 1 )) || [[ $mode != --dry-run && $mode != --apply ]]; then
    printf 'Aufruf: %s [--dry-run|--apply]\n' "$0" >&2
    exit 2
fi

printf 'Benutzertimer: %s/kalintu-wallpaper-rotation.timer\n' "$unit_dir"
printf 'Intervall: alle zehn Minuten; keine Root-Rechte erforderlich.\n'
[[ $mode == --apply ]] || exit 0

install -d -m 0700 -- "$unit_dir"
service_tmp=$(mktemp "$unit_dir/.kalintu-wallpaper.XXXXXXXX")
timer_tmp=$(mktemp "$unit_dir/.kalintu-wallpaper.XXXXXXXX")
trap 'rm -f -- "$service_tmp" "$timer_tmp"' EXIT

cat > "$service_tmp" <<EOF
[Unit]
Description=Rotate Kalintu light and dark wallpapers

[Service]
Type=oneshot
ExecStart=$project/scripts/wallpapers/rotate.sh
EOF

cat > "$timer_tmp" <<'EOF'
[Unit]
Description=Rotate Kalintu wallpapers every ten minutes

[Timer]
OnCalendar=*:0/10
Persistent=true
AccuracySec=1s
Unit=kalintu-wallpaper-rotation.service

[Install]
WantedBy=timers.target
EOF

chmod 0600 "$service_tmp" "$timer_tmp"
mv -fT -- "$service_tmp" "$unit_dir/kalintu-wallpaper-rotation.service"
mv -fT -- "$timer_tmp" "$unit_dir/kalintu-wallpaper-rotation.timer"
systemctl --user daemon-reload
systemctl --user enable --now kalintu-wallpaper-rotation.timer
"$project/scripts/wallpapers/rotate.sh"
