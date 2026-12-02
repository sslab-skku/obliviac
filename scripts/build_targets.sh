#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

OUT_DIR="${OUT_DIR:-bench_build}"
JOBS="${JOBS:-$(nproc)}"

export WASM2OBV="$ROOT"
export USE_APT_EMSCRIPTEN=1
export EMSDK_QUIET=1
export WASM_CC="${WASM_CC:-clang-13}"
export EMCC="${EMCC:-emcc}"

copy_lowered_pair() {
    local src_dir="$1"
    local dst_dir="$2"
    shift 2

    local lowered
    for lowered in "$@"; do
        if [ -f "$src_dir/$lowered.wasm" ]; then
            mkdir -p "$dst_dir"
            cp "$src_dir/$lowered.wasm" "$dst_dir/main.lowered.wasm"
            cp "$src_dir/$lowered.wat" "$dst_dir/main.lowered.wat"
            return
        fi
    done

    lowered="$1"
    mkdir -p "$dst_dir"
    cp "$src_dir/$lowered.wasm" "$dst_dir/main.lowered.wasm"
    cp "$src_dir/$lowered.wat" "$dst_dir/main.lowered.wat"
}

package_crypto() {
    local expected_dir group target src_dir

    find bench_target/crypto -mindepth 2 -maxdepth 2 -type d -name '*.out' | sort | while read -r expected_dir; do
        group="$(basename "$(dirname "$expected_dir")")"
        target="$(basename "$expected_dir")"

        if [ "$group" = "obelix" ]; then
            src_dir="apps/crypto/obelix/src/build/$target"
        else
            src_dir="apps/crypto/$group/data/$target"
        fi

        copy_lowered_pair "$src_dir" "$OUT_DIR/crypto/$group/$target" main.O2.Oz.lowered main.lowered
    done
}

package_libsodium() {
    local expected_dir target src_dir

    find bench_target/real_world/libsodium -mindepth 1 -maxdepth 1 -type d -name '*.out' | sort | while read -r expected_dir; do
        target="$(basename "$expected_dir")"
        src_dir="apps/libsodium-stable/eval-app/build/$target"
        copy_lowered_pair "$src_dir" "$OUT_DIR/real_world/libsodium/$target" main.O2.Oz.lowered
    done
}

package_mbedtls() {
    local expected_dir target src_dir

    find bench_target/real_world/mbedtls -mindepth 1 -maxdepth 1 -type d -name '*.out' | sort | while read -r expected_dir; do
        target="$(basename "$expected_dir")"
        src_dir="apps/mbedtls/eval-fixed/build/$target"
        copy_lowered_pair "$src_dir" "$OUT_DIR/real_world/mbedtls/$target" main.emmalloc.O2.lowered
    done
}

rm -rf "$OUT_DIR"

./apps/crypto/build-all.sh
./apps/crypto/obelix/build_all.sh

./apps/libsodium-stable/build.sh
./apps/libsodium-stable/eval-app/build.sh

(cd apps/mbedtls/mbedtls-wasm && emmake make lib -j "$JOBS")
./apps/mbedtls/eval-fixed/build.sh

package_crypto
package_libsodium
package_mbedtls

echo "wrote $OUT_DIR"
