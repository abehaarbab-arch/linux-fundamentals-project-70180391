#!/usr/bin/env bash
set -euo pipefail
# Checks HTTP 200 on /health.txt and logs result.
URL="${1:-http://localhost/health.txt}"
LOG="${HEALTH_LOG:-$HOME/healthcheck.log}"
CODE="$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)"
TS="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
if [ "$CODE" = "200" ]; then echo "$TS OK $CODE" >> "$LOG"; exit 0; fi
echo "$TS FAIL $CODE" >&2; echo "$TS FAIL $CODE" >> "$LOG"; exit 1
