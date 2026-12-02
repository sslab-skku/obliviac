#!/usr/bin/env python3
"""3×2 line plot for the period-opt trace: binsearch (left) vs 3way (right).

Mirrors the layout of `image.png`/`{binsearch,3way}.tex`:
    row 1: Stack (magenta solid) + Frame (gray dashed)              [linear]
    row 2: Data  (blue   solid)  + Code  (green dashed)             [linear]
    row 3: Perf. (red solid, duration_ns / 1e6 -> ms)               [log]

Style matches plot_vs-obelix.v2.py (acmart sigconf single-column).

Each row's y-axis is shared across the two columns; only the left column
shows tick labels. The shared x-axis is `idx` in [0, 46], labeled every 5.

Required CSV columns (matching the .tex sources):
    stack_fo_period, frame_fo_period,
    data_fo_pereod  (sic - typo preserved from upstream),
    code_fo_period,
    duration_ns
"""

import csv
import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib import patheffects as pe
from matplotlib.lines import Line2D
from matplotlib.ticker import LogLocator, MultipleLocator


# ---------------------------------------------------------------------------
# Config
# ---------------------------------------------------------------------------

HERE = Path(__file__).resolve().parent
TARGETS: list[tuple[str, Path]] = [
    ("binary search", HERE / "eval-opt_trace-binsearch.csv"),
    ("3way",          HERE / "eval-opt_trace-3way.csv"),
]
OUTPUT = HERE / "plot_period-opt"

X_RANGE      = (0, 46)        # idx domain to keep
X_TICK_EVERY = 5              # only label idx that are multiples of this
ROW1_YLIM    = (-500, 6500)      # Stack/Frame panel (room for ~4500 peaks)
ROW2_YLIM    = (-500, 6500)      # Data/Code panel
ROW3_YLIM    = (0.2, 50)      # Perf. (ms), log scale

# Colors picked to match image.png.
COLOR_STACK = "tab:pink"
COLOR_FRAME = "tab:brown"
COLOR_DATA  = "tab:blue"
COLOR_CODE  = "tab:green"
COLOR_PERF  = "tab:red"

# --- line styling ----------------------------------------------------
HALO_GAP   = 1.0
HALO_COLOR = "white"
LINE_LW    = 0.8
LINE_HALO  = LINE_LW + HALO_GAP   # total stroke width for the halo
DASH_PATTERN = (2, 1)             # used by Frame/Code lines

# Match acmart sigconf (Linux Libertine / Times).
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

FIGSIZE: tuple[float, float] = (3.33, 1.2)  # single-column (\columnwidth)


# ---------------------------------------------------------------------------
# I/O
# ---------------------------------------------------------------------------

def load_csv(path: Path) -> dict[str, list[float]]:
    """Read a CSV with a header row into a dict of column -> list[float]."""
    with open(path) as f:
        reader = csv.DictReader(f)
        cols: dict[str, list[float]] = {k: [] for k in (reader.fieldnames or [])}
        for row in reader:
            for k, v in row.items():
                try:
                    cols[k].append(float(v))
                except (TypeError, ValueError):
                    cols[k].append(float("nan"))
    return cols


def restrict(data: dict[str, list[float]],
             lo: int, hi: int) -> dict[str, list[float]]:
    """Slice every column to idx in [lo, hi]; generates a synthetic 'idx' column."""
    n = len(next(iter(data.values())))
    keep = [i for i in range(n) if lo <= i <= hi]
    out = {k: [v[i] for i in keep] for k, v in data.items()}
    out["idx"] = [float(i) for i in keep]
    return out


# ---------------------------------------------------------------------------
# Per-column drawing (one target -> 3 stacked panels)
# ---------------------------------------------------------------------------

def _line(ax, x, y, *, color, dashed=False, zorder=3) -> None:
    """Plain solid/dashed line with a white halo so crossings stay readable."""
    line_stroke = [pe.Stroke(linewidth=LINE_HALO, foreground=HALO_COLOR,
                             capstyle="round", joinstyle="round"),
                   pe.Normal()]
    extra: dict = {"path_effects": line_stroke}
    if dashed:
        extra["dashes"] = DASH_PATTERN
    ax.plot(x, y, color=color, linewidth=LINE_LW, zorder=zorder, **extra)


