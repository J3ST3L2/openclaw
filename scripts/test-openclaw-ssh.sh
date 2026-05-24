#!/usr/bin/env bash
set -euo pipefail

OPENCLAW_DIR="${OPENCLAW_DIR:-/opt/openclaw}"
if [[ "$#" -gt 0 ]]; then
  HOSTS=("$@")
else
  HOSTS=("10.20.60.29" "10.20.60.17")
fi

cd "$OPENCLAW_DIR"

for host in "${HOSTS[@]}"; do
  echo "== $host =="
  docker compose exec -T openclaw-gateway sh -lc \
    "ssh -o BatchMode=yes tberno@$host hostname"
done
