#!/bin/bash -eu

#include "../common.h"

#include <stdint.h>
#ifdef __NO_WASM__
#include <unistd.h>
#endif

cd "$(dirname "$0")"
source ../wasm-cc.inc.sh

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=2
    wasm_cc aes.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=16
    wasm_cc camellia.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=8
    wasm_cc cast128.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=2
    wasm_cc des.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=8
    wasm_cc kasumi.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=40
    wasm_cc misty.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=9
    wasm_cc seed.cpp main

    EXPORT_SYMS=(
        in_key
        in
        out
    )
    WASM_CC_STACK_SZ_X16=272
    wasm_cc twofish.cpp main
)

