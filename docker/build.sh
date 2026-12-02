#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"
cd ../

PLATFORM=linux/amd64

docker build --platform="$PLATFORM" \
    -f docker/Dockerfile.obliviac \
    -t "obliviac" \
    .
echo "[Build docker] DONE: obliviac"
