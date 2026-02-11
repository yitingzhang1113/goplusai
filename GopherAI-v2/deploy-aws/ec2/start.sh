#!/usr/bin/env bash
set -euo pipefail

REGION="us-east-1"
ACCOUNT="715841341403"
IMAGE="${ACCOUNT}.dkr.ecr.${REGION}.amazonaws.com/gopherai:latest"
CONTAINER_NAME="gopherai"

if ! command -v aws >/dev/null 2>&1; then
  echo "aws CLI not found. Please install awscli first." >&2
  exit 127
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "docker not found. Please install Docker Desktop (macOS) or Docker Engine (Linux)." >&2
  exit 127
fi

if [[ "${REGION}" == "<region>" || "${ACCOUNT}" == "<account>" ]]; then
  echo "Please edit start.sh and replace <region> and <account> with your AWS values." >&2
  exit 2
fi

aws ecr get-login-password --region "${REGION}" | docker login --username AWS --password-stdin "${ACCOUNT}.dkr.ecr.${REGION}.amazonaws.com"

docker pull "${IMAGE}"

# 停掉旧容器（若存在）
docker rm -f "${CONTAINER_NAME}" >/dev/null 2>&1 || true

# 运行容器，挂载配置目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

docker run -d \
  --name "${CONTAINER_NAME}" \
  -p 9090:9090 \
  -v "${PROJECT_ROOT}/config:/app/config" \
  -e GIN_MODE=release \
  "${IMAGE}"

echo "GopherAI started on port 9090"
