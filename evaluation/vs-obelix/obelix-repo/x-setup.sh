#!/bin/bash -eu

JOBS="${JOBS:-$(nproc)}"

# export CC=clang-15
# export CXX=clang++-15
# export CC=clang-15
mkdir -p obelix-build
cmake llvm/ \
    -B obelix-build \
    -G Ninja \
    -DLLVM_ENABLE_PROJECTS="clang;lld;compiler-rt" \
    -DLLVM_TARGETS_TO_BUILD=X86 \
    -DLLVM_CCACHE_BUILD=true \
    -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_ENABLE_ASSERTIONS=true \
    -DLLVM_USE_LINKER=lld \
    -DBUILD_SHARED_LIBS=true \
    -DCOMPILER_RT_BUILD_LIBFUZZER=false

    # -DCMAKE_C_COMPILER=clang-11 \
    # -DCMAKE_CXX_COMPILER=clang++-11 \
 

cmake --build obelix-build -j"$JOBS"
