#!/bin/bash

set -eu

SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
WASM2OBV_PATH="${PROJECT_ROOT}"

if [ -f "$WASM2OBV_PATH/emsdk/emsdk_env.sh" ] && [ "${USE_APT_EMSCRIPTEN:-0}" != "1" ]; then
    source "$WASM2OBV_PATH/emsdk/emsdk_env.sh"
fi

EXPORT_SYMS=()

# Configs
# OPT_ARGS=(O3 O2 O1 O0 Oz)
OPT_ARGS=(O3)
MALLOC_IMPLS=(emmalloc dlmalloc)

WASM_CC_TOTAL_MEMORY_64KB_X=5
WASM_CC_TOTAL_STACK_64KB_X=4

LD_ARGS=(
    # --allow-undefined
    --no-entry
    --export=entry
    --export=__heap_base
    --export=malloc
    --strip-all
    # --strip-all
    # --export=global_allocation

    # --merge-data-segments
    # --no-merge-data-segments
)

wasm_cc_all() {
    local in=$1
    local out_fname=${2:-main}

    for opt_level in ${OPT_ARGS[@]}; do
        for malloc_impl in ${MALLOC_IMPLS[@]}; do
            wasm_cc_mbedtls $in $out_fname $malloc_impl $opt_level
        done
    done

    local in_="${in%.*}"
    local out_d="build/$in_.out"

    rm -f $out_d/*.lowered.* || true
    $WASM2OBV_PATH/apps/scripts/lower.sh $out_d
}

wasm_cc_mbedtls() {
    local in=$1
    local out_fname=${2:-main}
    local malloc_impl=$3 # emmalloc, dlmalloc
    local opt_level=${4:-'O3'}

    local in_="${in%.*}"
    local out_d="build/$in_.out"
    local out_="$out_d/$out_fname.$malloc_impl.$opt_level"
    local cc_ld_args=()

    for ld_arg in ${LD_ARGS[@]}; do
        cc_ld_args+=(-Wl,"$ld_arg")
    done

    for export_sym in ${EXPORT_SYMS[@]}; do
        cc_ld_args+=(-Wl,--export="$export_sym")
    done

    echo "out_d: $out_d"
    mkdir -p "$out_d"

    local mbedtls_dir="$WASM2OBV_PATH/apps/mbedtls/mbedtls-wasm"

    # export EMCC_CFLAGS=""

    # export PATH=$UNEX/emsdk/upstream/bin:$PATH

    # CC=$UNEX/emsdk/upstream/bin/wasm32-clang
    # CC=clang
    CC=emcc
    CC_ARGS=(
        # $(emcc --cflags)

        -I$mbedtls_dir/include
        # -O3
        -$opt_level
        # Use `dlmalloc`, `edch` and `rsa` would not work with `emmalloc`
        -sMALLOC=$malloc_impl

        -sTOTAL_STACK=$((64 *  WASM_CC_TOTAL_STACK_64KB_X))KB
        -sTOTAL_MEMORY=$((64 *  WASM_CC_TOTAL_MEMORY_64KB_X))KB
        # -g

        "${cc_ld_args[@]}"

        -o "$out_.wasm"
        "$in"

        # MBEDTLS LIBS
        $mbedtls_dir/library/libmbedcrypto.a
        $mbedtls_dir/library/libmbedtls.a
        $mbedtls_dir/library/libmbedx509.a
    )

    $CC "${CC_ARGS[@]}"
    wasm2wat --enable-annotations --generate-names $out_.wasm -o $out_.wat
}
