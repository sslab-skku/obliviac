#!/bin/bash
set -eux


oram_count(){
    OBELIX_ORAM_SYM="data_oram_linear_query"
    env LD_LIBRARY_PATH=./bin ltrace -x $OBELIX_ORAM_SYM $1 2>&1 | grep $OBELIX_ORAM_SYM | wc -l
}

run_eval(){
    LD_LIBRARY_PATH=./bin $1
}



cd "$(dirname "$0")"

LENS=(
    # 1000
    # 2000
    4000
    8000
    10000
    20000
    40000
    80000
    100000
    200000
    # 400000
)

for len in ${LENS[@]}; do
    make bin/eval-findmax-$len
    make bin/eval-1-findmax-$len
done

# for len in ${LENS[@]}; do
#     run_eval bin/eval-findmax-$len
#     oram_count bin/eval-findmax-$len
# done




# LD_LIBRARY_PATH=./bin bin/findmax-10
# LD_LIBRARY_PATH=./bin bin/findmax-20
# LD_LIBRARY_PATH=./bin bin/findmax-30
# LD_LIBRARY_PATH=./bin bin/findmax-40

# LD_LIBRARY_PATH=./bin bin/matmul-10

# bin/matmul-native-o3
# bin/matmul-native-o2


# matmul8x8 obelix-baseline : 50ms
# matmul8x8 native-baseline : 50ms