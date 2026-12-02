#!/bin/bash

# set -eu

cd "$(dirname "$0")"

source ../wasm-cc-mbedtls.inc.sh

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        key
        out
    )

    wasm_cc_all eval_aes.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out1
    )

    wasm_cc_all eval_base64.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out1
        out2
    )

    wasm_cc_all eval_base64.c main
)


(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        key
        nonce
        out
    )

    wasm_cc_all eval_chacha20.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
    
        out
    )

    wasm_cc_all eval_ecdh.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out
    )

    wasm_cc_all eval_md5.c main
)


(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        buf
        out
    )

    wasm_cc_all eval_rsa_pub_priv.c main
)

(
    # We need to change the `static` to `extern` before this
    EXPORT_SYMS=(
        in
        out
    )

    wasm_cc_all eval_rsa.c main
)