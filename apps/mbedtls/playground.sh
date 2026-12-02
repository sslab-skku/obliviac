#!/bin/bash
set -eu

source ~/unex.env
source $UNEX/emsdk/emsdk_env.sh

# touch eval_md5.c
# touch dist/
make all


# dist/eval-md5.wasm: ./eval_md5.c $(LIBS) | dist
# 	$(CC) -o $@ $(WASM_CFLAGS) -s ENVIRONMENT=web -s WASM=1 $^

MBEDTLS_LIBS=(
    mbedtls/library/libmbedcrypto.a  
    mbedtls/library/libmbedtls.a  
    mbedtls/library/libmbedx509.a
    )

WASM_CFLAGS=(
    -O3
	-Imbedtls/include
	-Wl,--no-entry
	-Wl,--export=__heap_base
    -Wl,--export=malloc
    -Wl,--export=calloc
	-Wl,--strip-all
)

build_wasm(){
    local src=$1
    local dst=$2
}

target=eval_rsa
emcc "${WASM_CFLAGS[@]}" -Wl,--export=eval_rsa -o dist/$target.wasm $target.c "${MBEDTLS_LIBS[@]}"
wasm2wat --generate-names dist/$target.wasm -o dist/$target.wat

code -r dist/$target.wat
