#!/usr/bin/env bash
set -euo pipefail

TRACE_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJ="$(cd "$TRACE_DIR/../.." && pwd)"
cd "$PROJ"

if [[ -x "$PROJ/.venv/bin/python3" ]]; then
    PYTHON="$PROJ/.venv/bin/python3"
else
    PYTHON="python3"
fi

SKIP_TRACE=0
POSITIONAL=()
for arg in "$@"; do
    case "$arg" in
        --skip) SKIP_TRACE=1 ;;
        *) POSITIONAL+=("$arg") ;;
    esac
done

MAX="${POSITIONAL[2]:-400000}"
OUT_DIR="$TRACE_DIR/out"
CFG_DIR="$TRACE_DIR/configs"
SKIP_BUILD="${POSITIONAL[3]:-}"
OCYCLE="$CFG_DIR/custom.ocycle.json"
ORAM="$CFG_DIR/custom.oram.json"
mkdir -p "$OUT_DIR"

GROUP="${POSITIONAL[0]:-crypto/appliedCryp}"
TARGET="${POSITIONAL[1]:-des}"

export FIXED_ORAM_SIZE="${FIXED_ORAM_SIZE:-8128}"

json_array_csv() {
    sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\\[\\([^]]*\\)\\].*/\\1/p" "$2" |
        tr -d '[:space:]'
}

FO="$(json_array_csv fo_periods "$ORAM")"
MEMSZ="$(json_array_csv memsz_dcsf "$ORAM")"

tag="custom__${GROUP//\//_}__${TARGET}"
jsonl="$OUT_DIR/$tag.jsonl"
png="$OUT_DIR/$tag.png"
log="$OUT_DIR/$tag.gdb.log"

if [[ "$SKIP_TRACE" -eq 0 && -f "$jsonl" ]]; then
    rows="$(wc -l < "$jsonl" | tr -d ' ')"
    if [[ "$rows" -ge "$MAX" ]]; then
        SKIP_TRACE=1
    fi
fi

echo "[trace-custom] $GROUP/$TARGET  fo=$FO  memsz=$MEMSZ  max=$MAX  skip=$SKIP_TRACE" >&2

if [[ "$SKIP_TRACE" -eq 0 ]]; then
    if [[ "$SKIP_BUILD" != "skip-build" ]]; then
        cargo build --bin single_step_obv
    fi
    BIN="$PROJ/target/debug/single_step_obv"
    nm "$BIN" 2>/dev/null | grep 'T single_step_entry' \
        || { echo "single_step_entry symbol missing in $BIN" >&2; exit 1; }

    gdb -batch -nx \
        -ex "set \$obv_trace_out = \"$jsonl\"" \
        -ex "set \$obv_trace_max_steps = $MAX" \
        -ex "source $TRACE_DIR/gdb_trace.py" \
        --args "$BIN" \
            --group="$GROUP" --target="$TARGET" \
            --ocycle="$OCYCLE" \
            --fo-periods="$FO" \
            --memsz-dcsf="$MEMSZ" \
        >"$log"
else
    [[ -f "$jsonl" ]] || { echo "--skip: $jsonl missing, can't reuse" >&2; exit 1; }
    echo "[trace-custom] --skip: reusing $jsonl" >&2
fi

"$PYTHON" "$TRACE_DIR/plot_trace.py" "$jsonl" -o "$png"
