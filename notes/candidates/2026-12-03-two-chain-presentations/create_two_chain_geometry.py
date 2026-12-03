#!/usr/bin/env python3
"""Draw the actual two-chain example for q(x,y)=y^2-x^3+3x.

Run with Python 3, NumPy, and Matplotlib.  Outputs are written beside
this script.  The displayed endpoint values are exact rational values.
"""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon
import numpy as np


OUT = Path(__file__).resolve().parent
plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 11,
    "mathtext.fontset": "dejavusans",
    "axes.titlesize": 14,
    "axes.labelsize": 12,
    "xtick.labelsize": 10,
    "ytick.labelsize": 10,
    "pdf.fonttype": 42,
    "ps.fonttype": 42,
})


def phase(x, y):
    return y*y - x*x*x + 3*x


def endpoint_label(ax, xy, text, offset):
    ax.annotate(
        text, xy=xy, xytext=offset, textcoords="offset points",
        ha="center", va="center", fontsize=11, color="#263747",
        bbox={"boxstyle": "round,pad=0.22", "fc": "white", "ec": "none", "alpha": 0.93},
    )


def draw_panel(ax, a, color, title, endpoint_values):
    xx = np.linspace(a-0.80, a+0.80, 501)
    yy = np.linspace(-0.78, 0.78, 501)
    X, Y = np.meshgrid(xx, yy)
    Z = phase(X, Y)
    levels = ([-1.95, -1.8, -1.5, -1.0, -0.5, 0.0]
              if a < 0 else [0.5, 1.0, 1.5, 1.8, 2.0, 2.2, 2.5])
    ax.contour(X, Y, Z, levels=levels, colors="#bdc6ce", linewidths=0.8, zorder=0)
    vertices = np.array([[a-.5, -.5], [a+.5, 0.0], [a-.5, .5]])
    ax.add_patch(Polygon(vertices, closed=True, facecolor=color, alpha=0.12, edgecolor="none", zorder=1))
    ax.add_patch(Polygon(vertices, closed=True, fill=False, edgecolor=color, linewidth=2.3, zorder=3))
    ax.scatter(vertices[:, 0], vertices[:, 1], color=color, s=25, zorder=4)
    for vertex, value in zip(vertices, [endpoint_values[0], endpoint_values[1], endpoint_values[0]]):
        assert abs(phase(*vertex)-value) < 1e-12
    endpoint_label(ax, vertices[2], rf"$q={endpoint_values[2]}$", (-4, 19))
    endpoint_label(ax, vertices[0], rf"$q={endpoint_values[2]}$", (-4, -19))
    endpoint_label(ax, vertices[1], rf"$q={endpoint_values[3]}$", (18, -24))
    if a < 0:
        ax.scatter([a], [0], marker="o", s=65, color="#183c57", edgecolor="white", linewidth=1.0, zorder=5)
        ax.annotate("Minimum\n"+r"$(-1,0),\quad q=-2$", xy=(a, 0), xytext=(25, 78), textcoords="offset points",
                    ha="center", va="center", fontsize=11, color="#183c57",
                    arrowprops={"arrowstyle": "-", "color": "#183c57", "lw": 0.9},
                    bbox={"boxstyle": "round,pad=.25", "fc": "white", "ec": "none", "alpha": .94})
    else:
        ax.scatter([a], [0], marker="X", s=90, color="#8d3c20", edgecolor="white", linewidth=0.8, zorder=5)
        ax.annotate("Saddle\n"+r"$(1,0),\quad q=2$", xy=(a, 0), xytext=(25, 78), textcoords="offset points",
                    ha="center", va="center", fontsize=11, color="#8d3c20",
                    arrowprops={"arrowstyle": "-", "color": "#8d3c20", "lw": 0.9},
                    bbox={"boxstyle": "round,pad=.25", "fc": "white", "ec": "none", "alpha": .94})
    ax.set_title(title, pad=11, color="#142a3a")
    ax.set_xlim(a-.8, a+.8)
    ax.set_ylim(-.78, .78)
    ax.set_xticks([a-.5, a, a+.5])
    ax.set_yticks([-.5, 0, .5])
    ax.set_xlabel(r"$x$")
    ax.set_ylabel(r"$y$", rotation=0, labelpad=12)
    ax.set_aspect("equal", adjustable="box")
    ax.spines[["top", "right"]].set_visible(False)
    for spine in ["bottom", "left"]:
        ax.spines[spine].set_color("#8b99a3")
        ax.spines[spine].set_linewidth(.8)
    ax.tick_params(axis="both", color="#8b99a3", length=3)


fig, axes = plt.subplots(1, 2, figsize=(10.8, 5.9))
draw_panel(axes[0], -1, "#286895", r"$D_{-}$: chain around the minimum", (-7/8, -11/8, r"-\frac{7}{8}", r"-\frac{11}{8}"))
draw_panel(axes[1], 1, "#b35b32", r"$D_{+}$: chain around the saddle", (13/8, 9/8, r"\frac{13}{8}", r"\frac{9}{8}"))
fig.suptitle("Two compact chains, one rank-two interior system", x=.5, y=.97, fontsize=17, color="#142a3a")
fig.text(.5, .905, r"$q(x,y)=y^2-x^3+3x\qquad D_a=\operatorname{conv}\{(a-\frac{1}{2},-\frac{1}{2}),(a+\frac{1}{2},0),(a-\frac{1}{2},\frac{1}{2})\},\quad a=\pm1$", ha="center", fontsize=12, color="#3d4e5c")
fig.text(.5, .035, "Gray curves are phase level sets. Vertex labels give exact endpoint phases.", ha="center", fontsize=10.5, color="#566773")
fig.subplots_adjust(left=.08, right=.965, top=.80, bottom=.13, wspace=.24)
fig.savefig(OUT / "two_chain_geometry.pdf", bbox_inches="tight", facecolor="white")
fig.savefig(OUT / "two_chain_geometry.png", dpi=220, bbox_inches="tight", facecolor="white")
plt.close(fig)

print(OUT / "two_chain_geometry.pdf")
print(OUT / "two_chain_geometry.png")
