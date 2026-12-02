#!/bin/bash

# Directory containing the C++ files
CPP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create output directory if it doesn't exist
mkdir -p "${CPP_DIR}/build"

# Find all C++ files and compile them
for cpp_file in "${CPP_DIR}"/*.cpp; do
    if [ -f "$cpp_file" ]; then
        filename=$(basename "$cpp_file" .cpp)
        echo "Compiling $filename.cpp..."
        
        # Compile with clang++ instead of g++
        clang++ -std=c++17 -O2 -Wall -Wextra "$cpp_file" -o "${CPP_DIR}/build/${filename}"
        
        if [ $? -eq 0 ]; then
            echo "Successfully compiled $filename"
        else
            echo "Failed to compile $filename"
        fi
    fi
done

echo "Build complete!" 
