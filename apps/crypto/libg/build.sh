#!/bin/bash -eu

#include "../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif

cd "$(dirname "$0")"

source ../wasm-cc.inc.sh

# TWO_EXPORT_FILES=(
#     LED.c
#     TWINE_encrypt.c
#     PRESENT.c
# )

# for file in *.c; do
#     if [[ " ${TWO_EXPORT_FILES[@]} " =~ " ${file} " ]]; then
#         EXPORT_SYMS=(
#             in_key
#             in
#         )
#     else
#         EXPORT_SYMS=(
#             in_key
#             in
#             out
#         )
#     fi
    
#     wasm_cc "$file" main
# done

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
    )

    wasm_cc camellia.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
        in
        out
    )

    wasm_cc des.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
        in
        out
    )

    wasm_cc seed.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
        in
        out
    )

    wasm_cc twofish.c main
)

