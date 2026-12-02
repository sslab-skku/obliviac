#!/usr/bin/env python3
"""Side-by-side comparison plot: OBLIVIAC vs Obelix on findmax / histogram / matmul.

Reads three CSVs from the script's own directory (no CLI args):
    data_findmax.csv
    data_histogram.csv
    data_matmul.csv

Each panel shows:
    - left y-axis (log):    bar chart of (ours/native) and (obelix/native)
    - right y-axis (linear): line plot of ours_oram_cnt and obelix_oram_cnt

Style matches plot_trace_3way_and_des.py (acmart sigconf single-column).
"""

import csv
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib import patheffects as pe
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
from matplotlib.ticker import FuncFormatter, LogLocator, MaxNLocator


# ---------------------------------------------------------------------------
# Config
# ---------------------------------------------------------------------------

HERE = Path(__file__).resolve().parent
#                  name,      csv path,                    y2 exp,  y1 bottom, y1 top, y2 top, y2 margin
# Use None for y1_top / y2_top to leave the upper limit on auto.
# y2_margin is an autoscale padding fraction (e.g. 0.05 = 5%).
TARGETS: list[tuple[str, Path, int, float, float | None, float | None, float]] = [
    ("findmax",   HERE / "data_findmax.csv",   5,  500, 4*10**5, 5*10**5, 0.1),
    ("histogram", HERE / "data_histogram.csv", 6,  500, 4*10**6, 2.5*10**6, 0.1),
    ("matmul",    HERE / "data_matmul.csv",    6,  500, 8*10**5, 9*10**6, 0.1),
]
OUTPUT = HERE / "plot_vs-obelix_v2"

# Colors picked to match image.png: blue OBLIVIAC, gray Obelix.
# COLOR_OURS_BAR    = "#1F3A93"  
COLOR_OURS_BAR    = "mediumblue"  
# COLOR_OURS_BAR    = "tab:blue"  
# COLOR_OURS_BAR    = "tab"   
# COLOR_OURS_BAR    = "bisque"   
COLOR_OURS_BAR    = "navy"   
COLOR_OBELIX_BAR  = "lightgray"   # light gray bar
# COLOR_OURS_LINE   = "tab:blue"   # blue line with circle markers
# COLOR_OURS_LINE   = "tab:red"   # blue line with circle markers
COLOR_OURS_LINE   = "navy"   # blue line with circle markers
COLOR_OBELIX_LINE = "gray"     # black line with triangle markers

BAR_WIDTH = 0.20  # in categorical-index units; pair sits within ±BAR_WIDTH/2
BAR_GAP   = 0.1  # blank space between the two bars in each pair
OBELIX_HATCH       = ""   # matplotlib hatch for the Obelix bar ("" to disable)
OBELIX_HATCH_COLOR = "dimgray"   # color of the hatch lines themselves
OBELIX_HATCH_LW    = 0.4     # width of each hatch line (pt)

# --- right-axis (#ORAM) line + marker styling -----------------------
# Centralized so a single edit retunes both the panel plots AND the
# matching legend handles in main().
HALO_GAP=1
HALO_COLOR = "white"  # color of the halo around each marker
LINE_LW    = 0.8   # core line width (pt)
LINE_HALO  = LINE_LW +HALO_GAP   # width of white stroke around the line
DOT_SIZE   = 3.0   # colored marker diameter (pt)
HALO_SIZE  = DOT_SIZE + HALO_GAP   # white halo marker diameter — must be > DOT_SIZE

FIGSIZE: tuple[float, float] = (3.33, 2.0)  # single-column (\columnwidth), tall

# Match acmart sigconf (Linux Libertine).
plt.rcParams["font.size"] = 9
plt.rcParams["xtick.labelsize"] = 5
plt.rcParams["ytick.labelsize"] = 6
plt.rcParams["axes.titlesize"] = 9
plt.rcParams["axes.titlepad"] = 1
plt.rcParams["axes.linewidth"]    = 0.3
plt.rcParams["xtick.major.width"] = 0.3
plt.rcParams["ytick.major.width"] = 0.3
plt.rcParams["xtick.minor.width"] = 0.3
plt.rcParams["ytick.minor.width"] = 0.3
plt.rcParams["xtick.major.pad"]   = 1.5
plt.rcParams["ytick.major.pad"]   = 1.5
plt.rcParams["xtick.major.size"]  = 2
plt.rcParams["ytick.major.size"]  = 2
plt.rcParams["xtick.minor.size"]  = 1.5
plt.rcParams["ytick.minor.size"]  = 1.5
plt.rcParams["xtick.direction"] = "out"
plt.rcParams["ytick.direction"] = "out"
plt.rcParams["font.family"] = "serif"
plt.rcParams["font.serif"] = [
    "Times New Roman", "Times", "Liberation Serif", "DejaVu Serif",
]
plt.rcParams["mathtext.fontset"] = "stix"
plt.rcParams["axes.labelsize"] = 7
plt.rcParams["axes.labelpad"] = 2.0
plt.rcParams["legend.fontsize"] = 6
# Hatch rendering — applies to every patch unless edgecolor is set to
# something other than 'none' (matplotlib 3.x falls back to edgecolor).
plt.rcParams["hatch.color"]     = OBELIX_HATCH_COLOR
plt.rcParams["hatch.linewidth"] = OBELIX_HATCH_LW



