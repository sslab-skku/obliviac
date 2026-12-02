#!/bin/bash

set -eu

PROJECT_ROOT=$(git rev-parse --show-toplevel)
WASM2OBV_PATH="${PROJECT_ROOT}"

# OPT_ARGS=(-O3 -Oz -Os)
# OPT_ARGS=(-O2)
OPT_ARGS=(-O2 -Oz)

EXPORT_SYMS=()

# WASM_CC_MEM_PAGE_N=1
# Original:WASM_CC_STACK_SZ_X16=2
WASM_CC_STACK_SZ_X16=${WASM_CC_STACK_SZ_X16:-2}

# WASM_CC_TOTAL_MEMORY_64KB_X=1
# WASM_CC_TOTAL_STACK_1KB_X=4

LD_ARGS=(
    # --allow-undefined
    --no-entry
    --export=entry
    --global-base=256
    # --export=global_allocation

    # --merge-data-segments 
    # --no-merge-data-segments
)

function wasm_cc(){
    local in=$1
    local out_fname=${2:-default}
    local in_="${in%.*}"
    local out_d="build/$in_.out"
    local out_="$out_d/$out_fname"
    local cc_ld_args=()
    
    echo "out_d: $out_d"
    mkdir -p "$out_d"

    for ld_arg in ${LD_ARGS[@]}; do
        cc_ld_args+=(-Wl,"$ld_arg")
    done

    cc_ld_args+=(
        # -Wl,--max-memory="$(((2**16)*WASM_CC_MEM_PAGE_N))"
        # -Wl,--initial-memory="$(((2**16)*WASM_CC_MEM_PAGE_N))"
    )

    for export_sym in ${EXPORT_SYMS[@]}; do
        cc_ld_args+=(-Wl,--export="$export_sym")
    done

    # echo "cc_ld_args: ${cc_ld_args[@]}"

    cc_args=(
        --target=wasm32-unknown-unknown
        # --target=wasm32-unknown
        # --mcpu=mvp

        # -fno-short-wchar
        # -fno-signed-char

        -mno-bulk-memory

        "${OPT_ARGS[@]}"
        -g   # Include debug information
        -nostdlib        # Do not link against the standard library


        "${CC_ARGS[@]}"
        "${cc_ld_args[@]}"

        -z stack-size="$(((2**4)*WASM_CC_STACK_SZ_X16))"
        -o "$out_.wasm"
        "$in"
    )

    "${WASM_CC:-clang}" "${cc_args[@]}"

    wasm2wat --enable-annotations --generate-names $out_.wasm -o $out_.wat
    wasm2wat -f --enable-annotations --generate-names $out_.wasm -o $out_.f.wat
    rm -f $out_d/*.lowered.* || true
    $WASM2OBV_PATH/apps/scripts/lower.sh $out_d
}
