#!/usr/bin/env bash
set -euo pipefail
# Rebuilds image, restarts container, and runs healthcheck.sh.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
docker build -t mysite:1.0 "$DIR"
docker rm -f portfolio >/dev/null 2>&1 || true
docker run -d --name portfolio --restart unless-stopped -p 80:80 mysite:1.0 >/dev/null
"$DIR/scripts/healthcheck.sh" "http://localhost/health.txt"
