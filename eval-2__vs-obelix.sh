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

if [[ -z "${HOME:-}" ]]; then
    HOME="$(getent passwd "$(id -u)" | cut -d: -f6 || echo /tmp)"
    export HOME
fi

git config --global --add safe.directory "$PWD" >/dev/null 2>&1 || true

for cargo_dir in "${CARGO_HOME:-$HOME/.cargo}/bin" /home/*/.cargo/bin; do
    [[ -d "$cargo_dir" ]] || continue
    [[ -n "${CARGO_HOME:-}" ]] || export CARGO_HOME="$(dirname "$cargo_dir")"
    user_home="$(dirname "$(dirname "$cargo_dir")")"
    [[ -n "${RUSTUP_HOME:-}" || ! -d "$user_home/.rustup" ]] || export RUSTUP_HOME="$user_home/.rustup"
    export PATH="$cargo_dir:$PATH"
done

export PATH="$PWD/binaryen/build/bin:$PWD/target/release:$PATH"
source setup_env.sh

profile="endpoints"
OUT_DIR="$PWD/eval_reporduce/z_eval-2.out"
if [[ "$full" -eq 1 ]]; then
    profile="paper"
    OUT_DIR="$PWD/eval_reporduce/z_eval-2.combined.out"
fi

mkdir -p "$OUT_DIR"
OUT_DIR="$(cd "$OUT_DIR" && pwd)"

(
    cd evaluation/vs-obelix
    echo "[eval-2] profile=$profile"

    ./prepare_ghostrider.py "$profile"
    ./gen_params.py "$profile"

    ./eval_ghostrider.py "$profile" "$OUT_DIR"

    ./plot_ghostrider_scalability.py \
        "$OUT_DIR/scalability_raw.csv" \
        "$OUT_DIR/ghostrider_speedup"

    if [[ "$full" -eq 1 ]]; then
        ./plot_vs-obelix.v3.py
    fi
)

echo "[eval-2] output: $OUT_DIR"
