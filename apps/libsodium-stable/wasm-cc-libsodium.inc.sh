#!/bin/bash
# cd "$(dirname "$0")"

set -eu

if [ -f ~/wasm2obv.env ]; then
    source ~/wasm2obv.env
fi
WASM2OBV="${WASM2OBV:-$(git rev-parse --show-toplevel)}"
export EMSDK_QUIET=1
# source $WASM2OBV/emsdk/emsdk_env.sh


export PKG_CONFIG_PATH="$WASM2OBV/apps/libsodium-stable/em-build/lib/pkgconfig"


LIBSODIUM_CFLAGS=$(pkg-config --cflags libsodium)
LIBSODIUM_LDFLAGS=$(pkg-config --libs-only-L libsodium)
LIBSODIUM_LDLIBS=$(pkg-config --libs-only-l libsodium)

if [ -f ~/wasm2obv.env ]; then
    source ~/wasm2obv.env
fi
export EMSDK_QUIET=1
if [ -f "$WASM2OBV/emsdk/emsdk_env.sh" ] && [ "${USE_APT_EMSCRIPTEN:-0}" != "1" ]; then
    source "$WASM2OBV/emsdk/emsdk_env.sh"
fi

EXPORT_SYMS=()
WASM_CC_TOTAL_MEMORY_64KB_X=1
WASM_CC_TOTAL_STACK_1KB_X=4


# Configs
OPT_ARGS=(O3 O2 O1 O0)
# OPT_ARGS=(O3)
SZ_OPT_ARGS=(
    # "" 
    # Os 
    Oz
)
MALLOC_IMPLS=(
    "" 
    emmalloc 
    dlmalloc
    )
# MALLOC_IMPLS=()

LD_ARGS=(
    # --allow-undefined
    --no-entry
    --export=entry
    # --export=__heap_base
    # --export=malloc
    --strip-all
    # --strip-all
    # --export=global_allocation

    # --merge-data-segments
    # --no-merge-data-segments
)

wasm_cc_all() {
    local in=$1
    local out_fname=${2:-main}

    for opt_level in "${OPT_ARGS[@]}"; do
        for malloc_impl in "${MALLOC_IMPLS[@]}"; do
            for sz_opt_level in "${SZ_OPT_ARGS[@]}"; do
                wasm_cc_libsodium $in $out_fname $malloc_impl $opt_level $sz_opt_level
            done
        done
    done

    local in_="${in%.*}"
    local out_d="build/$in_.out"

    rm -f $out_d/*.lowered.* || true

    $WASM2OBV/apps/scripts/lower.sh $out_d
}

wasm_cc_libsodium() {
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

    CC=emcc
    CC_ARGS=(
        -static
        "$LIBSODIUM_CFLAGS"
        "$LIBSODIUM_LDFLAGS"
        "$LIBSODIUM_LDLIBS"
        -g

        # -Xclang -target-feature
        # -Xclang -bulk-memory

        -mno-bulk-memory
        # -mno-bulk-memory-opt
        -mno-sign-ext
        -fno-stack-protector

        -sTOTAL_STACK=$((1 *  WASM_CC_TOTAL_STACK_1KB_X))KB
        -sTOTAL_MEMORY=$((64 *  WASM_CC_TOTAL_MEMORY_64KB_X))KB
        -sGLOBAL_BASE=256
        -sIMPORTED_MEMORY=0
        -sSTANDALONE_WASM=1
        -sNO_FILESYSTEM=1
        -sDEFAULT_LIBRARY_FUNCS_TO_INCLUDE=[]
        -$opt_level
        -Os

        "${cc_ld_args[@]}"

        -o "$out_.wasm"
        "$in"
    )

    $CC "${CC_ARGS[@]}"
    wasm2wat --enable-annotations --generate-names $out_.wasm -o $out_.wat
}
