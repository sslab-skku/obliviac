#!/bin/bash

cd "$(dirname "$0")"
mkdir -p "./build"

# Find all C++ files and compile them
for c_file in *.c; do
    if [ -f "$c_file" ]; then
        filename=$(basename "$c_file" .c)
        echo "Compiling $filename.c..."
        
        # Compile with clang++ instead of g++
        clang++ -std=c++17 -O2 -Wall -Wextra "$c_file" -o "./build/${filename}"
        
        if [ $? -eq 0 ]; then
            echo "Successfully compiled $filename"
        else
            echo "Failed to compile $filename"
        fi
    fi
done

echo "Build complete!" 