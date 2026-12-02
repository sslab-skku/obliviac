#!/bin/bash -eu

cd "$(dirname "$0")"

source ../wasm-cc.inc.sh


(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
        in
    )

    wasm_cc 3way.c main
)

(
    EXPORT_SYMS=(
        in_key
        in
        out
    )

    wasm_cc des.c main
)

(
    EXPORT_SYMS=(
        in_key
        in
    )

    wasm_cc loki91.c main
)