#!/usr/bin/env bash
# Build ISO SeeOS di dalam container Docker (berjalan di distro apa pun).
#   ./build.sh            -> build ISO ke folder out/
#   ./build.sh --no-cache -> build ulang image builder dari nol
set -euo pipefail
cd "$(dirname "$0")"

IMAGE=seeos-builder
CACHE_VOLUME=seeos-apt-cache
BUILD_ARGS=()
[ "${1:-}" = "--no-cache" ] && BUILD_ARGS+=(--no-cache)

command -v docker >/dev/null || { echo "Docker belum terpasang." >&2; exit 1; }

docker build "${BUILD_ARGS[@]}" -t "$IMAGE" -f docker/Dockerfile .

docker run --rm --privileged \
	-e HOST_UID="$(id -u)" -e HOST_GID="$(id -g)" \
	-v "$PWD":/src \
	-v "$CACHE_VOLUME":/work/cache \
	"$IMAGE"
