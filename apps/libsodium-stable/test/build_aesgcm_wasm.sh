#!/bin/bash

set -eu
set -x

cd "$(dirname "$0")"

# Compile to WASM
clang --target=wasm32-unknown-unknown \
    -nostdlib \
    -Wl,--no-entry \
    -Wl,--export=entry \
    -Wl,--allow-undefined \
    -I../src/libsodium/include \
    -L../src/libsodium/.libs \
    -lsodium \
    -o aesgcm_test.wasm \
    aesgcm_test.c 