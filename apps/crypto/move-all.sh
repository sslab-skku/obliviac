#!/bin/bash -eu

cd "$(dirname "$0")"

# Array of directories to process
DIRS=(
    "appliedCryp"
    "chronos"
    "Felics"
    "ghostrider"
    "libg"
    "supercop"
)

# Iterate through selected directories
for dir in "${DIRS[@]}"; do
    if [ -d "$dir" ] && [ -f "$dir/build.sh" ]; then
        echo "Processing $dir"

        # Overwrite data.out with data (if it exists)
        if [ -d "$dir/data" ]; then
            echo "Removing existing $dir/data.out"
            rm -rf "$dir/data.out"
            echo "Copying $dir/data to $dir/data.out"
            cp -r "$dir/data" "$dir/data.out"
        else
            echo "No data folder found in $dir"
        fi

        # Overwrite data with build (if build exists)
        if [ -d "$dir/build" ]; then
            echo "Removing existing $dir/data"
            rm -rf "$dir/data"
            echo "Copying $dir/build to $dir/data"
            cp -r "$dir/build" "$dir/data"
        else
            echo "No build folder found in $dir"
        fi
    fi
done