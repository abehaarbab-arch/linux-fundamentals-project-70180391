#!/usr/bin/env bash
set -euo pipefail
# Creates timestamped tar.gz backup of site/ and keeps latest 3.
SRC="${1:-$HOME/portfolio-project/site}"
DEST="${2:-$HOME/backups}"
[ -d "$SRC" ] || { echo "Missing $SRC" >&2; exit 1; }
mkdir -p "$DEST"
tar -czf "$DEST/site-$(date -u +%Y%m%d-%H%M%S).tar.gz" -C "$(dirname "$SRC")" "$(basename "$SRC")"
ls -1t "$DEST"/site-*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm -f --
