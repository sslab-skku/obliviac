#!/usr/bin/env python3
from __future__ import annotations

import csv
import math
import sys
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import patheffects as pe
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
from matplotlib.ticker import FuncFormatter, LogLocator, MaxNLocator, NullFormatter
from matplotlib.transforms import Bbox

HERE = Path(__file__).resolve().parent
PROJ_DIR = HERE.parents[1]
RAW_CSV = PROJ_DIR / "eval_reporduce" / "z_eval-2.combined.out" / "scalability_raw.csv"
OUTPUT = PROJ_DIR / "eval_reporduce" / "z_eval-2.combined.out" / "plot_vs-obelix_v3"

WORKLOAD_ORDER = ("binsearch", "findmax", "histogram", "rsort", "dijkstra", "matmul")
PAPER_COLUMN_WIDTH_IN = 3.375
FIGSIZE = (PAPER_COLUMN_WIDTH_IN, 2.60)
SUBPLOT_LEFT = 0.10
SUBPLOT_RIGHT = 0.90
SUBPLOT_CENTER_Y = 0.49
SUBPLOT_GRID_HEIGHT = 0.56
SUBPLOT_WSPACE = 0.34
SUBPLOT_HSPACE = 0.30
LEGEND_GAP = 0.085
XLABEL_GAP = 0.118
Y1_LIMITS = (1_000, 9_000_000)
Y1_TICKS = (1_000, 10_000, 100_000, 1_000_000)
Y2_TOP_MARGIN = 0.45
Y2_TOP_MARGIN_BY_WORKLOAD = {
    "rsort": 0.60,
}

COLOR_OURS_BAR = "navy"
COLOR_OBELIX_BAR = "lightgray"
COLOR_OURS_LINE = "navy"
COLOR_OBELIX_LINE = "gray"
OBELIX_HATCH = ""
OBELIX_HATCH_COLOR = "dimgray"
OBELIX_HATCH_LW = 0.4

BAR_WIDTH = 0.34
BAR_GAP = 0.12
X_MARGIN = 0.70
HALO_GAP = 1.0
HALO_COLOR = "white"
LINE_LW = 0.8
LINE_HALO = LINE_LW + HALO_GAP
DOT_SIZE = 2.8
HALO_SIZE = DOT_SIZE + HALO_GAP

plt.rcParams["font.size"] = 9
plt.rcParams["xtick.labelsize"] = 5
plt.rcParams["ytick.labelsize"] = 5
plt.rcParams["axes.titlesize"] = 8
plt.rcParams["axes.titlepad"] = 1
plt.rcParams["axes.linewidth"] = 0.3
plt.rcParams["xtick.major.width"] = 0.3
plt.rcParams["ytick.major.width"] = 0.3
plt.rcParams["xtick.minor.width"] = 0.3
plt.rcParams["ytick.minor.width"] = 0.3
plt.rcParams["xtick.major.pad"] = 0.2
plt.rcParams["ytick.major.pad"] = 1.0
plt.rcParams["xtick.major.size"] = 2.0
plt.rcParams["ytick.major.size"] = 2.0
plt.rcParams["xtick.minor.size"] = 1.5
plt.rcParams["ytick.minor.size"] = 1.5
plt.rcParams["xtick.direction"] = "out"
plt.rcParams["ytick.direction"] = "out"
plt.rcParams["font.family"] = "serif"
plt.rcParams["font.serif"] = [
    "Times New Roman",
    "Times",
    "Liberation Serif",
    "DejaVu Serif",
]
plt.rcParams["mathtext.fontset"] = "stix"
plt.rcParams["axes.labelsize"] = 9
plt.rcParams["axes.labelpad"] = 2.0
plt.rcParams["legend.fontsize"] = 6
plt.rcParams["hatch.color"] = OBELIX_HATCH_COLOR
plt.rcParams["hatch.linewidth"] = OBELIX_HATCH_LW


def fail(message: str) -> None:
    print(f"error: {message}", file=sys.stderr)
    sys.exit(2)


