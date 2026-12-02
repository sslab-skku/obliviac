#/bin/bash -eux

git submodule init
git submodule update

sudo apt-get install wabt

cmake . && make -j$(nproc)