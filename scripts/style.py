"""Shared matplotlib theme for Ffion manuscript figures."""

from pathlib import Path

import matplotlib.pyplot as plt

PROJECT_ROOT = Path(__file__).resolve().parents[1]
FIG_DIR = PROJECT_ROOT / "figures"
DPI = 300
FIG_FORMAT = "png"

PRIMARY = "#1E7F8C"
SECONDARY = "#8ECFE0"
ACCENT = "#0E5363"
INK = "#273744"
MUTED = "#6B7D87"
LIGHT_GREY = "#EEF1F3"
LINE = "#D4DDE3"


def apply_style() -> None:
    """Apply the shared manuscript palette to matplotlib."""
    plt.rcParams.update(
        {
            "font.family": "sans-serif",
            "font.sans-serif": [
                "TeX Gyre Heros",
                "Nimbus Sans",
                "DejaVu Sans",
            ],
            "font.size": 10,
            "axes.facecolor": LIGHT_GREY,
            "axes.edgecolor": LINE,
            "axes.labelcolor": INK,
            "axes.titlecolor": ACCENT,
            "axes.grid": False,
            "xtick.color": INK,
            "ytick.color": INK,
            "text.color": INK,
            "figure.facecolor": "white",
            "figure.dpi": DPI,
            "savefig.facecolor": "white",
            "savefig.transparent": False,
            "savefig.dpi": DPI,
            "savefig.format": FIG_FORMAT,
            "savefig.bbox": "tight",
            "savefig.pad_inches": 0.12,
        }
    )


def save_fig(fig, name: str) -> Path:
    """Save a figure into the project figures directory."""
    FIG_DIR.mkdir(parents=True, exist_ok=True)
    path = FIG_DIR / f"{name}.{FIG_FORMAT}"
    fig.savefig(path)
    plt.close(fig)
    print(f"Saved: {path}")
    return path

