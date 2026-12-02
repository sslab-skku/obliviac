#!/usr/bin/env python3
"""Plot GhostRider-derived OBLIVIAC-vs-Obelix scalability results."""

from __future__ import annotations

import csv
import math
import sys
from pathlib import Path
from statistics import mean

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter, MaxNLocator, NullFormatter


SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_RAW_CSV = SCRIPT_DIR / "out_scalability" / "scalability_raw.csv"
WORKLOAD_ORDER = ("binsearch", "findmax", "histogram", "rsort", "dijkstra", "matmul")
PAPER_COLUMN_WIDTH_IN = 3.375
WORKLOAD_COLORS = {
    "binsearch": "#0B3D91",
    "findmax": "#C43B3B",
    "histogram": "#1B7F5A",
    "rsort": "#7A4AB8",
    "dijkstra": "#A36200",
    "matmul": "#146C94",
}
WORKLOAD_MARKERS = {
    "binsearch": "o",
    "findmax": "s",
    "histogram": "^",
    "rsort": "D",
    "dijkstra": "P",
    "matmul": "X",
}


def parse_float(value: str) -> float | None:
    if value is None or value == "":
        return None
    return float(value)


def parse_int(value: str) -> int | None:
    if value is None or value == "":
        return None
    return int(value)


def load_rows(path: Path) -> list[dict]:
    with path.open(newline="") as f:
        rows = list(csv.DictReader(f))
    if not rows:
        raise SystemExit(f"no rows in {path}")
    for row in rows:
        row["size"] = int(row["size"])
        row["speedup_x"] = parse_float(row["speedup_x"])
        row["oram_reduction_x"] = parse_float(row.get("oram_reduction_x", ""))
        row["obelix_oram_cnt"] = parse_int(row.get("obelix_oram_cnt", ""))
        row["obliviac_oram_cnt"] = parse_int(row.get("obliviac_oram_cnt", ""))
        row["obelix_ns"] = int(row["obelix_ns"])
        row["obliviac_ns"] = int(row["obliviac_ns"])
    return rows


def geomean(values: list[float]) -> float:
    positive = [v for v in values if v > 0]
    return math.exp(mean(math.log(v) for v in positive))


def size_label(workload: str, size: int) -> str:
    if workload == "matmul":
        return f"{size}x{size}"
    if workload == "dijkstra":
        return str(size)
    if size % 1000 == 0:
        return f"{size // 1000}K"
    return str(size)


def speedup_tick(value: float, _pos) -> str:
    if value >= 10:
        return f"{value:.0f}x"
    if value >= 1:
        return f"{value:.1f}x".replace(".0x", "x")
    return f"{value:.2f}x".replace("0.", ".")


def count_tick(value: float, _pos) -> str:
    if value >= 1_000_000:
        return f"{value / 1_000_000:.0f}M"
    if value >= 1_000:
        return f"{value / 1_000:.0f}K"
    return f"{value:.0f}"


