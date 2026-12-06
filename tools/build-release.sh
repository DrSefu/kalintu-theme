#!/usr/bin/env bash
set -euo pipefail

project=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
version=$(<"$project/VERSION")
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
    printf 'VERSION muss für ein Release stabiles SemVer enthalten: %s\n' "$version" >&2
    exit 1
}
[[ -n ${SOURCE_DATE_EPOCH:-} ]] || {
    printf 'SOURCE_DATE_EPOCH muss für einen reproduzierbaren Build gesetzt sein.\n' >&2
    exit 1
}

output="$project/dist"
archive="$output/kalintu-theme-$version.tar.gz"
install -d -- "$output"

# Keep machine state and private visual evidence out of public artifacts.
tar --sort=name --owner=0 --group=0 --numeric-owner \
    --mtime="@$SOURCE_DATE_EPOCH" \
    --exclude='.git' --exclude='backups' --exclude='screenshots' \
    --exclude='dist' --exclude='__pycache__' \
    -C "$(dirname -- "$project")" -czf "$archive" "$(basename -- "$project")"
sha256sum "$archive" > "$archive.sha256"
printf '%s\n%s\n' "$archive" "$archive.sha256"

