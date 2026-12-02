#!/bin/bash
set -eu


cd "$(dirname "$0")"

obelix_bin=./obelix-repo/examples/small/bin/

oram_count(){
    OBELIX_ORAM_SYM="data_oram_linear_query"
    env LD_LIBRARY_PATH=$obelix_bin ltrace -x $OBELIX_ORAM_SYM $1 2>&1 | grep $OBELIX_ORAM_SYM | wc -l 
}

run_eval(){
    LD_LIBRARY_PATH=$obelix_bin $1
}

run_eval $obelix_bin/eval-${2:-}-$1 2>&1 | tail -n 2 | head -n 1
oram_count $obelix_bin/eval-1-$1

