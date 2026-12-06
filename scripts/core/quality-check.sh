#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
cd -- "$project"

mapfile -t shell_files < <(find . -path './backups' -prune -o \
    -path './screenshots' -prune -o -type f -name '*.sh' -print | sort)
shell_files+=(./kalintu-theme)

printf 'Bash-Syntax prüfen (%d Dateien)\n' "${#shell_files[@]}"
for file in "${shell_files[@]}"; do
    bash -n -- "$file"
done

printf 'Persönliche oder fest eingebaute Projektpfade prüfen\n'
if rg -n '/home/[^/]+' \
    --glob '*.sh' --glob '*.py' --glob '!backups/**' --glob '!docs/**' \
    --glob '!scripts/core/quality-check.sh'; then
    printf 'Nicht portable Pfade gefunden.\n' >&2
    exit 1
fi

if command -v shellcheck >/dev/null; then
    shellcheck --severity=warning "${shell_files[@]}"
else
    printf 'Hinweis: shellcheck ist nicht installiert; Prüfung übersprungen.\n'
fi

cache_dir=$(mktemp -d "${TMPDIR:-/tmp}/kalintu-pycache.XXXXXXXX")
trap 'rm -rf -- "$cache_dir"' EXIT
PYTHONPYCACHEPREFIX=$cache_dir python3 -m compileall -q scripts
./tests/test-layout.sh
printf 'Qualitätsprüfung erfolgreich.\n'


