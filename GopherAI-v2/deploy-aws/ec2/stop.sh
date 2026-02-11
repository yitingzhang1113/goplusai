#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="gopherai"

docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true

echo "GopherAI stopped"
