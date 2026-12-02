#!/bin/bash -eu

cd "$(dirname "$0")"

emu_args=(
    --input ./tests/data/sort_bubble.asm
    --trace
    --trace-delay 1
    --call @entry
    --dump-stdout
)

cargo run --bin obv-emu -- "${emu_args[@]}"


emu_help(){
    cargo run --bin obv-emu -- --help
}