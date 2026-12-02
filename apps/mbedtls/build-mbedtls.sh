#!/bin/bash
set -eu

cd "$(dirname "$0")"
source ~/wasm2obv.env
export EMSDK_QUIET=1
source $WASM2OBV/emsdk/emsdk_env.sh

main(){
    case ${1:-all} in 
    #@ Usage: ./build-mbedtls.sh [all|clean|rebuild|help]
        all)            
            echo -e "\e[1m\nBuild native... \e[0m "
            build_mbedtls_native

            echo -e "\e[1m\nBuild wasm... \e[0m "
            build_mbedtls_wasm
        ;;
        -c|clean)
            echo -e "\e[1m\nClean native... \e[0m"
            (cd mbedtls-native && make clean)

            echo -e "\e[1m\nClean wasm... \e[0m "
            (cd mbedtls-wasm && emmake make clean)
        ;;
        -r|rebuild)
            main clean; main all  ;;
        -h|help)
            grep -E '#[@]' $0 | sed -E 's/#[@]\s*//g' ;;
    esac
}

build_mbedtls_native(){
    (
        export CC=clang-14
        cd mbedtls-native
        make SHARED=1 lib -j4
    )
}

build_mbedtls_wasm(){
    (
        cd mbedtls-wasm
        emmake make lib -j4
    )
}

main "$@"
