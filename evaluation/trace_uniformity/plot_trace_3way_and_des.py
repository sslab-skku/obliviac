#!/usr/bin/env python3
"""Side-by-side trace plot: 3way (left) and des (right).
"""

import json
import math
import sys
from pathlib import Path
from typing import TypedDict

import matplotlib.pyplot as plt
from matplotlib import patheffects as pe
from matplotlib.axes import Axes
from matplotlib.colors import hsv_to_rgb
from matplotlib.lines import Line2D
from matplotlib.patches import ConnectionPatch, Rectangle
from matplotlib.text import Annotation
from matplotlib.ticker import FuncFormatter, MultipleLocator


# ---------------------------------------------------------------------------
# Config
# ---------------------------------------------------------------------------


HERE = Path(__file__).resolve().parent
TARGETS: list[tuple[str, Path]] = [
    ("des",  HERE / "des.jsonl"),
    ("3way", HERE / "3way.jsonl"),
]
OUTPUT = HERE / "trace_3way_and_des"

# Set to (lo, hi) to show only k in [lo, hi); None shows all.
# K_RANGE: tuple[int, int] | None = (100_000, 200_000)
# K_RANGE: tuple[int, int] | None = (115_000, 170_000)
K_RANGE: tuple[int, int] | None = (0_000, 500_000)


# ORAM_COLORS: dict[str, str] = {"M1": "red", "M2": "green", "M3": "blue", "M4": "brown"}
# ORAM_COLORS: dict[str, str] = {"M1": "brown", "M2": "peru", "M3": "orange", "M4": "orangered"}
# ORAM_COLORS: dict[str, str] = {"M1": "tan", "M2": "peru", "M3": "darkblue", "M4": "tab:red"}
# ORAM_COLORS: dict[str, str] = {"M1": "tan", "M2": "peru", "M3": "orange", "M4": "tab:red"}
ORAM_COLORS: dict[str, str] = {"M1": "tan", "M2": "peru", "M3": "tab:blue", "M4": "tab:red"}
# ORAM_COLORS: dict[str, str] = {"M1": "green", "M2": "magenta", "M3": "red", "M4": "blue"}
# Display names shown in the legends (in place of "M1".."M4").
NATIVE_PC_LEGEND_LABELS: dict[str, str] = {
    "IXU": "IXU exec.",
    # "M1": r"$\mathit{Stack}$ acc.",
    # "M2": r"$\mathit{Frame}$ acc.",
    # "M3": r"$\mathit{Code}$ acc.",
    # "M4": r"$\mathit{Data}$ acc.",

    "M1": r"Stack acc.",
    "M2": r"Frame acc.",
    "M3": r"Code acc.",
    "M4": r"Data acc.",
}
MEMORY_LEGEND_LABELS: dict[str, str] = {
    # "M1": r"$\mathit{Stack}\ \mathrm{addr.}$",
    # "M2": r"$\mathit{Frame}$ addr.",
    # "M3": r"$\mathit{Code}$ addr.",
    # "M4": r"$\mathit{Data}$ addr.",

    "M1": r"Stack addr.",
    "M2": r"Frame addr.",
    "M3": r"Code addr.",
    "M4": r"Data addr.",
}
# Order in which the M-entries appear in the legend (top → bottom).
# ORAM_ORDER: list[str] = ["M1", "M2", "M3", "M4"]
ORAM_ORDER: list[str] = ["M4", "M3", "M2", "M1"]
IXU_COLOR: str = "silver"
IXU_COLOR: str = "gray"
# NON_ORAM_COLOR: str = "black"
IXU_SIZE: float = 0.2
MEMORY_SIZE: float = 0.2

# HSV (hue, saturation, value) — low S + high V gives very pale backgrounds.
# BG_OBSERVABLE = hsv_to_rgb((0.01, 0.02, 1.0))
BG_OBSERVABLE = hsv_to_rgb((0.01, 0.00, 1.0))
# BG_OBSERVABLE = "mistyrose"
BG_VM  = hsv_to_rgb((0.33, 0.04, 1.0))  # mem + rbx panels

