#!/bin/bash -ex
# Get project root directory by finding git root, regardless of where script is called from
SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
WASM2OBV_PATH="${PROJECT_ROOT}"
BINARYEN_PATH="${BINARYEN_PATH:-${WASM2OBV_PATH}/binaryen/bin}"

# Ensure a directory argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

# Check if the provided path is a directory
if [ ! -d "$1" ]; then
    echo "Error: '$1' is not a directory"
    exit 1
fi

# Change to the provided directory
cd "$1"

# Process all .wasm files in the directory
for INPUT_FILE in *.wasm; do
    # Skip if no .wasm files found
    [ -e "$INPUT_FILE" ] || { echo "No .wasm files found in directory '$1'"; exit 1; }
    
    # Get the input filename without extension
    BASENAME=$(basename "$INPUT_FILE" .wasm) # Remove .wasm extension

    # Define output filenames
    OUTPUT_WASM="${BASENAME}.lowered.wasm"
    OUTPUT_WAT="${BASENAME}.lowered.wat"

    ARGS=(
        --remove-imports   
        --directize
        --remove-complex-i64-ops
        --precompute-propagate
        --optimize-instructions
        --flatten
        --i64-to-i32-lowering
        --alignment-lowering
        --precompute-propagate
        --optimize-instructions
        # --inline-functions-with-loops
        # --always-inline-max-function-size=1000
        # --inlining
        --simplify-locals
        --coalesce-locals
        --reorder-locals
        --optimize-instructions
        --rse
        --vacuum
        # --simplify-globals    # Removes unsued globals -> cannot access result_high
        # --code-folding        # Creates lots of locals
        -mvp
        # --all-features
    )
    # "$BINARYEN_PATH/wasm-opt" "$INPUT_FILE" -o "$OUTPUT_WASM" "${ARGS[@]}"
    wasm-opt "$INPUT_FILE" -o "$OUTPUT_WASM" "${ARGS[@]}"

    # Convert the lowered wasm to wat format
    wasm2wat --generate-names "$OUTPUT_WASM" -o "$OUTPUT_WAT"

    # Convert the modified WAT back to WASM
    wat2wasm "$OUTPUT_WAT" -o "$OUTPUT_WASM"
    wasm2wat --generate-names "$OUTPUT_WASM" -o "$OUTPUT_WAT"
    
    echo "Processed $INPUT_FILE -> $OUTPUT_WASM"
done