def draw_speedup(rows: list[dict], out_prefix: Path) -> None:
    by_workload = {
        workload: sorted(
            [row for row in rows if row["workload"] == workload],
            key=lambda row: row["size"],
        )
        for workload in WORKLOAD_ORDER
    }
    speedups = [row["speedup_x"] for row in rows if row["speedup_x"] is not None]
    if not speedups:
        raise SystemExit("raw CSV does not contain speedup_x values")

    fig, axes = plt.subplots(2, 3, figsize=(7.0, 4.2), sharey=True)
    fig.subplots_adjust(left=0.08, right=0.99, bottom=0.13, top=0.86, wspace=0.12, hspace=0.32)

    y_min = min(0.5, min(speedups) * 0.82)
    y_max = max(2.0, max(speedups) * 1.18)
    ticks = [0.5, 0.75, 1, 2, 5, 10, 20, 50]
    ticks = [tick for tick in ticks if y_min <= tick <= y_max]

    for ax, workload in zip(axes.flat, WORKLOAD_ORDER):
        wr = by_workload[workload]
        if not wr:
            ax.set_visible(False)
            continue

        x = list(range(len(wr)))
        y = [row["speedup_x"] for row in wr]
        labels = [size_label(workload, row["size"]) for row in wr]

        ax.axhline(1.0, color="#666666", linewidth=0.8, linestyle="--", zorder=1)
        ax.plot(
            x,
            y,
            color=WORKLOAD_COLORS[workload],
            marker="o",
            markersize=4.0,
            linewidth=1.7,
            zorder=3,
        )
        ax.fill_between(x, y, [1.0] * len(y), color=WORKLOAD_COLORS[workload], alpha=0.10, zorder=2)
        ax.set_title(workload, fontsize=10, pad=2)
        ax.set_xticks(x)
        ax.set_xticklabels(labels, rotation=30, ha="right")
        ax.set_yscale("log")
        ax.set_ylim(y_min, y_max)
        ax.set_yticks(ticks)
        ax.yaxis.set_major_formatter(FuncFormatter(speedup_tick))
        ax.yaxis.set_minor_formatter(NullFormatter())
        ax.grid(True, axis="y", which="major", color="#DDDDDD", linewidth=0.5)
        ax.tick_params(axis="both", labelsize=8)

        local_gm = geomean([v for v in y if v is not None])
        ax.text(
            0.03,
            0.94,
            f"gm {local_gm:.2f}x",
            transform=ax.transAxes,
            ha="left",
            va="top",
            fontsize=8,
            bbox={"boxstyle": "round,pad=0.2", "fc": "white", "ec": "#BBBBBB", "lw": 0.4},
        )

    fig.suptitle(
        f"OBLIVIAC speedup over Obelix on GhostRider-derived targets "
        f"(geomean {geomean(speedups):.2f}x)",
        fontsize=11,
    )
    fig.supxlabel("Input size", fontsize=9)
    fig.supylabel("Speedup over Obelix (higher is better)", fontsize=9)

    out_prefix.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_prefix.with_suffix(".pdf"))
    fig.savefig(out_prefix.with_suffix(".png"), dpi=220)
    plt.close(fig)


