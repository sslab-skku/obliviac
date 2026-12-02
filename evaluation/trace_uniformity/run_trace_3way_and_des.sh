#!/usr/bin/env bash
set -euo pipefail

TRACE_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJ="$(cd "$TRACE_DIR/../.." && pwd)"
cd "$TRACE_DIR"

steps="${1:-500000}"
export FIXED_ORAM_SIZE=2300,2300,4300,8128

(cd "$PROJ" && cargo build --bin single_step_obv)

./run_trace_custom.sh crypto/appliedCryp des "$steps" skip-build &
pid_des=$!
./run_trace_custom.sh crypto/appliedCryp 3way "$steps" skip-build &
pid_3way=$!

wait "$pid_des"
wait "$pid_3way"

python3 plot_trace_3way_and_des.py
