#!/usr/bin/env python3
"""Evaluate Wasmi and Wasmtime for the real-world targets."""

import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BENCH_SCRIPTS_DIR = SCRIPT_DIR.parent
sys.path.insert(0, str(BENCH_SCRIPTS_DIR))

from bench_utils import (
    bench_wasmi,
    bench_wasmtime,
    cargo_build_all,
    proj_dir,
)

PROJ = proj_dir()
OUT_TXT = SCRIPT_DIR / "wasm_rt.txt"

TARGETS = [
    ["real_world/libsodium", "aead_chacha20poly1305"],
    ["real_world/libsodium", "base64"],
    ["real_world/libsodium", "chacha20"],
    ["real_world/libsodium", "hmacsha256"],
    ["real_world/libsodium", "hsalsa20"],
    ["real_world/libsodium", "sha512"],
    ["real_world/libsodium", "siphashx24"],
    ["real_world/libsodium", "generichash"],
    ["real_world/libsodium", "bin2hex"],
    ["real_world/libsodium", "kdf"],
    ["real_world/libsodium", "onetimeauth"],
    ["real_world/mbedtls", "eval_aes"],
    ["real_world/mbedtls", "eval_base64"],
    ["real_world/mbedtls", "eval_chacha20"],
    ["real_world/mbedtls", "eval_md5"],
]

def measure(repeat: int = 1):
    rows = []
    for group, target in TARGETS:
        wasmtime_avg = int(
            sum(bench_wasmtime(group, target) for _ in range(repeat)) / repeat
        )
        wasmi_avg = int(
            sum(bench_wasmi(group, target) for _ in range(repeat)) / repeat
        )
        ratio = wasmi_avg / wasmtime_avg if wasmtime_avg > 0 else float("nan")
        rows.append({
            "group": group,
            "target": target,
            "wasmtime_ns": wasmtime_avg,
            "wasmi_ns": wasmi_avg,
            "wasmi/wasmtime": ratio,
        })
        print(
            f"{group:<24} {target:<26} "
            f"{wasmtime_avg:>15} {wasmi_avg:>15} {ratio:>8.2f}"
        )
    return rows


def render_aligned(rows, headers, aligns, fmts):
    cells = [[fmt(r[h]) for h, fmt in zip(headers, fmts)] for r in rows]
    widths = [
        max(len(h), max((len(c[i]) for c in cells), default=0))
        for i, h in enumerate(headers)
    ]

    def fmt_row(values):
        parts = []
        for v, w, a in zip(values, widths, aligns):
            parts.append(v.ljust(w) if a == "<" else v.rjust(w))
        return "  ".join(parts).rstrip()

    lines = [fmt_row(headers), "  ".join("-" * w for w in widths)]
    lines.extend(fmt_row(c) for c in cells)
    return "\n".join(lines) + "\n"


def write_txt(rows, path: Path):
    headers = ["group", "target", "wasmtime_ns", "wasmi_ns", "wasmi/wasmtime"]
    aligns = ["<", "<", ">", ">", ">"]
    fmts = [
        str, str,
        lambda v: f"{v}",
        lambda v: f"{v}",
        lambda v: f"{v:.2f}",
    ]
    path.write_text(render_aligned(rows, headers, aligns, fmts))


def main():
    if len(sys.argv) > 2:
        raise SystemExit(f"usage: {sys.argv[0]} [repeat]")
    repeat = int(sys.argv[1]) if len(sys.argv) == 2 else 1
    out = OUT_TXT

    cargo_build_all()
    rows = measure(repeat=repeat)
    write_txt(rows, out)
    print(f"\nWrote {len(rows)} rows to {out}")


if __name__ == "__main__":
    main()
