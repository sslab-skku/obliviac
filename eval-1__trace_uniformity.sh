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

OUT_DIR="$PWD/eval_reporduce/z_eval-1.out"
TRACE_DIR="$PWD/evaluation/trace_uniformity"
steps=50000
[[ "$full" -eq 0 ]] || steps=500000

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

echo "[eval-1] trace uniformity: steps=$steps"
"$TRACE_DIR/run_trace_3way_and_des.sh" "$steps"

cp "$TRACE_DIR/out/custom__crypto_appliedCryp__des.png" "$OUT_DIR/des.png"
cp "$TRACE_DIR/out/custom__crypto_appliedCryp__3way.png" "$OUT_DIR/3way.png"
cp "$TRACE_DIR/out/custom__crypto_appliedCryp__des.jsonl" "$OUT_DIR/des.jsonl"
cp "$TRACE_DIR/out/custom__crypto_appliedCryp__3way.jsonl" "$OUT_DIR/3way.jsonl"
cp "$TRACE_DIR/trace_3way_and_des.png" "$OUT_DIR/"
cp "$TRACE_DIR/trace_3way_and_des.pdf" "$OUT_DIR/"

echo "[eval-1] output: $OUT_DIR"
