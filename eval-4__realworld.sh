#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

full=0
for arg in "$@"; do
    case "$arg" in
        --full) full=1 ;;
        -h|--help) echo "usage: $0 [--full]"; exit 0 ;;
        *) echo "usage: $0 [--full]" >&2; exit 2 ;;
    esac
done

source setup_env.sh

OUT_DIR="$PWD/eval_reporduce/z_eval-4.out"
mkdir -p "$OUT_DIR"
OUT_DIR="$(cd "$OUT_DIR" && pwd)"

wasm_repeat=100
obv_repeat=1
if [[ "$full" -eq 1 ]]; then
    obv_repeat=100
fi

(
    cd evaluation/realworld
    echo "[eval-4] wasm_repeat=$wasm_repeat obv_repeat=$obv_repeat"
    [[ "$full" -eq 0 ]] || python ./gen_params.py force

    python ./eval_wasm_rts.py "$wasm_repeat"
    python ./eval_obv.py "$obv_repeat"

    cp wasm_rt.txt obv.txt result.txt data.json "$OUT_DIR/"
)

echo "[eval-4] output: $OUT_DIR"
