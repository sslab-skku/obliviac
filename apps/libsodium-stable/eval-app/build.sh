#!/bin/bash

set -eu
set -x

cd "$(dirname "$0")"

source ../wasm-cc-libsodium.inc.sh

# (
#     EXPORT_SYMS=(
#         entry
#     )

#     wasm_cc_all hsalsa20.c main
# )

rm -rf build

# List of target files to build
target_list=(
    aead_chacha20poly1305.c
    box.c
    chacha20.c
    hmacsha256.c
    hsalsa20.c
    onetimeauth.c
    sha512.c

    base64.c
    bin2hex.c

    generichash.c # == blake2b
    kdf.c
    scalarmult.c
    xchacha20.c
    siphashx24.c
    kx.c
)

# Build each target
for target in "${target_list[@]}"; do
    wasm_cc_all "$target" main
done
