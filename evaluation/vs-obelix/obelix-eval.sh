#!/bin/bash
set -eu


cd "$(dirname "$0")"

obelix_bin=./obelix-repo/examples/small/bin/

run_eval(){
    if [ "${FULL:-0}" = "1" ]; then
        LD_LIBRARY_PATH=$obelix_bin $obelix_bin/eval-$1 2>&1 | tail -n 2 | head -n 1
    else
        LD_LIBRARY_PATH=$obelix_bin $obelix_bin/eval-100-$1 2>&1 | tail -n 2 | head -n 1
    fi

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
    run_eval findmax-$len
done

echo 
echo "histogram"
for len in ${LENS[@]}; do
    run_eval hist-$len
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

echo 
echo "matmul"
for len in ${LENS[@]}; do
    run_eval matmul-$len
done