def parse_int(row: dict, key: str) -> int:
    value = row.get(key, "")
    if value == "":
        fail(f"{RAW_CSV} has empty {key}; rerun eval_ghostrider.py to measure it")
    return int(value)


def parse_float(row: dict, key: str) -> float:
    value = row.get(key, "")
    if value == "":
        fail(f"{RAW_CSV} has empty {key}; rerun eval_ghostrider.py to measure it")
    return float(value)


def load_rows() -> list[dict]:
    if not RAW_CSV.exists():
        fail(f"missing raw CSV: {RAW_CSV}")
    with RAW_CSV.open(newline="") as f:
        reader = csv.DictReader(f)
        required = [
            "workload",
            "size",
            "native_ns",
            "obelix_ns",
            "obliviac_ns",
            "obelix_oram_cnt",
            "obliviac_oram_cnt",
            "obelix_over_native_x",
            "obliviac_over_native_x",
        ]
        missing = [field for field in required if field not in (reader.fieldnames or [])]
        if missing:
            fail(f"{RAW_CSV} is missing column(s): {', '.join(missing)}")
        rows = []
        for row in reader:
            native_ns = parse_float(row, "native_ns")
            if native_ns <= 0:
                fail(f"{RAW_CSV} has non-positive native_ns for {row['workload']}/{row['size']}")
            row["size"] = parse_int(row, "size")
            row["native_ns"] = native_ns
            row["obelix_ns"] = parse_int(row, "obelix_ns")
            row["obliviac_ns"] = parse_int(row, "obliviac_ns")
            row["obelix_oram_cnt"] = parse_int(row, "obelix_oram_cnt")
            row["obliviac_oram_cnt"] = parse_int(row, "obliviac_oram_cnt")
            # row["obelix_over_native"] = row["obelix_ns"] / native_ns
            # row["obliviac_over_native"] = row["obliviac_ns"] / native_ns
            row["obelix_over_native"] = parse_float(row, "obelix_over_native_x")
            row["obliviac_over_native"] = parse_float(row, "obliviac_over_native_x")
            rows.append(row)
    if not rows:
        fail(f"no rows in {RAW_CSV}")
    return rows


def size_label(workload: str, size: int) -> str:
    if workload in ("dijkstra", "matmul"):
        return fr"${size}^2$"
    if size % 1000 == 0:
        return f"{size // 1000}K"
    return str(size)


def overhead_tick(value: float, _pos) -> str:
    if value in Y1_TICKS:
        return rf"$10^{{{int(math.log10(value))}}}$"
    return ""


def scaled_count_tick(scale: int):
    def _format(value: float, _pos) -> str:
        scaled = value / scale
        if abs(scaled) < 1e-9:
            return "0"
        if abs(scaled - round(scaled)) < 1e-6:
            return f"{int(round(scaled))}"
        return f"{scaled:.1f}".rstrip("0").rstrip(".")

    return _format


def vertical_tight_bbox(fig, pad_inches: float = 0.006) -> Bbox:
    fig.canvas.draw()
    tight = fig.get_tightbbox(fig.canvas.get_renderer())
    return Bbox.from_extents(
        0.0,
        max(0.0, tight.y0 - pad_inches),
        fig.get_figwidth(),
        min(fig.get_figheight(), tight.y1 + pad_inches),
    )


def subplot_vertical_bounds() -> tuple[float, float]:
    half_height = SUBPLOT_GRID_HEIGHT / 2
    return SUBPLOT_CENTER_Y - half_height, SUBPLOT_CENTER_Y + half_height


