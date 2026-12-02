#!/bin/bash
# == OUTPUTS ==
# * build/libeval_mbedtls.so
# - build/*.wasm
set -eu

source ~/wasm2obv.env
export EMSDK_QUIET=1
source $WASM2OBV/emsdk/emsdk_env.sh

cd "$(dirname "$0")"

BUILD_DIR=build
mkdir -p $BUILD_DIR

C_SOURCES=(
    eval-lib/eval_*.c
    # eval-lib/eval_base64.c
    # eval-lib/eval_rsa.c
)
TARGETS=(${C_SOURCES[@]%.*})

main(){

    for target in "${TARGETS[@]}"; do
        echo "Building $target..."
        build_wasm $target emmalloc O3
        build_wasm $target emmalloc O0
        build_wasm $target dlmalloc O3
        build_wasm $target dlmalloc O0

    done

    build_native eval-lib/eval_*.c

    echo Done!


    nm_so_files(){
        nm -gD $BUILD_DIR/*.so | grep "eval_" 
    }
    ls_output_files(){
        ls -al $BUILD_DIR/*.{wasm,so}
    }
    ls_wasm_files(){
        ls -al $BUILD_DIR/*.wasm
    }
    ls_so_files(){
        ls -al $BUILD_DIR/*.so
    }


    echo ""

    echo_call ls_so_files
    echo ""

    echo_call ls_wasm_files
    echo ""

    echo_call nm_so_files
    echo ""
    # Lower all wasm files in build directory
    echo "Lowering wasm files..."
    # Remove any previously lowered wasm files
    rm -f $BUILD_DIR/*.lowered.wasm
    rm -f $BUILD_DIR/*.lowered.wat
    ./lower.sh $BUILD_DIR
    echo "Done lowering wasm files"
    echo ""

}

build_wasm(){
    local target=$1
    local malloc_impl=$2 # emmalloc, dlmalloc
    local opt_level=${3:-'O3'}
    local target_basename=$(basename $target)

    local output=$BUILD_DIR/$target_basename.$malloc_impl.$opt_level

    local mbedtls_dir="$PWD/mbedtls-wasm"

    # export EMCC_CFLAGS=""

    # export PATH=$UNEX/emsdk/upstream/bin:$PATH

    # CC=$UNEX/emsdk/upstream/bin/wasm32-clang
    # CC=clang
    CC=emcc
    CC_ARGS=(
        # $(emcc --cflags)

        # -O3
        -$opt_level
        -I$mbedtls_dir/include
        -Wl,--no-entry
        -Wl,--export=__heap_base
        -Wl,--export=malloc
        # -Wl,--export=calloc
        # -Wl,--export=_malloc
        # -Wl,--export=_calloc
        -Wl,--strip-all

        # Use `dlmalloc`, `edch` and `rsa` would not work with `emmalloc`
        -sMALLOC=$malloc_impl
        # -sMALLOC=dlmalloc       # A powerful general-purpose malloc,
        # -sMALLOC=emmalloc     # A simple and compact malloc designed for emscripten,  

        # May be use custom malloc
        # -sABORTING_MALLOC=1 # Use

        -Wl,--export=$target_basename

        # Output file
        -o $output.wasm

        # Source file
        $target.c

        # MBEDTLS LIBS
        $mbedtls_dir/library/libmbedcrypto.a  
        $mbedtls_dir/library/libmbedtls.a  
        $mbedtls_dir/library/libmbedx509.a
    )

    $CC "${CC_ARGS[@]}"
    wasm2wat --generate-names $output.wasm -o $output.wat
}

build_native(){
    local c_sources=("$@")
    local output=$BUILD_DIR/libeval_mbedtls.so

    local mbedtls_dir="$PWD/mbedtls-native"

    CC=clang-14
    CC_ARGS=(
        -O3
        -I$mbedtls_dir/include

        # -c
        -fPIC
        -shared
        # -static

        # -Wl,--export-dynamic-symbol=$target_basename

        # Output file
        -o $output

        # Source file
        ${c_sources[@]}

        # MBEDTLS LIBS
        $mbedtls_dir/library/libmbedcrypto.a
        $mbedtls_dir/library/libmbedtls.a
        $mbedtls_dir/library/libmbedx509.a

    )

    $CC "${CC_ARGS[@]}"

}

echo_call(){
    local fn=$1; shift
    (
        echo -en "\e[1m$ "
        (( $# > 0 )) && echo "set -- $@ ;"
        echo "$(declare -f $fn | sed '1d;2d;$d' | sed 's/^\s*//' )"
        echo -en "\e[0m"
        $fn "$@"
    ) | sed 's/^/    /'
}

main "$@"