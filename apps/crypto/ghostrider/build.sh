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
        in
    )

    wasm_cc binsearch.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
    )

    wasm_cc dijkstra.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out
    )

    wasm_cc findmax.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out
    )

    wasm_cc histogram.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in1
        in2
        out
    )

    wasm_cc matmul.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in1
        in2
        out
    )

    wasm_cc matmul_16.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in1
        in2
        out
    )

    wasm_cc matmul_32.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in1
        in2
        out
    )

    wasm_cc matmul_64.c main
)

    # We need to change the `static` to `extern` before this
(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
    )

    # Ubuntu clang 13 miscompiles this VLA-heavy target with -Oz by restoring
    # __stack_pointer to a constant after countSort's stack allocation.
    OPT_ARGS=(-O2)
    wasm_cc rsort.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        output
    )

    wasm_cc modexp.c main
)
