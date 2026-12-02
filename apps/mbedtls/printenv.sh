#!/bin/bash -eu

DIR="$(dirname "$0")"

echo MBEDTLS_NATIVE_LIBS=$DIR/mbedtls-native/library
echo MBEDTLS_WASM_LIBS=$DIR/mbedtls-wasm/library

exit -1