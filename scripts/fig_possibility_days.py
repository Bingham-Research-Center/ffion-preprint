"""Generate an illustrative DJFM possibility-threshold figure for the manuscript template."""

from __future__ import annotations

import matplotlib.pyplot as plt

from style import ACCENT, INK, LIGHT_GREY, LINE, MUTED, SECONDARY, apply_style, save_fig


def main() -> None:
    apply_style()

    months = ["Dec", "Jan", "Feb", "Mar"]
    counts = [7, 14, 11, 6]
    peak_idx = counts.index(max(counts))
    colors = [SECONDARY for _ in counts]
    colors[peak_idx] = ACCENT

    fig, ax = plt.subplots(figsize=(8.2, 3.8))
    ax.set_facecolor(LIGHT_GREY)

    bars = ax.bar(
        months,
        counts,
        color=colors,
        edgecolor=INK,
        linewidth=1.1,
        width=0.62,
        zorder=3,
    )

    ax.set_title(
        "Days with possibility of moderate ozone or higher exceeding 0.1",
        fontsize=12,
        pad=12,
    )
    ax.set_ylabel("Days")
    ax.set_ylim(0, 16)
    ax.grid(axis="y", color=LINE, linewidth=0.8, alpha=0.7, zorder=0)
    ax.set_axisbelow(True)

    for spine in ("top", "right"):
        ax.spines[spine].set_visible(False)
    for spine in ("left", "bottom"):
        ax.spines[spine].set_color(INK)
        ax.spines[spine].set_linewidth(1.0)

    for idx, (bar, count) in enumerate(zip(bars, counts)):
        ax.text(
            bar.get_x() + bar.get_width() / 2,
            count + 0.45,
            f"{count}",
            ha="center",
            va="bottom",
            fontsize=10,
            color=INK,
            fontweight="bold" if idx == peak_idx else "normal",
        )

    peak_bar = bars[peak_idx]
    ax.annotate(
        "Peak month",
        xy=(peak_bar.get_x() + peak_bar.get_width() / 2, counts[peak_idx]),
        xytext=(peak_bar.get_x() + peak_bar.get_width() / 2, counts[peak_idx] + 2.5),
        ha="center",
        va="bottom",
        fontsize=9,
        color=ACCENT,
        arrowprops={"arrowstyle": "-", "color": ACCENT, "lw": 1.2},
    )

    fig.text(
        0.99,
        0.01,
        "Illustrative placeholder counts only",
        ha="right",
        va="bottom",
        fontsize=8.5,
        color=MUTED,
    )

    save_fig(fig, "fig_possibility_days")


if __name__ == "__main__":
    main()
