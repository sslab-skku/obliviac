#!/bin/bash
set -eu


cd "$(dirname "$0")"

obelix_bin=./obelix-repo/examples/small/bin/

oram_count(){
    OBELIX_ORAM_SYM="data_oram_linear_query"
    env LD_LIBRARY_PATH=$obelix_bin ltrace -x $OBELIX_ORAM_SYM $1 2>&1 | grep $OBELIX_ORAM_SYM | wc -l 
}


LENS=(
    4000
    8000
    10000
    20000
    40000
    80000
    100000
    200000
)

echo "findmax"
for len in ${LENS[@]}; do
    oram_count $obelix_bin/eval-1-findmax-$len
done

echo "histogram"
for len in ${LENS[@]}; do
    oram_count $obelix_bin/eval-1-hist-$len
done

LENS=(
    40
    50
    60
    70
    80
    90
    100
    110
    120
)

echo "matmul"
for len in ${LENS[@]}; do
    oram_count $obelix_bin/eval-1-matmul-$len
done
