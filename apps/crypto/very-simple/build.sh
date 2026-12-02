#!/bin/bash -eu

cd "$(dirname "$0")"

source ../wasm-cc.inc.sh


(
    EXPORT_SYMS=(
        out
    )

    wasm_cc arr_add_num.c main
)

