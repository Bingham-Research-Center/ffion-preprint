# How This Scaffold Was Derived from `possibility-verif`

This package keeps the **structure and aesthetic intent** of the `possibility-verif` manuscript while deliberately not copying the full Rho class stack.

## What was kept

- Two-column manuscript layout
- Rho-like title block with journal line, strong colored title, author block, abstract box, and correspondence area
- Sans-serif section heads over a more literary body font
- Color-driven manuscript accents
- Grey-backed figure panels for schematics and screenshots
- Top-level repo layout: `main.tex`, `preamble.tex`, `sections/`, `figures/`, `scripts/`

## What was removed

- `babel` and the Spanish/English language switching layer
- `rhobabel.sty`
- Unrelated class dependencies such as chemistry, circuits, MATLAB listings, and other decorative extras
- The instruction to copy `rho-class/` verbatim
- XeLaTeX dependency for the manuscript itself

## What changed

- New lightweight class: [`ffion-class/ffion.cls`](/home/johnrobertlawson/gits/ffion-preprint/ffion-class/ffion.cls)
- New theme package: [`ffion-class/ffiontheme.sty`](/home/johnrobertlawson/gits/ffion-preprint/ffion-class/ffiontheme.sty)
- New palette:
  - `ffionprimary`: medium teal-blue `#1E7F8C`
  - `ffionsecondary`: light blue `#8ECFE0`
  - `ffionaccent`: deeper slate-teal `#0E5363`
  - `ffionfigurebg`: cool grey `#EEF1F3`
- More appropriate section placeholders for an AI risk communicator manuscript

## Font direction

- Body: TeX Gyre Pagella
- Headings and metadata: TeX Gyre Heros

That gives a more editorial feel than the previous Helvetica-heavy paper while keeping figures and headings crisp.

## Figure styling

Use [`scripts/style.py`](/home/johnrobertlawson/gits/ffion-preprint/scripts/style.py) for a matching matplotlib palette. It keeps:

- white figure canvas
- grey plotting area
- teal/light-blue accent colors
- sans-serif labels that harmonize with the manuscript headings

## Editing guidance

- Keep `main.tex` as metadata plus `\input{}` routing only.
- Put paper-specific macros in `preamble.tex`.
- Keep section files disposable and rename them as the narrative sharpens.
- Wrap non-photo figures in the `figurepanel` environment to preserve the grey-backed look from `possibility-verif`.

