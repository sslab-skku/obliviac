#!/bin/bash -eu

#include "../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif


cd "$(dirname "$0")"

source ../../wasm-cc.inc.sh

# Process all .c files in the current directory
for c_file in histogram*.c; do
    if [ -f "$c_file" ]; then
        (
            EXPORT_SYMS=(
                in
                out
            )
            
            wasm_cc "$c_file" main
        )
    fi
done

# Process all .c files in the current directory
for c_file in findmax*.c; do
    if [ -f "$c_file" ]; then
        (
            EXPORT_SYMS=(
                in
                out
            )
            
            wasm_cc "$c_file" main
        )
    fi
done

# Process all .c files in the current directory
for c_file in matmul*.c; do
    if [ -f "$c_file" ]; then
        (
            EXPORT_SYMS=(
                in1
                in2
                out
            )
            
            wasm_cc "$c_file" main
        )
    fi
done