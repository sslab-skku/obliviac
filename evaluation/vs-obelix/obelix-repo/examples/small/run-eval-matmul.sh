#!/bin/bash
# set -eux
set -e


oram_count(){
    OBELIX_ORAM_SYM="data_oram_linear_query"
    count="$(env LD_LIBRARY_PATH=./bin ltrace -x $OBELIX_ORAM_SYM $1 2>&1 | grep $OBELIX_ORAM_SYM | wc -l)"
    echo "ORAM count: $count"
}

run_eval(){
    LD_LIBRARY_PATH=./bin $1
}



cd "$(dirname "$0")"

LENS=(
    # 10
    # 15
    # 20
    # 25
    # 30
    # 35
    # 45
    # 50
    # 55
    # 60
    # 65
    # 70
    # 75
    # 80
    # 100
    # 200
    40
    50
    60
    70
    80
    90
    100
    110
    120
    # 130
    # 140
)

if [ "$EVAL_ONLY" != "1" ]; then
    for len in ${LENS[@]}; do
        make bin/eval-matmul-$len
        make bin/eval-1-matmul-$len
    done
fi

exit

for len in ${LENS[@]}; do
    echo "--------------------------------"
    echo "       len: $len"
    echo "--------------------------------"
    run_eval bin/eval-matmul-$len
    oram_count bin/eval-matmul-$len
done




# LD_LIBRARY_PATH=./bin bin/findmax-10
# LD_LIBRARY_PATH=./bin bin/findmax-20
# LD_LIBRARY_PATH=./bin bin/findmax-30
# LD_LIBRARY_PATH=./bin bin/findmax-40

# LD_LIBRARY_PATH=./bin bin/matmul-10

# bin/matmul-native-o3
# bin/matmul-native-o2


# matmul8x8 obelix-baseline : 50ms
# matmul8x8 native-baseline : 50ms