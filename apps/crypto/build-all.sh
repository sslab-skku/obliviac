#!/bin/bash -eu

cd "$(dirname "$0")"

# Array of directories to process
DIRS=(
    "appliedCryp"
    "botan"
    "chronos"
    "Felics"
    "ghostrider"
    "libg"
    "supercop"
)

# Iterate through selected directories
for dir in "${DIRS[@]}"; do
    if [ -d "$dir" ] && [ -f "$dir/build.sh" ]; then
        echo "Building $dir"
        (cd "$dir" && ./build.sh)
        
        # # Copy data to data.out if it exists
        # if [ -d "$dir/data" ]; then
        #     echo "Copying data to data.out in $dir"
        #     cp -r "$dir/data" "$dir/data.out"
        # fi
        
        # # Copy build folder to data
        # if [ -d "$dir/build" ]; then
        #     echo "Copying build to data in $dir"
        #     cp -r "$dir/build" "$dir/data"
        # fi
    fi
done

