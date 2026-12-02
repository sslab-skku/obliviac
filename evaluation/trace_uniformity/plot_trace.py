#!/usr/bin/env python3
"""Three-panel plot of a simplified JSONL trace from gdb_trace.py.
"""

import argparse
import json
import sys
from collections import Counter
from pathlib import Path
from typing import TypedDict

import matplotlib.pyplot as plt
from matplotlib.colors import to_rgba
from matplotlib.ticker import FuncFormatter


class Record(TypedDict, total=False):
    k: int
    pc: int
    inst: str
    rbx: int | None
    mem_addr: int | None
    oram_addr: int | None
    oram_type: str | None


PcGroup = tuple[list[int], list[int], list[tuple[float, float, float, float]], list[int]]
CollectResult = tuple[
    dict[str | None, PcGroup],
    list[int], list[int], list[str], set[str], bool,
    list[int], list[int],
]
MemStats = tuple[int, int | None, int | None]

# ORAM_COLORS: dict[str, str] = {"M1": "red", "M2": "green", "M3": "blue", "M4": "gray"}
ORAM_COLORS: dict[str, str] = {"M1": "red", "M2": "green", "M3": "blue", "M4": "gray"}

DEFAULT_COLOR: str = "gray"
DEFAULT_ALPHA: float = 1.0
ORAM_ALPHA: float = 0.2
ORAM_SIZE: int = 3
DEFAULT_SIZE: int = 3
ORAM_MARKER: str = "o"
DEFAULT_MARKER: str = "."
DEFAULT_SKIP_STEPS: int = 1000


def load(path: Path) -> list[Record]:
    with open(path) as f:
        return [json.loads(line) for line in f]


def record_mem_addr(record: Record) -> int | None:
    mem_addr = record.get("mem_addr")
    if mem_addr is not None:
        return mem_addr
    # Backward compatibility for traces generated before mem_addr existed.
    return record.get("oram_addr")


def lowest_mem_addr(records: list[Record]) -> int | None:
    best: int | None = None
    for r in records:
        a = record_mem_addr(r)
        if a is not None:
            if best is None or a < best:
                best = a
    return best


def memory_stats(records: list[Record]) -> MemStats:
    count = 0
    first_k: int | None = None
    last_k: int | None = None
    for r in records:
        if record_mem_addr(r) is None:
            continue
        count += 1
        k = r["k"]
        if first_k is None or k < first_k:
            first_k = k
        if last_k is None or k > last_k:
            last_k = k
    return count, first_k, last_k