NORMALSIZE=10
FOOTNOTESIZE=8
SCRIPTSIZE=7

plt.rcParams["font.size"] = NORMALSIZE
plt.rcParams["xtick.labelsize"] = 5   # \footnotesize
plt.rcParams["ytick.labelsize"] = 5   # \footnotesize
plt.rcParams["axes.titlesize"] = NORMALSIZE + 2    # column titles ("3way"/"des")
plt.rcParams["axes.titlepad"] = 5     # tighten gap above panel
# Thinner spines/ticks and tighter tick-label gap.
plt.rcParams["axes.linewidth"]    = 0.5
plt.rcParams["xtick.major.width"] = 0.5
plt.rcParams["ytick.major.width"] = 0.5
plt.rcParams["xtick.major.pad"]   = 1.5
plt.rcParams["ytick.major.pad"]   = 1.5

plt.rcParams["xtick.major.size"]  = 2
plt.rcParams["ytick.major.size"]  = 2
plt.rcParams["xtick.minor.size"]  = 1.5
plt.rcParams["ytick.minor.size"]  = 1.5
# Ticks point OUT of the plot.
plt.rcParams["xtick.direction"] = "out"
plt.rcParams["ytick.direction"] = "out"
# Match acmart sigconf's Linux Libertine; fall back if not installed.
plt.rcParams["font.family"] = "serif"
plt.rcParams["font.serif"] = [
    "Times New Roman", "Times", "Liberation Serif", "DejaVu Serif",
]
# Serif mathtext glyphs (incl. \mathtt) — size-matches the body font better
# than the default DejaVu Sans-based set.
plt.rcParams["mathtext.fontset"] = "stix"
# Gap (in points) between axis labels and the plot box — bumps y/x-label away
# from the tick labels. Tweak for more/less whitespace.
plt.rcParams["axes.labelsize"] = NORMALSIZE   # \footnotesize
plt.rcParams["axes.labelpad"] = -8.0
# In PDF/SVG output, rasterize any artist whose zorder is below this
# threshold. Our scatters live at zorder ≤ 2 and the axvspan highlight
# at 0, so 2.5 captures the dense data while keeping text/legends/arrows
# as vector. Applied per-axes via set_rasterization_zorder() below
# (matplotlib 3.6 has no rcParam for this).
RASTERIZATION_ZORDER = 2.5

HEIGHT_RATIOS = [5, 4, 4]  # relative heights of the pc/mem/rbx panels
# Common x position (axes-fraction) for the three left ylabels — pinning
# them here keeps "Native PC", "Memory", "vm.PC" perfectly aligned in a
# vertical column regardless of tick-label width differences.
YLABEL_X = -0.02
FIGSIZE: tuple[float, float] = (3.375, 3.0)  # single-column; use (7, H) for figure*

# Compact, low-distraction legend style — shared by all three panels.
LEGEND_KW: dict = dict(
    loc="upper right", fontsize=SCRIPTSIZE, frameon=True,
    fancybox=False, facecolor="white", edgecolor="black", framealpha=1.0,
    handletextpad=0.2, borderpad=0.3, labelspacing=0.15,
    handlelength=0.8, 
    borderaxespad=0.2,
)
LEGEND_FRAME_LW = 0.5  # thin black border around legend box
LEGEND_MARKER_SIZE = 4  # scatter marker size inside the legend handle


def k_fmt(y: float, _pos: int | None = None) -> str:
    """Format a number with a 'K' suffix (thousands). e.g. 12345 -> '12K'."""
    if abs(y) >= 1000:
        return f"{y / 1000:.0f}K"
    return f"{int(y)}"


def k_fmt_plain(y: float, _pos: int | None = None) -> str:
    """Format a number as (value / 1000), no 'K' suffix. e.g. 50000 -> '50'."""
    return f"{y / 1000:.0f}"


