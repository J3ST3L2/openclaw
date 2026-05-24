#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${IMAGE_NAME:-openclaw-with-ssh:latest}"
OPENCLAW_DIR="${OPENCLAW_DIR:-/opt/openclaw}"
BUILD_DIR="${BUILD_DIR:-/opt/openclaw-local-image}"

docker build -t "$IMAGE_NAME" "$BUILD_DIR"
cd "$OPENCLAW_DIR"
docker compose up -d --force-recreate openclaw-gateway
docker compose ps

