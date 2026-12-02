#!/bin/bash
set -eu

# Load environment variables from unex.env and the Emscripten SDK environment
# source ~/unex.env
# export EMSDK_QUIET=1
# source $UNEX/emsdk/emsdk_env.sh

# Change to the directory of this script
cd "$(dirname "$0")"

# Use clang-14 instead of emcc for compilation
CC=clang-14

# Gather all C source files in the current directory
C_SOURCES=(
    *.c
)

# Loop over each source file and compile it to WASM, then generate WAT files
for c_source in ${C_SOURCES[@]}; do
    cflags=(
        --target=wasm32-unknown-unknown
        # Choose your optimization level:
        # -O3 for high optimization
        # -O0 for no optimization
        -O0
        # -Os Optimize for size
        -Oz  # Aggressively optimize for size
        -g   # Include debug information
        -nostdlib        # Do not link against the standard library
        -Wl,--no-entry   # Do not include a default _start entry point
        -Wl,--export=${c_source%.c}  # Export the function with the same name as the source file (without extension)
        -Wl,--allow-undefined  # Allow undefined symbols (useful when functions are provided externally)
    )
    # Compile the source file to a WASM binary
    $CC ${cflags[@]} -o ${c_source%.c}.wasm ${c_source}
    
    # Convert the WASM binary to a human-readable WAT file with annotations and names
    wasm2wat --enable-annotations --generate-names ${c_source%.c}.wasm -o ${c_source%.c}.wat
    
    # Also generate a formatted WAT file with the -f flag
    wasm2wat -f --enable-annotations --generate-names ${c_source%.c}.wasm -o ${c_source%.c}.f.wat
done