def angle_from_ax(ax: Axes,
                  p1: tuple[float, float],
                  p2: tuple[float, float]) -> float:
    """Visual angle (deg) of p1→p2 on `ax`, clamped to (-90, 90] so text
    always reads left-to-right.

    Uses `transData` so axes with unequal x/y scales give the correct
    on-screen orientation (not the data-space slope).
    """
    (x1, y1), (x2, y2) = ax.transData.transform([p1, p2])
    rot = math.degrees(math.atan2(y2 - y1, x2 - x1))
    if rot > 90:
        rot -= 180
    elif rot <= -90:
        rot += 180
    return rot


# ---------------------------------------------------------------------------
# Record schema + I/O
# ---------------------------------------------------------------------------

class Record(TypedDict, total=False):
    k: int
    pc: int
    inst: str
    rbx: int | None
    oram_addr: int | None
    oram_type: str | None


def load(path: Path) -> list[Record]:
    with open(path) as f:
        return [json.loads(line) for line in f]


def lowest_oram_addr(records: list[Record]) -> int:
    best: int | None = None
    for r in records:
        a = r.get("oram_addr")
        if a is not None and r.get("oram_type") in ORAM_COLORS:
            if best is None or a < best:
                best = a
    return best or 0


# ---------------------------------------------------------------------------
# Per-column drawing (one target → 3 stacked panels)
# ---------------------------------------------------------------------------

