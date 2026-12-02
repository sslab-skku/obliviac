#!/bin/bash
set -eu

source ~/unex.env
export EMSDK_QUIET=1
source $UNEX/emsdk/emsdk_env.sh

cd "$(dirname "$0")"

# CC=emcc
CC=clang-14

C_SOURCES=(
    *.c
)

for c_source in ${C_SOURCES[@]}; do
    cflags=(
        --target=wasm32-unknown-unknown
        # -O3
        -O0
        # -Os # Optimize for size
        -Oz # Aggressively Optimize for size
        -g
        -nostdlib
        -Wl,--no-entry
        -Wl,--export=${c_source%.c}
        -Wl,--export=entry
        -Wl,--allow-undefined

        # -Wl,--strip-all
        # -Wl,--export=__heap_base
        # -Wl,--whole-archive
        # --whole-archive
        # -Wl,--export-all
        # -Wl,--all-static
        # -Wl,--
    )
    $CC ${cflags[@]} -o ${c_source%.c}.wasm ${c_source}
    # wasm-opt -Oz -o ${c_source%.c}.wasm ${c_source%.c}.wasm
    wasm2wat --enable-annotations --generate-names ${c_source%.c}.wasm -o ${c_source%.c}.wat
    wasm2wat -f --enable-annotations --generate-names ${c_source%.c}.wasm -o ${c_source%.c}.f.wat
done
