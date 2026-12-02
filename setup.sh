#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"


if [ ! -d ".git" ]; then
    git init .
fi

cargo build --release
scripts/build_binaryen.sh