def draw_column(ax_pc: Axes, ax_mem: Axes, ax_rbx: Axes,
                records: list[Record], title: str,
                show_ylabel: bool = True,
                show_legend: bool = False) -> None:
    # --- bases ---------------------------------------------------------
    pc_base = min((r["pc"] for r in records), default=0)
    mem_base = lowest_oram_addr(records)

    # --- bucket records into flat per-panel lists ----------------------
    bg_pc_x: list[int] = []
    bg_pc_y: list[int] = []
    fg_pc_x: list[int] = []
    fg_pc_y: list[int] = []
    fg_pc_c: list[str] = []
    mem_x:   list[int] = []
    mem_y:   list[int] = []
    mem_c:   list[str] = []
    mem_labels: set[str] = set()
    rbx_x:   list[int] = []
    rbx_y:   list[int] = []

    for r in records:
        k = r["k"]
        pc_y = r["pc"] - pc_base
        oid = r.get("oram_type")
        if oid in ORAM_COLORS:
            fg_pc_x.append(k); fg_pc_y.append(pc_y); fg_pc_c.append(ORAM_COLORS[oid])
            a = r.get("oram_addr")
            if a is not None:
                mem_x.append(k); mem_y.append(a - mem_base); mem_c.append(ORAM_COLORS[oid])
                mem_labels.add(oid)
        else:
            bg_pc_x.append(k); bg_pc_y.append(pc_y)
        rbx = r.get("rbx")
        if rbx is not None:
            rbx_x.append(k); rbx_y.append(rbx)

    # --- stash data y-range per panel for later tick placement ---------
    def _range(vs: list[int]) -> tuple[int, int]:
        return (min(vs), max(vs)) if vs else (0, 0)
    ax_pc._data_ylim  = _range(bg_pc_y + fg_pc_y)  # type: ignore[attr-defined]
    ax_mem._data_ylim = _range(mem_y)              # type: ignore[attr-defined]
    ax_rbx._data_ylim = _range(rbx_y)              # type: ignore[attr-defined]

    # --- shared axis setup ---------------------------------------------
    k_lo = min((r["k"] for r in records), default=0)
    k_hi = max((r["k"] for r in records), default=0)
    x_margin = (k_hi - k_lo) * 0.02  # 2% padding on each side
    for ax in (ax_pc, ax_mem, ax_rbx):
        ax.set_xlim(left=k_lo - x_margin, right=k_hi + x_margin)
        # Denser x grid: keep major-tick labels sparse, add minor gridlines
        # between them for finer visual reference.
        ax.xaxis.set_minor_locator(MultipleLocator(10_000))
        ax.xaxis.set_major_locator(MultipleLocator(50_000))
        ax.xaxis.set_major_formatter(FuncFormatter(k_fmt_plain))
        # ax.grid(True, which="major", alpha=0.3)
        # ax.grid(True, which="minor", alpha=0.15)
        ax.grid(True, which="major", alpha=0.0)
        ax.grid(True, which="minor", alpha=0.0)
        if show_ylabel:
            # 3way column: ylabel + tick marks + labels all on the left.
            ax.tick_params(axis="y", left=True, right=False,
                           labelleft=True, labelright=False)
        else:
            # des column: no y-tick marks or labels.
            ax.tick_params(axis="y", left=False, right=False,
                           labelleft=False, labelright=False)

    # --- PC panel ------------------------------------------------------
    ax_pc.set_facecolor(BG_OBSERVABLE)
    ax_pc.scatter(bg_pc_x, bg_pc_y, s=IXU_SIZE, c=IXU_COLOR, marker=".",
                  edgecolors="none", zorder=2)
    ax_pc.scatter(fg_pc_x, fg_pc_y, s=2, c=fg_pc_c, marker="o", alpha=1.0,
                  edgecolors="none", zorder=2)
    if show_ylabel:
        ax_pc.set_ylabel("Native PC", fontdict={"color": "black", "fontweight": "bold"})
        ax_pc.yaxis.set_label_coords(YLABEL_X, 0.5)
    # ax_pc.yaxis.set_major_formatter(FuncFormatter(lambda y, _: f"0x{int(y):x}"))
    ax_pc.yaxis.set_major_formatter(FuncFormatter(k_fmt))
    # x-axis: tick marks + labels on BOTTOM of rbx; hidden on pc and mem.
    ax_pc.tick_params(axis="x", which="both", labeltop=False, labelbottom=False,
                      top=False, bottom=False)
    ax_mem.tick_params(axis="x", which="both", labeltop=False, labelbottom=False,
                       top=False, bottom=False)
    ax_rbx.tick_params(axis="x", labeltop=False, labelbottom=True,
                       top=False, bottom=True)
    # vm.PC panel: hide minor x-ticks (they add visual noise).
    ax_rbx.tick_params(axis="x", which="minor", bottom=False, top=False)
    # Column title ("3way"/"des") sits ABOVE the Native PC panel.
    # ax_pc.set_title(title, fontsize=12, loc="center", fontweight="bold")
    ax_pc.set_title(title, fontsize=12, loc="center", fontweight="bold")
    if show_legend:
        entries = [(NATIVE_PC_LEGEND_LABELS["IXU"], IXU_COLOR)] + [
            (NATIVE_PC_LEGEND_LABELS[mid], ORAM_COLORS[mid])
            for mid in ORAM_ORDER if mid in mem_labels
        ]
        leg = ax_pc.legend(
            [plt.scatter([], [], c=c, marker="o", s=LEGEND_MARKER_SIZE)
             for _, c in entries],
            [lab for lab, _ in entries],
            **LEGEND_KW)
        leg.get_frame().set_linewidth(LEGEND_FRAME_LW)

    # --- mem panel -----------------------------------------------------
    ax_mem.set_facecolor(BG_OBSERVABLE)
    ax_mem.scatter(mem_x, mem_y, s=MEMORY_SIZE, marker="o", c=mem_c, edgecolors="none")
    if show_ylabel:
        ax_mem.set_ylabel("Memory", fontdict={"color": "black", "fontweight": "bold"})
        ax_mem.yaxis.set_label_coords(YLABEL_X, 0.5)
    ax_mem.yaxis.set_major_formatter(FuncFormatter(k_fmt))
    if show_legend:
        entries = [(MEMORY_LEGEND_LABELS[mid], ORAM_COLORS[mid])
                   for mid in ORAM_ORDER if mid in mem_labels]
        leg = ax_mem.legend(
            [plt.scatter([], [], c=c, marker="o", s=LEGEND_MARKER_SIZE)
             for _, c in entries],
            [lab for lab, _ in entries],
            **LEGEND_KW)
        leg.get_frame().set_linewidth(LEGEND_FRAME_LW)

    # --- rbx panel -----------------------------------------------------
    ax_rbx.set_facecolor(BG_VM)
    ax_rbx.scatter(rbx_x, rbx_y, s=1, c="magenta", zorder=2, marker=".", edgecolors="none")
    if show_ylabel:
        ax_rbx.set_ylabel("vm.PC", fontdict={"fontweight": "bold"})
        ax_rbx.yaxis.set_label_coords(YLABEL_X, 0.5)
    ax_rbx.yaxis.set_major_formatter(FuncFormatter(k_fmt))
    if show_legend:
        leg = ax_rbx.legend(
            [plt.scatter([], [], c="magenta", marker="o", s=LEGEND_MARKER_SIZE)],
            [f"vm.PC (= RBX)"],
            **LEGEND_KW)
        leg.get_frame().set_linewidth(LEGEND_FRAME_LW)


