#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

JOBS="${JOBS:-$(nproc)}"
BUILD_DIR="${BINARYEN_BUILD_DIR:-$ROOT/binaryen/build/}"

cmake -S binaryen -B "$BUILD_DIR" -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTS=OFF \
    -DBUILD_LLVM_DWARF=ON \
    -DINSTALL_LIBS=OFF

cmake --build "$BUILD_DIR" --target wasm-opt -j "$JOBS"

"$BUILD_DIR/bin/wasm-opt" --version
echo "wasm-opt: $BUILD_DIR/bin/wasm-opt"
