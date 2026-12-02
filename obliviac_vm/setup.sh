#!/bin/bash -eu

echo "export VOM_ROOT=$PWD; source $PWD/obv.env" > ~/obv.env

install_str="
source ~/obv.env
"

echo "$install_str" >> ~/.bashrc
echo "$install_str" >> ~/.zshrc