# ---------------------------------------------------------------------------
# I/O
# ---------------------------------------------------------------------------

def load_csv(path: Path) -> dict[str, list[float]]:
    """Read a CSV with a header row into a dict of column → list[float]."""
    with open(path) as f:
        reader = csv.DictReader(f)
        cols: dict[str, list[float]] = {k: [] for k in reader.fieldnames or []}
        for row in reader:
            for k, v in row.items():
                cols[k].append(float(v))
    return cols


# ---------------------------------------------------------------------------
# Per-panel drawing
# ---------------------------------------------------------------------------

def draw_panel(ax_bar, ax_line, data: dict[str, list[float]], label: str,
               y2_exp: int = 6, y1_bottom: float = 2000,
               y1_top: float | None = None,
               y2_top: float | None = None,
               y2_margin: float = 0.05) -> None:
    n = len(data["len"])
    x = np.arange(n)
    if label == "matmul":
        xticklabels = [fr"${int(v)}^2$" for v in data["len"]]
    else:
        def _kfmt(v: float) -> str:
            iv = int(v)
            if iv % 1000 == 0:
                return f"{iv // 1000}K"
            return f"{iv / 1000:g}K"
        xticklabels = [_kfmt(v) for v in data["len"]]

    # --- bars (left, log axis) ----------------------------------------
    half_pair = BAR_WIDTH + BAR_GAP / 2
    edgecolor = "black"
    ax_bar.bar(x - half_pair / 2, data["ours/na"],
               width=BAR_WIDTH, color=COLOR_OURS_BAR,
               edgecolor=edgecolor, linewidth=0.3, zorder=2)
    ax_bar.bar(x + half_pair / 2, data["obelix/na"],
               width=BAR_WIDTH, color=COLOR_OBELIX_BAR,
               edgecolor=edgecolor, linewidth=0.3, hatch=OBELIX_HATCH,
               zorder=2)
    ax_bar.set_yscale("log")
    # Lower the y1 floor so the smallest bars are visually taller.
    ax_bar.set_ylim(bottom=y1_bottom, top=y1_top)
    ax_bar.yaxis.set_major_locator(LogLocator(base=10, numticks=10))
    ax_bar.yaxis.set_minor_locator(
        LogLocator(base=10, subs=tuple(np.arange(2, 10) / 10), numticks=10)
    )
    ax_bar.tick_params(axis="y", which="major", direction="in", length=2,
                       color="gray")
    ax_bar.tick_params(axis="y", which="minor", direction="in", length=1,
                       color="gray")
    ax_bar.tick_params(axis="x", which="both", color="gray")
    # Y-major gridlines drawn behind the bars.
    ax_bar.set_axisbelow(True)
    ax_bar.grid(True, axis="y", which="major",
                color="lightgray", linewidth=0.3, zorder=0)

    # --- lines (right, linear axis) -----------------------------------
    # Three-layer trick so each marker has a white "border" without the
    # border ever overlapping the connecting line:
    #   z=3  white halo dots (slightly larger), no line
    #   z=4  line only (no markers) — covers the middle stripe of halo
    #   z=5  colored marker on top, no edge
    # Result: white halo is only visible as the two crescents flanking
    # the line — i.e., a white border that never overlaps the line.
    line_stroke = [pe.Stroke(linewidth=LINE_HALO, foreground=HALO_COLOR,
                             capstyle="round", joinstyle="round"),
                   pe.Normal()]

    # Obelix first so OBLIVIAC (blue) draws on top.
    for ycol, color, marker in [
        ("obelix_oram_cnt", COLOR_OBELIX_LINE, "o"),
        ("ours_oram_cnt",   COLOR_OURS_LINE,   "o"),
    ]:
        ax_line.plot(x, data[ycol],
                     linestyle="none", marker=marker,
                     markersize=HALO_SIZE,
                     markerfacecolor=HALO_COLOR,
                     markeredgecolor=HALO_COLOR,
                     markeredgewidth=0, zorder=4)
        ax_line.plot(x, data[ycol],
                     linestyle="-", color=color,
                     linewidth=LINE_LW, zorder=4,
                     path_effects=line_stroke)
        ax_line.plot(x, data[ycol],
                     linestyle="none", marker=marker,
                     markersize=DOT_SIZE,
                     markerfacecolor=color,
                     markeredgecolor=color,
                     markeredgewidth=0, zorder=4)
    y2_scale = 10 ** y2_exp
    # Sparser ticks; only integer multiples of 10^y2_exp.
    ax_line.yaxis.set_major_locator(
        MaxNLocator(nbins=4, integer=False, steps=[1, 2, 5, 10])
    )
    ax_line.yaxis.set_major_formatter(
        FuncFormatter(lambda y, _: f"{int(round(y / y2_scale))}")
    )
    ax_line.tick_params(axis="y",  direction="in", length=2,
                        color="gray")
    # Apply auto-scale margin (padding fraction above/below the line data),
    # then optionally clamp the top.
    ax_line.set_ymargin(y2_margin)
    ax_line.autoscale_view()
    if y2_top is not None:
        ax_line.set_ylim(top=y2_top)

    # --- shared x setup ------------------------------------------------
    ax_bar.set_xticks(x)
    ax_bar.set_xticklabels(xticklabels)
    # ax_bar.set_xlim(-1.0, n)

    # --- panel label inside top-left (no border) ----------------------
    ax_bar.text(0.025, 0.90-0.03, label,
                transform=ax_bar.transAxes,
                ha="left", va="top", fontsize=8, 
                # fontweight="medium",
                bbox=dict(facecolor="white", edgecolor="white", pad=0.3, linewidth=0.3, boxstyle="square"))

    # --- "·10^N" marker on right axis (top) ---------------------------
    ax_line.text(1.005, 1.00, fr"$\cdot 10^{{{y2_exp}}}$",
                 transform=ax_line.transAxes,
                 ha="left", va="center", fontsize=5)