def collect(records: list[Record], pc_base: int, mem_base: int) -> CollectResult:
    # Group PC points by oram_type (None = non-oram) for per-group markers.
    pc_groups: dict[str | None, PcGroup] = {}
    mem_x: list[int] = []
    mem_y: list[int] = []
    mem_c: list[str] = []
    mem_labels: set[str] = set()
    has_non_oram_mem = False
    rbx_x: list[int] = []
    rbx_y: list[int] = []
    pc_region = pc_base >> 24
    for r in records:
        k = r["k"]
        oid = r.get("oram_type")
        key: str | None = oid if oid in ORAM_COLORS else None

        if (r["pc"] >> 24) == pc_region:
            if key is None:
                color = to_rgba(DEFAULT_COLOR, DEFAULT_ALPHA)
                size = DEFAULT_SIZE
            else:
                color = to_rgba(ORAM_COLORS[key], ORAM_ALPHA)
                size = ORAM_SIZE
            g = pc_groups.setdefault(key, ([], [], [], []))
            g[0].append(k)
            g[1].append(r["pc"] - pc_base)
            g[2].append(color)
            g[3].append(size)

        a = record_mem_addr(r)
        if a is not None:
            mem_x.append(k)
            mem_y.append(a - mem_base)
            if key is not None:
                mem_c.append(ORAM_COLORS[key])
                mem_labels.add(key)
            else:
                mem_c.append(DEFAULT_COLOR)
                has_non_oram_mem = True

        rbx = r.get("rbx")
        if rbx is not None:
            rbx_x.append(k)
            rbx_y.append(rbx)

    return (pc_groups, mem_x, mem_y, mem_c, mem_labels, has_non_oram_mem,
            rbx_x, rbx_y)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("input", type=Path)
    ap.add_argument("-o", "--output", type=Path, default=None)
    ap.add_argument("--k-range", type=str, default=None,
                    help="Limit trace to k-range 'LO:HI'")
    ap.add_argument("--skip-steps", type=int, default=DEFAULT_SKIP_STEPS,
                    help="Skip records with k below this value")
    args = ap.parse_args()

    out = args.output or args.input.with_suffix(".v4.png")
    all_records = load(args.input)
    records = all_records
    if args.skip_steps:
        records = [r for r in records if r["k"] >= args.skip_steps]
    if args.k_range:
        lo, hi = (int(x) for x in args.k_range.split(":"))
        records = [r for r in records if lo <= r["k"] < hi]
    total_mem_count, total_mem_first, total_mem_last = memory_stats(all_records)

    # Anchor PC offsets to the most populous 16 MiB region so a stray
    # trampoline PC doesn't push the JIT cluster against the ceiling.
    if records:
        region = Counter(r["pc"] >> 24 for r in records).most_common(1)[0][0]
        pc_base = min(r["pc"] for r in records if (r["pc"] >> 24) == region)
    else:
        pc_base = 0
    mem_base = lowest_mem_addr(records) or 0
    (pc_groups, mem_x, mem_y, mem_c, mem_labels, has_non_oram_mem,
     rbx_x, rbx_y) = collect(records, pc_base, mem_base)

    fig, (ax_pc, ax_mem, ax_rbx) = plt.subplots(
        3, 1, figsize=(8, 5), sharex=True,
        gridspec_kw={"hspace": 0.08, "height_ratios": [3, 3, 1]},
    )

    if records:
        lo = min(r["k"] for r in records)
        hi = max(r["k"] for r in records)
    else:
        lo = 0
        hi = 0
    ax_pc.set_xlim(left=lo, right=hi)
    ax_mem.set_xlim(left=lo, right=hi)
    ax_rbx.set_xlim(left=lo, right=hi)

    # One scatter per oram group so each can use its own marker shape.
    # Draw non-oram first so labeled points sit on top.
    for key in sorted(pc_groups, key=lambda k: (k is not None, k or "")):
        xs, ys, cs, ss = pc_groups[key]
        marker = ORAM_MARKER if key else DEFAULT_MARKER
        ax_pc.scatter(xs, ys, s=ss, c=cs, marker=marker, edgecolors="none",
                      zorder=2)
    ax_pc.set_ylabel(f"PC offset\nfrom 0x{pc_base:x}")
    ax_pc.yaxis.set_major_formatter(FuncFormatter(lambda y, _: f"0x{int(y):x}"))
    ax_pc.grid(True, alpha=0.3)
    legend_entries = [("IXUs", DEFAULT_COLOR, DEFAULT_MARKER)] + [
        (f"oram {mid}", ORAM_COLORS[mid], ORAM_MARKER)
        for mid in sorted(mem_labels)
    ]
    ax_pc.legend(
        [plt.scatter([], [], c=c, marker=m, s=40) for _, c, m in legend_entries],
        [label for label, _, _ in legend_entries], loc="upper right")


    # PLOT: MEMORY ACCESSES
    # Mem panel: all memory operands, relative to the lowest recorded address.
    ax_mem.grid(True, alpha=0.3)
    if mem_x:
        ax_mem.scatter(mem_x, mem_y, s=1, c=mem_c, edgecolors="none")
    else:
        if total_mem_count:
            print(
                "warning: no memory addresses remain after filters "
                f"(input has {total_mem_count} memory records at "
                f"k={total_mem_first}..{total_mem_last}; "
                "try --skip-steps 0 or a wider --k-range)",
                file=sys.stderr,
            )
        else:
            print(
                "warning: input contains no mem_addr/oram_addr records",
                file=sys.stderr,
            )
        ax_mem.text(
            0.5, 0.5, "no mem_addr points after filters",
            transform=ax_mem.transAxes, ha="center", va="center",
            color=DEFAULT_COLOR,
        )
    ax_mem.set_ylabel(f"mem addr\nfrom 0x{mem_base:x}")
    ax_mem.yaxis.set_major_formatter(FuncFormatter(
        lambda y, _: f"0x{int(y):x}"))
    mem_legend = []
    if has_non_oram_mem:
        mem_legend.append(("mem", DEFAULT_COLOR))
    mem_legend.extend((mid, ORAM_COLORS[mid]) for mid in sorted(mem_labels))
    if mem_legend:
        ax_mem.legend([plt.scatter([], [], c=c, marker=".", s=40)
                       for _, c in mem_legend],
                      [lab for lab, _ in mem_legend], loc="upper right")

    # PLOT: Virtual Program Counter trace
    # rbx trace.
    ax_rbx.grid(True, alpha=0.3)
    ax_rbx.scatter(rbx_x, rbx_y, s=1, c="green", marker=".", edgecolors="none")
    ax_rbx.set_ylabel("rbx")
    ax_rbx.set_xlabel("k-th executed x86-64 instruction")
    ax_rbx.ticklabel_format(axis="y", style="plain", useOffset=False)
    ax_rbx.legend([plt.scatter([], [], c="green", marker="o", s=40)],
                  [f"rbx ({len(rbx_x)})"], loc="upper right")

    fig.suptitle(f"single_step_obv memory trace: {args.input.name}")

    fig.tight_layout()
    fig.savefig(out, dpi=300)
    pdf = out.with_suffix(".pdf")
    fig.savefig(pdf)
    print(f"saved {out} and {pdf}", file=sys.stderr)


if __name__ == "__main__":
    main()
