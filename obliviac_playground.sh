#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

main(){
    if ! [ -f /.dockerenv ] && [[ "${NO_DOCKER:-0}" != "1" ]]; then
        export NO_DOCKER=1
        exec ./docker/run -- ./obliviac_playground.sh "$@"
    fi

    BASE=obliviac_playground
    OUT=$BASE.wasm

    emcc_args=(
        -O2 -Oz  -s STANDALONE_WASM=1
        -s BINARYEN_EXTRA_PASSES=--flatten,--i64-to-i32-lowering,--alignment-lowering,-mvp 
        --no-entry  -Wl,--export=main  -Wl,--export=input  -Wl,--export=output  -o "$BASE.wasm"
    )

    emcc $BASE.c "${emcc_args[@]}" 

    cargo build --release


    echo
    echo -----------------------------------------------------------------

    run_playground \
        --wasm "$BASE.wasm"\
        --symbol "output"\
        --len 32

    echo ------------------------------------------------------------------
    echo

}

in_docker() {
    if [[ "$PWD" == /workspace/obliviac-public/ ]]; then
        return 0
    fi

    return 1
}


main "$@"
