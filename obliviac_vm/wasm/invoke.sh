#!/bin/bash

cd "$(dirname "$0")"

wasmtime_invoke() {
    wasmtime --invoke "$@" 2> >(grep -v "warning:.*--invoke")
}

wasmtime_invoke fibo32 fibo32.wat 1
wasmtime_invoke fibo32 fibo32.wat 2
wasmtime_invoke fibo32 fibo32.wat 10


# Build
wasm2wat_opts=(
    --enable-annotations
    --generate-names
)

wat2wasm_opts=(
    --enable-annotations
    # --generate-names
)

wat2wasm2wat() {
    wat2wasm "$1" ${wat2wasm_opts[@]} -o "$1.wasm"
    wasm2wat "$1.wasm" ${wasm2wat_opts[@]} -o "$1.wat"
}

wat2wasm2wat fibo32.wat
wat2wasm2wat findmax.wat