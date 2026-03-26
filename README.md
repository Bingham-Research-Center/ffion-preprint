# Ffion Manuscript Scaffold

Lean LaTeX manuscript package for **"Ffion, an AI risk communicator"**, adapted from the visual grammar of `../possibility-verif` without inheriting the full `rho.cls` complexity.

## Design choices

- Keeps the parts worth preserving from the reference paper: two-column preprint layout, strong section headings, colored abstract block, grey-backed figure panels, and reusable callout boxes.
- Drops the parts that add friction for this manuscript: `babel`, Spanish translation hooks, and unrelated heavy packages from the original Rho class.
- Uses a teal/light-blue palette that can also be reused in Python-generated figures.
- Compiles with `pdfLaTeX`; no XeLaTeX-only setup is required.

## Build

```bash
latexmk -pdf main.tex
```

Manual sequence:

```bash
pdflatex main
bibtex main
pdflatex main
pdflatex main
```

## Layout

```text
main.tex
preamble.tex
paperpile.bib
ffion-class/
  ffion.cls
  ffiontheme.sty
sections/
  00-abstract.tex
  01-framing.tex
  02-introduction.tex
  03-system-architecture.tex
  04-communication-design.tex
  05-example-interactions.tex
  06-evaluation.tex
  07-discussion.tex
  08-conclusion.tex
  09-backmatter.tex
figures/
scripts/
  style.py
TEMPLATE-FROM-POSSIBILITY-VERIF.md
```

## Notes

- Use PNG figures for consistency with the earlier project and to keep Overleaf/local builds uneventful.
- The grey `figurepanel` environment is meant for architecture schematics, prompt screenshots, or small evaluation panels.
- The section files are provisional. Rename or reorder them without touching the class.
