#!/bin/bash

set -eux

cd "$(dirname "$0")"

obelix_oram_sym="data_oram_linear_query"

make all

LENS=(
    1000 
    # 2000 4000 8000 10000 20000 40000 80000 100000
)
# LENS=(100)

# for len in ${LENS[@]}; do
#     make bin/eval-findmax-$len
# done


# for len in ${LENS[@]}; do
#     LD_LIBRARY_PATH=./bin bin/eval-findmax-$len
# done

# LD_LIBRARY_PATH=./bin perf record -e calls:u bin/eval-findmax-1000
# LD_LIBRARY_PATH=./bin bin/eval-findmax-1000
# LD_LIBRARY_PATH=./bin ltrace -c -e $obelix_oram_sym bin/profile-findmax-1000

# env LD_LIBRARY_PATH=./bin gdb --args ./bin/eval-findmax-1000

env LD_LIBRARY_PATH=./bin ltrace -x $obelix_oram_sym ./bin/profile-findmax-1000 2>&1 | grep $obelix_oram_sym
env LD_LIBRARY_PATH=./bin ltrace -x $obelix_oram_sym ./bin/profile-findmax-1000 2>&1 | grep $obelix_oram_sym | wc -l
env LD_LIBRARY_PATH=./bin ltrace -x $obelix_oram_sym ./bin/profile-findmax-2000 2>&1 | grep $obelix_oram_sym | wc -l


# LD_LIBRARY_PATH=./bin bin/findmax-10
# LD_LIBRARY_PATH=./bin bin/findmax-20
# LD_LIBRARY_PATH=./bin bin/findmax-30
# LD_LIBRARY_PATH=./bin bin/findmax-40

# LD_LIBRARY_PATH=./bin bin/matmul-10

# bin/matmul-native-o3
# bin/matmul-native-o2


# matmul8x8 obelix-baseline : 50ms
# matmul8x8 native-baseline : 50ms