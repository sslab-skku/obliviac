#!/bin/bash
set -eux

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

for len in ${LENS[@]}; do
    make bin/eval-findmax-$len
    make bin/eval-1-findmax-$len
    make bin/eval-100-findmax-$len

    make bin/eval-hist-$len
    make bin/eval-1-hist-$len
    make bin/eval-100-hist-$len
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

for len in ${LENS[@]}; do
    make bin/eval-matmul-$len
    make bin/eval-1--matmul-$len
    make bin/eval-100--matmul-$len
done