#!/bin/bash

cd "$(dirname "$0")"

python3 generate_histogram.py 4000 8000 10000 20000 40000 80000 100000 200000
python3 generate_findmax.py 4000 8000 10000 20000 40000 80000 100000 200000
python3 generate_matmul.py 40 50 60 70 80 90 100 110 120

cd "src"
./build.sh

# cd "../testcase"
# ./build_c.sh

# mkdir -p "output"
# cd "output"

# for bin in ../build/*; do
#     bin_name=$(basename "$bin")
#     echo "Running $bin_name"
#     ../build/"$bin_name"
# done