# ---------------------------------------------------------------------------
# Figure assembly
# ---------------------------------------------------------------------------

def main() -> None:
    for _, p, *_ in TARGETS:
        if not p.exists():
            print(f"missing: {p}", file=sys.stderr)
            sys.exit(1)

    fig, axes = plt.subplots(
        len(TARGETS), 1, figsize=FIGSIZE,
        gridspec_kw={"hspace": 0.35},
    )
    fig.subplots_adjust(left=0.09, right=0.91, top=0.91, bottom=0.13)

    line_axes = []
    for ax_bar, (name, path, y2_exp, y1_bottom, y1_top, y2_top, y2_margin) in zip(axes, TARGETS):
        data = load_csv(path)
        ax_line = ax_bar.twinx()
        draw_panel(ax_bar, ax_line, data, name,
                   y2_exp=y2_exp, y1_bottom=y1_bottom,
                   y1_top=y1_top, y2_top=y2_top,
                   y2_margin=y2_margin)
        line_axes.append(ax_line)

    # --- x-axis label only on the last (bottom) panel ------------------
    axes[-1].set_xlabel("4-byte integer array length", fontsize=8)

    # --- shared y-axis labels (centered along figure edges) -----------
    fig.text(0.00,
             (axes[0].get_position().y1 + axes[-1].get_position().y0) / 2,
             "Exec. Time Norm. to Native ($\\times$)",
             rotation=90, va="center", ha="left", fontsize=9)
    fig.text(1.00,
             (axes[0].get_position().y1 + axes[-1].get_position().y0) / 2,
             "# ORAM Accesses",
             rotation=90, va="center", ha="right", fontsize=9)

    # --- top legend (split into two groups: bars left, dots right) ----
    bar_handles = [
        Patch(facecolor=COLOR_OURS_BAR, edgecolor="black", linewidth=0.3,
              label=r"$\mathbf{OBLIVIAC}$/native"),
        Patch(facecolor=COLOR_OBELIX_BAR, edgecolor="black", linewidth=0.3,
              hatch=OBELIX_HATCH, label="Obelix/native"),
    ]
    line_handles = [
        Line2D([0], [0], color=COLOR_OURS_LINE,
               marker="o", markersize=DOT_SIZE , linewidth=LINE_LW,
               label=r"#ORAM$_{\mathbf{OBLIVIAC}}$"),
        Line2D([0], [0], color=COLOR_OBELIX_LINE,
               marker="o", markersize=DOT_SIZE , linewidth=LINE_LW,
               label=r"#ORAM$_{\mathrm{Obelix}}$"),
    ]
    legend_kwargs = dict(
        fontsize=6,
        frameon=False,
        handletextpad=0.3, columnspacing=0.5,
        handlelength=1.5, borderpad=0.0,
        ncol=2,
    )
    fig.legend(handles=bar_handles, loc="upper left",
               bbox_to_anchor=(0.00 - 0.01, 1.01), **legend_kwargs)
    fig.legend(handles=line_handles, loc="upper right",
               bbox_to_anchor=(0.99, 1.01 ), **legend_kwargs)

    # rect = (left, bottom, right, top); only carve top/bottom margins.
    fig.tight_layout(rect=(0.0, 0.00, 1.0, 1.0))
    # fig.tight_layout()

    png = OUTPUT.with_suffix(".png")
    pdf = OUTPUT.with_suffix(".pdf")
    # fig.savefig(png, dpi=600, bbox_inches="tight", pad_inches=0.001)
    # fig.savefig(pdf, dpi=600, bbox_inches="tight", pad_inches=0.001)
    fig.savefig(png, dpi=600, pad_inches=0.001)
    fig.savefig(pdf, dpi=600, pad_inches=0.001)
    print(f"saved {png} and {pdf}", file=sys.stderr)


if __name__ == "__main__":
    main()