# ---------------------------------------------------------------------------
# Figure assembly
# ---------------------------------------------------------------------------

def main() -> None:
    # --- sanity-check inputs ------------------------------------------
    for _, p in TARGETS:
        if not p.exists():
            print(f"missing: {p}", file=sys.stderr)
            sys.exit(1)

    # --- grid: 3 rows (pc/mem/rbx) x 2 cols (3way/des) ----------------
    fig, axes = plt.subplots(
        3, 2, figsize=FIGSIZE, sharex="col",
        gridspec_kw={"hspace": 0.00, "wspace": 0.05,
                     "height_ratios": HEIGHT_RATIOS},
    )
    fig.subplots_adjust(top=0.930, bottom=0.11, left=0.05, right=0.96) 
    for ax in axes.flat:
        ax.set_rasterization_zorder(RASTERIZATION_ZORDER)

    for col, (name, path) in enumerate(TARGETS):
        records = load(path)
        if K_RANGE is not None:
            lo, hi = K_RANGE
            records = [r for r in records if lo <= r["k"] < hi]
        # Row order is [pc, mem, rbx]; draw_column takes (ax_pc, ax_mem, ax_rbx).
        draw_column(axes[0, col], axes[1, col], axes[2, col],
                    records, name,
                    show_ylabel=(col == 0),
                    show_legend=(col == len(TARGETS) - 1))

    # --- align rbx y-range across columns, with padding ---------------
    rbx_bot = min(axes[2, c]._data_ylim[0] for c in range(len(TARGETS)))
    rbx_top = 1000  # force top vm.PC tick to 800
    pad = 0.05 * (rbx_top - rbx_bot)
    for c in range(len(TARGETS)):
        axes[2, c].set_ylim(rbx_bot - pad, rbx_top + pad)
        axes[2, c].set_yticks([rbx_bot, rbx_top])

    # --- pc/mem: ticks at actual data min/max, ylim padded via margins --
    MEM_Y_MARGIN = 0.1  # extra breathing room above/below mem.addr points
    for r in (0, 1):
        for c in range(len(TARGETS)):
            if r == 1:
                axes[r, c].margins(y=MEM_Y_MARGIN)
            axes[r, c].autoscale_view()
            lo, hi = axes[r, c]._data_ylim
            axes[r, c].set_yticks([lo, hi])
            if r == 1:
                axes[r, c].grid(True, axis="x", which="major",
                                alpha=0.3, color="gray", linewidth=0.3)
            # Dark-red spines to highlight the "observable" pc/mem panels.
            for spine in axes[r, c].spines.values():
                spine.set_color("black")

    # --- small gap between mem (above) and rbx (below) for separator --
    gap = 0.01
    for c in range(len(TARGETS)):
        pos = axes[2, c].get_position()
        axes[2, c].set_position(
            [pos.x0, pos.y0, pos.width, pos.height - gap]
        )

    pos_mem_l = axes[1, 0].get_position()
    pos_mem_r = axes[1, len(TARGETS) - 1].get_position()
    pos_rbx_l = axes[2, 0].get_position()

    # --- 1pt separator line above vm.PC --------------------------------
    # sep_y = pos_rbx_l.y1 + 0.012  # breathing room above rbx
    # line_extend = 0.03             # extend line beyond plot edges
    # fig.add_artist(Line2D(
    #     [pos_mem_l.x0 - line_extend, pos_mem_r.x1 + line_extend],
    #     [sep_y, sep_y],
    #     color="black", lw=1, transform=fig.transFigure,
    # ))

    # --- "Cumulative ... Count" caption BELOW vm.PC (under x-tick labels)
    caption_y = pos_rbx_l.y0 - 0.055
    fig.text((pos_mem_l.x0 + pos_mem_r.x1) / 2, caption_y,
             r"Cumulative Executed x86-64 Instruction Count ($\times 10^{3}$)",
             ha="center", va="top", fontsize=SCRIPTSIZE)


    # --- right-side brackets: rbx = "Unobservable", pc+mem = "observable"
    # Drawn in figure coords as a vertical stem with top/bottom caps
    # (like |----label----| rotated 90°), plus a vertical label.
    def draw_bracket(y_top: float, y_bot: float, x: float,
                     label: str, color: str = "black",
                     weight: str = "normal",
                     fontsize = 7,
                     x_offset: float = 0.01
                     ) -> None:
        cap = 0.005  # fig-fraction cap half-length
        for xs, ys in [
            ([x, x], [y_bot, y_top]),
            ([x - cap, x + cap], [y_top, y_top]),
            ([x - cap, x + cap], [y_bot, y_bot]),
        ]:
            fig.add_artist(Line2D(xs, ys, color=color, lw=1,
                                  transform=fig.transFigure))
        fig.text(x - x_offset, (y_top + y_bot) / 2, label, color=color,
                 rotation=90, va="center", ha="left", fontweight=weight,
                 fontsize=fontsize, bbox=dict(facecolor="white", edgecolor="none", pad=3)
                 )

    # Bracket spans pc + mem of the RIGHT (des) column.
    pos_pc_r  = axes[0, len(TARGETS) - 1].get_position()
    pos_mem_r = axes[1, len(TARGETS) - 1].get_position()
    bracket_x_offset = 0.030
    x_bracket_r = pos_pc_r.x1 + bracket_x_offset
    cap = 0.020
    bracket_lw= 0.5

    for xs, ys in [
        ([x_bracket_r, x_bracket_r], [pos_mem_r.y0, pos_pc_r.y1]),
        ([x_bracket_r - cap, x_bracket_r ], [pos_pc_r.y1, pos_pc_r.y1]),
        ([x_bracket_r - cap, x_bracket_r ], [pos_mem_r.y0, pos_mem_r.y0]),
    ]:
        fig.add_artist(Line2D(xs, ys, color="red", lw=bracket_lw,
                              transform=fig.transFigure))
    fig.text(x_bracket_r + 0.00, (pos_pc_r.y1 + pos_mem_r.y0) / 2,
             " Observable ", 
            #  color="firebrick",
             color="red",
            #  fontweight="bold",
             rotation=90, va="center", ha="center", fontsize=NORMALSIZE,
             bbox=dict(facecolor="white", edgecolor="none", pad=0))

    # --- green "VM" bracket on the right of the rbx (vm.PC) panel ---
    pos_rbx_r = axes[2, len(TARGETS) - 1].get_position()
    x_bracket_u = pos_rbx_r.x1 + bracket_x_offset
    for xs, ys in [
        ([x_bracket_u, x_bracket_u], [pos_rbx_r.y0, pos_rbx_r.y1]),
        ([x_bracket_u - cap, x_bracket_u], [pos_rbx_r.y1, pos_rbx_r.y1]),
        ([x_bracket_u - cap, x_bracket_u], [pos_rbx_r.y0, pos_rbx_r.y0]),
    ]:
        fig.add_artist(Line2D(xs, ys, color="green", lw=bracket_lw,
                              transform=fig.transFigure))
    fig.text(x_bracket_u + 0.00, (pos_rbx_r.y1 + pos_rbx_r.y0) / 2,
            #  " Unobservable ", color="green",
             " VM ", 
             color="green",
            #  fontweight="bold",
             rotation=90, va="center", ha="center", fontsize=NORMALSIZE,
             bbox=dict(facecolor="white", edgecolor="none", pad=0))



    # --- annotation arrow on 3way (left column) -----------------------
    # Adjust xy (arrow tip, in data coords of the target axes) and xytext
    # (label position) to point at the feature of interest.
    ax_3way_rbx = axes[2, 1]
    # White halo behind PC/mem-panel arrows so the colored line stays
    # visible over dense scatter points. Rounded caps/joins give the
    # arrow + its head a single unified border instead of per-segment
    # outlines. Not used on vm.PC (rbx) annotations.
    arrow_stroke = [pe.Stroke(linewidth=3, foreground="white",
                              capstyle="round", joinstyle="round"),
                    pe.Normal()]

    def add_arrow_stroke(ann) -> None:
        if getattr(ann, "arrow_patch", None) is not None:
            ann.arrow_patch.set_path_effects(arrow_stroke)


    # --- annotation arrow on des (left column) — mirror of the 3way one.
    ax_des_rbx = axes[2, 0]
    ax_des_mem = axes[1, 0]
    ax_des_pc = axes[0, 0]

    code_miss_x = 130_000
    code_miss_y = 130

    code_fill_start_x = 155_000
    code_fill_end_x = 163_000

    vline = ConnectionPatch(
        # vm.PC
        xyB=(code_fill_end_x, code_miss_y),  coordsB=ax_des_rbx.transData,
        # Memory
        xyA=(code_fill_end_x, 9_000-400), coordsA=ax_des_mem.transData,
        # arrowstyle="<-", 
        linestyle=":",
        lw=0.3, color="tab:blue",
        mutation_scale=6, 
        shrinkA=0, shrinkB=0,
        zorder=1,
    )
    # fig.add_artist(vline)

    vline_start = ConnectionPatch(
        # vm.PC
        xyB=(code_fill_start_x, code_miss_y),  coordsB=ax_des_rbx.transData,
        # Memory
        xyA=(code_fill_start_x, 9_000-4000), coordsA=ax_des_mem.transData,
        # arrowstyle="<-", 
        linestyle=":",
        lw=0.3, color="tab:blue",
        mutation_scale=6, 
        shrinkA=0, shrinkB=0,
        zorder=1,
    )
    # fig.add_artist(vline_start)

    # for ax in (ax_des_pc, ax_des_mem, ax_des_rbx):
    for ax in (ax_des_rbx,):
        ax.axvspan(code_fill_start_x, code_fill_end_x,
                   facecolor="tab:blue", alpha=0.3,
                   edgecolor="none", zorder=0)


    rbx_arrowprops = dict(arrowstyle="-|>", lw=0.7, color="black",
                        mutation_scale=5,
                        shrinkA=0, shrinkB=0.50,
    )
    rbx_bbox = dict(facecolor="white", edgecolor="black", linewidth=0.3, pad=1)
    rbx_bbox = None
    des_rbx_fontsize=6
    ax_des_rbx.annotate(
        r"$i$-cache" "\nfill",
        xy=( (code_fill_end_x+ code_fill_start_x)/2 , code_miss_y + 300),
        xytext=(code_fill_end_x - 70_000, code_miss_y + 700),
        fontsize=des_rbx_fontsize, ha="center", va="center",
        arrowprops=rbx_arrowprops,
        bbox=rbx_bbox,
    )

    range_y=120
    ax_des_rbx.annotate(
        r"$i$-cache" "\nmiss",
        # r"$i$-cache miss",
        xy=(code_miss_x, code_miss_y),
        xytext=(code_miss_x-80_000, code_miss_y + 300),
        fontsize=des_rbx_fontsize, ha="center", va="center",
        arrowprops=rbx_arrowprops,
        bbox=rbx_bbox,
    )

    ax_des_rbx.annotate(
        # r"$i$-cache" "\nhit",
        r"    ", # "\nhit",
        # r"$i$-cache hit",
        xy=(code_miss_x, code_miss_y),
        xytext=(code_fill_end_x+60_000, code_miss_y + 300),
        fontsize=des_rbx_fontsize, ha="center", va="center",
        arrowprops=rbx_arrowprops,
        bbox=rbx_bbox,
    )
    ax_des_rbx.annotate(
        # r"$i$-cache" "\nhit",
        r"Call", # "\nhit",
        # r"$i$-cache hit",
        xy=(code_fill_end_x, code_miss_y),
        xytext=(code_fill_end_x+60_000, code_miss_y + 300),
        fontsize=des_rbx_fontsize, ha="center", va="center",
        arrowprops=rbx_arrowprops,
        bbox=rbx_bbox,
    )

    pad=13_000
    y_loc=0.90
    ax_des_rbx.annotate(
        "",
        xy=(code_fill_end_x-pad, y_loc), xytext=(code_fill_start_x+pad, y_loc),
        xycoords=ax_des_rbx.get_xaxis_transform(),
        textcoords=ax_des_rbx.get_xaxis_transform(),
        arrowprops=dict(arrowstyle="|-|", lw=0.7, 
        # color="tab:blue",
                        mutation_scale=0.8, shrinkA=0, shrinkB=0),
        annotation_clip=False,
    )
    ax_des_rbx.text(
        # code_fill_end_x - 70_000, 1.04,
        code_fill_end_x+17000, y_loc,
        "Code ORAM access",
        transform=ax_des_rbx.get_xaxis_transform(),
        fontsize=6, ha="left", va="center",
        # color="tab:blue",
        color="black",
        clip_on=False,
    )

    # --- range bracket on 3way PC panel (drawn manually) --------------
    # Three straight lines in data coords: one horizontal bar, two vertical
    # caps. Adjust x_lo/x_hi to span the range and cap to size the end ticks.
    ax_3way_pc = axes[0, 1]

    # --- Linear ORAM Access annotation -------------------------------
    ax_3way_pc  = axes[0, 1]
    ax_3way_mem = axes[1, 1]
    anno_xy = (153_000, 18_000)
    pc_xy=(153_000, 38_000)  # target of the arrow on the pc panel
    mem_xy=(153_000, 33_000)  # target of the arrow on the pc panel


    # --- save ----------------------------------------------------------
    # fig.suptitle("single_step_vom memory trace")

    # fig.tight_layout(rect=(0.01, 0.01, 0.99, 0.99))
    # fig.tight_layout()
    png = OUTPUT.with_suffix(".png")
    pdf = OUTPUT.with_suffix(".pdf")
    # fig.savefig(png, dpi=600, bbox_inches="tight", pad_inches=0.0001)
    # fig.savefig(pdf, dpi=600, bbox_inches="tight", pad_inches=0.0001)

    fig.canvas.draw()
    tight = fig.get_tightbbox(fig.canvas.get_renderer())

    from matplotlib.transforms import Bbox
    vertical_tight = Bbox.from_extents(
        0,
        tight.y0 + 0.01,
        fig.get_figwidth(),
        tight.y1 + 0.01,
    )

    fig.savefig(png, dpi=600, bbox_inches=vertical_tight, pad_inches=0.0)
    fig.savefig(pdf, dpi=600, bbox_inches=vertical_tight, pad_inches=0.0)
    print(f"saved {png} and {pdf}", file=sys.stderr)


if __name__ == "__main__":
    main()