def draw_panel(ax_bar, rows: list[dict], workload: str) -> None:
    wr = sorted([row for row in rows if row["workload"] == workload], key=lambda row: row["size"])
    if not wr:
        ax_bar.set_visible(False)
        return

    x = np.arange(len(wr))
    labels = [size_label(workload, row["size"]) for row in wr]
    ours_norm = [row["obliviac_over_native"] for row in wr]
    obelix_norm = [row["obelix_over_native"] for row in wr]
    ours_oram = [row["obliviac_oram_cnt"] for row in wr]
    obelix_oram = [row["obelix_oram_cnt"] for row in wr]
    all_oram = ours_oram + obelix_oram
    y2_exp = int(math.floor(math.log10(max(all_oram))))
    y2_scale = 10 ** y2_exp

    half_pair = BAR_WIDTH + BAR_GAP / 2
    ax_bar.bar(
        x - half_pair / 2,
        ours_norm,
        width=BAR_WIDTH,
        color=COLOR_OURS_BAR,
        edgecolor="black",
        linewidth=0.3,
        zorder=2,
    )
    ax_bar.bar(
        x + half_pair / 2,
        obelix_norm,
        width=BAR_WIDTH,
        color=COLOR_OBELIX_BAR,
        edgecolor="black",
        linewidth=0.3,
        hatch=OBELIX_HATCH,
        zorder=2,
    )

    ax_bar.set_yscale("log")
    ax_bar.set_ylim(*Y1_LIMITS)
    ax_bar.set_yticks(Y1_TICKS)
    ax_bar.yaxis.set_minor_locator(LogLocator(base=10, subs=np.arange(2, 10) / 10, numticks=4))
    ax_bar.yaxis.set_major_formatter(FuncFormatter(overhead_tick))
    ax_bar.yaxis.set_minor_formatter(NullFormatter())
    ax_bar.tick_params(axis="y", which="major", direction="in", length=2, color="gray", labelsize=5)
    ax_bar.tick_params(axis="y", which="minor", direction="in", length=1, color="gray")
    ax_bar.tick_params(axis="x", which="both", color="gray", labelsize=5, pad=0.2)
    ax_bar.set_axisbelow(True)
    ax_bar.grid(False)

    ax_line = ax_bar.twinx()
    line_stroke = [
        pe.Stroke(
            linewidth=LINE_HALO,
            foreground=HALO_COLOR,
            capstyle="round",
            joinstyle="round",
        ),
        pe.Normal(),
    ]
    for values, color, zorder in (
        (obelix_oram, COLOR_OBELIX_LINE, 4),
        (ours_oram, COLOR_OURS_LINE, 5),
    ):
        ax_line.plot(
            x,
            values,
            linestyle="none",
            marker="o",
            markersize=HALO_SIZE,
            markerfacecolor=HALO_COLOR,
            markeredgecolor=HALO_COLOR,
            markeredgewidth=0,
            zorder=zorder,
        )
        ax_line.plot(
            x,
            values,
            linestyle="-",
            color=color,
            linewidth=LINE_LW,
            path_effects=line_stroke,
            zorder=zorder,
        )
        ax_line.plot(
            x,
            values,
            linestyle="none",
            marker="o",
            markersize=DOT_SIZE,
            markerfacecolor=color,
            markeredgecolor=color,
            markeredgewidth=0,
            zorder=zorder,
        )

    y2_min = min(all_oram)
    y2_max = max(all_oram)
    y2_span = max(y2_max - y2_min, 1)
    y2_top_margin = Y2_TOP_MARGIN_BY_WORKLOAD.get(workload, Y2_TOP_MARGIN)
    ax_line.set_ylim(y2_min - y2_span * 0.10, y2_max + y2_span * y2_top_margin)
    ax_line.yaxis.set_major_locator(MaxNLocator(nbins=4, steps=[1, 2, 5, 10]))
    ax_line.yaxis.set_major_formatter(FuncFormatter(scaled_count_tick(y2_scale)))
    ax_line.tick_params(axis="y", direction="in", length=2, color="gray", labelsize=5, pad=1)
    ax_line.text(
        1.02,
        1.0,
        rf"$\times 10^{{{y2_exp}}}$",
        transform=ax_line.transAxes,
        ha="left",
        va="center",
        fontsize=5,
        clip_on=False,
    )

    ax_bar.set_xlim(-X_MARGIN, len(wr) - 1 + X_MARGIN)
    ax_bar.set_xticks(x)
    ax_bar.set_xticklabels(labels, rotation=45, ha="right", va="top", rotation_mode="anchor")
    ax_line.text(
        0.050,
        0.960,
        workload,
        transform=ax_line.transAxes,
        ha="left",
        va="top",
        fontsize=10,
        zorder=10,
        bbox=dict(facecolor="white", edgecolor="none", boxstyle="square,pad=0.08", alpha=1.0),
    )


