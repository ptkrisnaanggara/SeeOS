#!/bin/bash
# Dijalankan di dalam container: salin sumber -> /work, build ISO, salin ke /src/out.
set -euo pipefail

SRC=/src
WORK=/work

rsync -a --delete \
	--exclude '.git' --exclude 'out' --exclude 'cache' \
	"$SRC/" "$WORK/"

cd "$WORK"
lb clean >/dev/null 2>&1 || true
lb config
lb build

mkdir -p "$SRC/out"
for iso in "$WORK"/*.iso; do
	cp -v "$iso" "$SRC/out/"
	( cd "$SRC/out" && sha256sum "$(basename "$iso")" > "$(basename "$iso").sha256" )
done
cp build.log "$SRC/out/" 2>/dev/null || true

if [ -n "${HOST_UID:-}" ]; then
	chown -R "${HOST_UID}:${HOST_GID:-$HOST_UID}" "$SRC/out"
fi
echo "Selesai. ISO ada di folder out/"