def draw_column(ax_top, ax_mid, ax_bot,
                data: dict[str, list[float]],
                title: str,
                show_ylabel: bool) -> None:
    x = data["idx"]

    # --- row 1: Stack + Frame -----------------------------------------
    _line(ax_top, x, data["frame_fo_period"], color=COLOR_FRAME,
        #   dashed=True,
           zorder=2)
    _line(ax_top, x, data["stack_fo_period"], color=COLOR_STACK, zorder=3)
    ax_top.set_ylim(*ROW1_YLIM)
    # ax_top.yaxis.set_major_locator(MultipleLocator(4000))

    # --- row 2: Data + Code -------------------------------------------
    _line(ax_mid, x, data["code_fo_period"], color=COLOR_CODE,
        #   dashed=True, 
          zorder=2)
    _line(ax_mid, x, data["data_fo_pereod"], color=COLOR_DATA, zorder=3)
    ax_mid.set_ylim(*ROW2_YLIM)
    # ax_mid.yaxis.set_major_locator(MultipleLocator(4000))

    # --- row 3: Perf. (ms) -- log scale -------------------------------
    perf_ms = [d / 1e6 for d in data["duration_ns"]]
    _line(ax_bot, x, perf_ms, color=COLOR_PERF, zorder=3)
    ax_bot.set_yscale("log")
    ax_bot.set_ylim(*ROW3_YLIM)
    ax_bot.yaxis.set_major_locator(LogLocator(base=10, numticks=10))
    ax_bot.yaxis.set_minor_locator(
        LogLocator(base=10, subs=tuple(np.arange(2, 10) / 10), numticks=10)
    )

    # --- shared x setup -----------------------------------------------
    for ax in (ax_top, ax_mid, ax_bot):
        ax.set_xlim(*X_RANGE)
        ax.xaxis.set_major_locator(MultipleLocator(X_TICK_EVERY))
        ax.tick_params(axis="x", which="both", color="gray")
        ax.tick_params(axis="y", which="major", direction="in", length=2,
                       color="gray")
        ax.tick_params(axis="y", which="minor", direction="in", length=1,
                       color="gray")
        ax.set_axisbelow(True)
        ax.grid(True, axis="y", which="major",
                color="lightgray", linewidth=0.3, zorder=0)

    # X-tick labels only on the bottom row (rotated to match image.png).
    ax_top.tick_params(axis="x", which="both", labelbottom=False,
                       bottom=False, top=False)
    ax_mid.tick_params(axis="x", which="both", labelbottom=False,
                       bottom=False, top=False)
    ax_bot.tick_params(axis="x", rotation=00)
    for tl in ax_bot.get_xticklabels():
        # tl.set_ha("right")
        tl.set_rotation_mode("anchor")

    # Hide y-tick labels on the right column.
    if not show_ylabel:
        for ax in (ax_top, ax_mid, ax_bot):
            ax.tick_params(axis="y", labelleft=False)

    # Column title sits inside the top-left of the first row.
    ax_top.text(0.015, 1.32, title,
                transform=ax_top.transAxes,
                ha="left", va="top", fontsize=7,
                # bbox=dict(
                #     facecolor="white", edgecolor="white",
                #           pad=0.3, linewidth=0.3, boxstyle="square")
                          )


# ---------------------------------------------------------------------------
# Figure assembly
# ---------------------------------------------------------------------------

def main() -> None:
    for _, p in TARGETS:
        if not p.exists():
            print(f"missing: {p}", file=sys.stderr)
            sys.exit(1)

    fig, axes = plt.subplots(
        3, 2, figsize=FIGSIZE, sharex="col", sharey="row",
        gridspec_kw={"hspace": 0.05, "wspace": 0.05,
                     "height_ratios": [1, 1, 1]},
    )


    for col, (name, path) in enumerate(TARGETS):
        data = restrict(load_csv(path), *X_RANGE)
        draw_column(axes[0, col], axes[1, col], axes[2, col],
                    data, title=name, show_ylabel=(col == 0))

    # --- right-side legends per row -----------------------------------
    handles_row1 = [
        Line2D([0], [0], color=COLOR_STACK, linewidth=LINE_LW, label="Stack"),
        Line2D([0], [0], color=COLOR_FRAME, linewidth=LINE_LW,
               dashes=DASH_PATTERN, label="Frame"),
    ]
    handles_row2 = [
        Line2D([0], [0], color=COLOR_DATA, linewidth=LINE_LW, label="Data"),
        Line2D([0], [0], color=COLOR_CODE, linewidth=LINE_LW,
               dashes=DASH_PATTERN, label="Code"),
    ]
    handles_row3 = [
        Line2D([0], [0], color=COLOR_PERF, linewidth=LINE_LW,
               label="Perf. (ms)"),
    ]
    leg_kw = dict(loc="center left", bbox_to_anchor=(1.02, 0.5),
                  frameon=False, fontsize=6, handletextpad=0.4,
                  borderpad=0.0, handlelength=1.6, labelspacing=0.3)
    axes[0, 1].legend(handles=handles_row1, **leg_kw)
    axes[1, 1].legend(handles=handles_row2, **leg_kw)
    axes[2, 1].legend(handles=handles_row3, **leg_kw)

    # fig.tight_layout(rect=(0.0, 0.0, 0.83, 1.0))

    png = OUTPUT.with_suffix(".png")
    pdf = OUTPUT.with_suffix(".pdf")

    fig.subplots_adjust(top=0.91, bottom=0.09, left=0.06, right=0.82) 
    fig.savefig(png, dpi=600,  pad_inches=0.001)
    fig.savefig(pdf, dpi=600,  pad_inches=0.001)
    print(f"saved {png} and {pdf}", file=sys.stderr)


if __name__ == "__main__":
    main()
