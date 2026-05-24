#!/usr/bin/env bash
set -euo pipefail

OPENCLAW_DIR="${OPENCLAW_DIR:-/opt/openclaw}"
SWITCH_HOST="${SWITCH_HOST:-10.20.99.1}"
SWITCH_USER="${SWITCH_USER:-admin}"

if [[ -z "${SWITCH_PASSWORD:-}" ]]; then
  echo "Set SWITCH_PASSWORD before running this script." >&2
  exit 1
fi

cd "$OPENCLAW_DIR"

docker compose exec -T -e SWITCH_PASSWORD openclaw-gateway sh -lc \
  'sshpass -p "$SWITCH_PASSWORD" ssh \
    -o StrictHostKeyChecking=accept-new \
    -o UserKnownHostsFile=/tmp/openclaw_known_hosts \
    -o PubkeyAuthentication=no \
    "'"$SWITCH_USER@$SWITCH_HOST"'" \
    "show running-config" \
  | grep -Evi "password|ciphertext|radius-server|snmp-server community|key "'
