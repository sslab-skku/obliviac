#!/bin/bash

set -eu

cd "$(dirname "$0")"
if [ -f ~/wasm2obv.env ]; then
    source ~/wasm2obv.env
fi
WASM2OBV="${WASM2OBV:-$(git rev-parse --show-toplevel)}"
# export EMSDK_QUIET=1
if [ -f "$WASM2OBV/emsdk/emsdk_env.sh" ] && [ "${USE_APT_EMSCRIPTEN:-0}" != "1" ]; then
    source "$WASM2OBV/emsdk/emsdk_env.sh"
fi

export CC=emcc
export CFLAGS="-DNDEBUG -U__wasi__ ${CFLAGS:-}"
# export CFLAGS="-O3"

# Regular CFLAGS for the configure script
CONFIGURE_CFLAGS=(
    -U__wasi__
    -mno-bulk-memory
    -mno-sign-ext
)

# Emscripten-specific flags
EMCC_CFLAGS=(
    -s MINIMAL_RUNTIME
    -sNO_EMSCRIPTEN_ASM_CONST=1
    -sDISABLE_EXCEPTION_CATCHING=1
    -sINCLUDE_FULL_LIBRARY=0
)

# Regular LDFLAGS for the configure script
CONFIGURE_LDFLAGS=(
)

# Emscripten-specific flags
EMCC_LDFLAGS=(
    -sMINIMAL_RUNTIME
    -sALLOW_MEMORY_GROWTH=1
    -sINVOKE_RUN=0
    -sENVIRONMENT=web
    -sMODULARIZE=1
    -sSUPPORT_ERRNO=0
    -sUSE_PTHREADS=0
    -sNO_FILESYSTEM=1
    -sNO_EMSCRIPTEN_ASM_CONST=1
    -sNO_DYNAMIC_EXECUTION=1
    -sNO_DISABLE_EXCEPTION_CATCHING=1
    -sINCLUDE_FULL_LIBRARY=0
    -s EXPORT_NAME=wasmMod
)

configure_args=(
    --enable-minimal
    --enable-static=yes
    --enable-shared=no
    --disable-soname-versions
    --disable-pie
    --disable-ssp
    --disable-asm
    # --enable-blocking-random
    # --pre-js ready.js
    # --disable-opt
    --without-pthreads
    --target=wasm32-emscripten
    --prefix="$PWD/em-build/"

    CFLAGS="${CONFIGURE_CFLAGS[*]}"
    LDFLAGS="${CONFIGURE_LDFLAGS[*]}"
)

# First run configure with regular flags
emconfigure ./configure "${configure_args[@]}"

# Then run make with both regular and Emscripten flags
export CFLAGS="${CONFIGURE_CFLAGS[*]} ${EMCC_CFLAGS[*]}"
export LDFLAGS="${CONFIGURE_LDFLAGS[*]} ${EMCC_LDFLAGS[*]}"
emmake make 
emmake make install
# lib -j5