def draw_plot(rows: list[dict]) -> None:
    fig, axes = plt.subplots(2, 3, figsize=FIGSIZE)
    grid_bottom, grid_top = subplot_vertical_bounds()
    fig.subplots_adjust(
        left=SUBPLOT_LEFT,
        right=SUBPLOT_RIGHT,
        top=grid_top,
        bottom=grid_bottom,
        wspace=SUBPLOT_WSPACE,
        hspace=SUBPLOT_HSPACE,
    )

    for ax, workload in zip(axes.flat, WORKLOAD_ORDER):
        draw_panel(ax, rows, workload)

    y_mid = (axes[0, 0].get_position().y1 + axes[-1, 0].get_position().y0) / 2
    fig.text(
        0.008,
        y_mid,
        "Exec. Time Norm. to Native ($\\times$)",
        rotation=90,
        va="center",
        ha="left",
        fontsize=10,
    )
    fig.text(
        0.992,
        y_mid,
        "# ORAM Accesses",
        rotation=90,
        va="center",
        ha="right",
        fontsize=10,
    )
    x_label_y = axes[-1, 0].get_position().y0 - XLABEL_GAP
    fig.supxlabel("4-byte integer array/matrix length", fontsize=7, y=x_label_y)
    bar_handles = [
        Patch(
            facecolor=COLOR_OURS_BAR,
            edgecolor="black",
            linewidth=0.3,
            label=r"$\mathbf{OBLIVIAC}$",
        ),
        Patch(
            facecolor=COLOR_OBELIX_BAR,
            edgecolor="black",
            linewidth=0.3,
            hatch=OBELIX_HATCH,
            label="Obelix",
        ),
    ]
    line_handles = [
        Line2D(
            [0],
            [0],
            color=COLOR_OURS_LINE,
            marker="o",
            markersize=DOT_SIZE,
            linewidth=LINE_LW,
            label=r"#ORAM$_{\mathbf{OBLIVIAC}}$",
        ),
        Line2D(
            [0],
            [0],
            color=COLOR_OBELIX_LINE,
            marker="o",
            markersize=DOT_SIZE,
            linewidth=LINE_LW,
            label=r"#ORAM$_{\mathrm{Obelix}}$",
        ),
    ]
    legend_kwargs = dict(
        fontsize=7,
        frameon=False,
        handletextpad=0.25,
        columnspacing=0.35,
        handlelength=1.25,
        borderpad=0.0,
        borderaxespad=0.0,
        ncol=2,
    )
    grid_left = axes[0, 0].get_position().x0
    grid_right = axes[0, -1].get_position().x1
    legend_y = axes[0, 0].get_position().y1 + LEGEND_GAP
    fig.legend(handles=bar_handles, loc="upper left", bbox_to_anchor=(grid_left, legend_y), **legend_kwargs)
    fig.legend(handles=line_handles, loc="upper right", bbox_to_anchor=(grid_right, legend_y), **legend_kwargs)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    png = OUTPUT.with_suffix(".png")
    pdf = OUTPUT.with_suffix(".pdf")
    bbox = vertical_tight_bbox(fig)
    fig.savefig(png, dpi=600, bbox_inches=bbox)
    fig.savefig(pdf, dpi=600, bbox_inches=bbox)
    print(f"saved {png} and {pdf}", file=sys.stderr)


def main() -> None:
    draw_plot(load_rows())


if __name__ == "__main__":
    main()