def draw_input_trend(rows: list[dict], out_prefix: Path) -> None:
    trend_rows = [
        row
        for row in rows
        if row["speedup_x"] is not None
        and row["obelix_oram_cnt"] is not None
        and row["obliviac_oram_cnt"] is not None
        and row["speedup_x"] > 0
        and row["obelix_oram_cnt"] > 0
        and row["obliviac_oram_cnt"] > 0
    ]
    if not trend_rows:
        print("Skipping speedup/ORAM input trend plot: no ORAM count data in raw CSV")
        return

    by_workload = {
        workload: sorted(
            [row for row in trend_rows if row["workload"] == workload],
            key=lambda row: row["size"],
        )
        for workload in WORKLOAD_ORDER
    }
    speed_ticks = [0.5, 0.75, 1, 2, 5, 10, 20, 50, 100]

    fig, axes = plt.subplots(2, 3, figsize=(PAPER_COLUMN_WIDTH_IN, 2.6))
    fig.subplots_adjust(left=0.12, right=0.88, bottom=0.18, top=0.76, wspace=0.70, hspace=0.88)

    for index, (ax, workload) in enumerate(zip(axes.flat, WORKLOAD_ORDER)):
        wr = by_workload.get(workload, [])
        if not wr:
            ax.set_visible(False)
            continue
        sizes = [row["size"] for row in wr]
        x = list(range(len(sizes)))
        speed = [row["speedup_x"] for row in wr]
        obelix_oram = [row["obelix_oram_cnt"] for row in wr]
        obliviac_oram = [row["obliviac_oram_cnt"] for row in wr]
        local_oram = obelix_oram + obliviac_oram
        speed_min = min(0.5, min(speed) * 0.82)
        speed_max = max(1.2, max(speed) * 1.18)
        oram_max = max(local_oram) * 1.12
        labels = [size_label(workload, size) for size in sizes]

        ax2 = ax.twinx()
        ax.axhline(1.0, color="#777777", linewidth=0.7, linestyle="--", zorder=1)
        ax.plot(
            x,
            speed,
            color="#0B3D91",
            marker=WORKLOAD_MARKERS[workload],
            markersize=2.3,
            linewidth=0.9,
            label="speedup",
            zorder=3,
        )
        ax2.plot(
            x,
            obelix_oram,
            color="#C43B3B",
            marker=WORKLOAD_MARKERS[workload],
            markersize=2.3,
            linewidth=0.9,
            linestyle="--",
            label="Obelix ORAM",
            zorder=3,
        )
        ax2.plot(
            x,
            obliviac_oram,
            color="#D98A1F",
            marker=WORKLOAD_MARKERS[workload],
            markersize=2.3,
            linewidth=0.9,
            linestyle=":",
            label="OBLIVIAC ORAM",
            zorder=3,
        )

        ax.set_title(workload, fontsize=7, pad=1)
        ax.set_xlim(-0.35, max(len(x) - 1, 0) + 0.35)
        ax.set_xticks(x)
        ax.set_xticklabels(labels, rotation=60, ha="right")
        ax.set_yscale("log")
        ax.set_ylim(speed_min, speed_max)
        ax.set_yticks([tick for tick in speed_ticks if speed_min <= tick <= speed_max])
        ax.yaxis.set_major_formatter(FuncFormatter(speedup_tick))
        ax.yaxis.set_minor_formatter(NullFormatter())
        ax.tick_params(axis="x", labelsize=6, pad=1)
        ax.tick_params(axis="y", labelsize=6, colors="#0B3D91", labelleft=True, pad=1)
        ax.yaxis.get_offset_text().set_visible(False)
        ax.grid(True, axis="y", which="major", color="#DDDDDD", linewidth=0.5)

        ax2.set_ylim(0, oram_max)
        ax2.yaxis.set_major_locator(MaxNLocator(nbins=4))
        ax2.yaxis.set_major_formatter(FuncFormatter(count_tick))
        ax2.tick_params(axis="y", labelsize=6, colors="#C43B3B", labelright=True, pad=1)
        ax2.yaxis.get_offset_text().set_visible(False)

    lines = [
        plt.Line2D([0], [0], color="#0B3D91", marker="o", linewidth=0.9),
        plt.Line2D([0], [0], color="#C43B3B", marker="o", linewidth=0.9, linestyle="--"),
        plt.Line2D([0], [0], color="#D98A1F", marker="o", linewidth=0.9, linestyle=":"),
    ]
    fig.legend(
        lines,
        ["Speedup", "Obelix ORAM count", "OBLIVIAC ORAM count"],
        loc="upper center",
        bbox_to_anchor=(0.5, 0.89),
        ncol=3,
        frameon=False,
        fontsize=5.5,
        handlelength=1.4,
        columnspacing=0.6,
        handletextpad=0.35,
    )
    fig.suptitle("Speedup and data-ORAM counts over input size", fontsize=9)
    fig.supxlabel("Input size", fontsize=9)
    fig.supylabel("Speedup over Obelix", fontsize=9, color="#0B3D91")
    fig.text(0.985, 0.5, "Data ORAM count", rotation=-90,
             va="center", ha="right", fontsize=9, color="#C43B3B")

    out_prefix.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_prefix.with_suffix(".pdf"))
    fig.savefig(out_prefix.with_suffix(".png"), dpi=220)
    plt.close(fig)


def main() -> None:
    if len(sys.argv) > 4:
        raise SystemExit(f"usage: {sys.argv[0]} [raw_csv] [out_prefix] [trend_out_prefix]")
    raw_csv = Path(sys.argv[1]) if len(sys.argv) >= 2 else DEFAULT_RAW_CSV
    out_prefix = (
        Path(sys.argv[2])
        if len(sys.argv) >= 3
        else SCRIPT_DIR / "out_scalability" / "ghostrider_speedup"
    )
    trend_out_prefix = (
        Path(sys.argv[3])
        if len(sys.argv) == 4
        else out_prefix.with_name(out_prefix.name + "_oram_trend")
    )
    rows = load_rows(raw_csv)
    draw_speedup(rows, out_prefix)
    draw_input_trend(rows, trend_out_prefix)
    print(f"Wrote {out_prefix.with_suffix('.pdf')}")
    print(f"Wrote {out_prefix.with_suffix('.png')}")
    print(f"Wrote {trend_out_prefix.with_suffix('.pdf')}")
    print(f"Wrote {trend_out_prefix.with_suffix('.png')}")


if __name__ == "__main__":
    main()
