# Repository Guidelines
Date updated: 2026-03-26

This repo is the source of truth for the Ffion manuscript scaffold and active writeup state.

## First Load
- Read `README.md`.
- Read `TEMPLATE-FROM-POSSIBILITY-VERIF.md`.
- Read `main.tex` and `preamble.tex`.
- Open the section file(s) you are editing before making changes.
- If citations are involved, check `MISSING-REFS.md`.

## Build
- Primary local build: `latexmk -pdf main.tex`
- Alternate local build: `latexmk -xelatex main.tex`
- Manual sequence: `pdflatex main`, `bibtex main`, `pdflatex main`, `pdflatex main`
- Output PDF: `main.pdf`

## Citation Workflow
- Use `natbib` with `paperpile.bib` as the single canonical bibliography source.
- `paperpile.bib` is an exported Paperpile file committed to the repo.
- Do not manually edit real BibTeX entries in `paperpile.bib`; re-export from Paperpile instead.
- Keep `\bibliography{paperpile}` in `main.tex`.
- Use `\citet{}` and `\citep{}` in manuscript text.
- If a citation is needed before it exists in `paperpile.bib`, use a placeholder key with a `-MISSING` suffix and record it in `MISSING-REFS.md`.
- The bibliography style can change later by venue; the canonical `.bib` source should still remain `paperpile.bib`.

## Repo-Specific Context
- This repo intentionally does not carry a `CLAUDE.md`; keep `AGENTS.md` as the single cold-start file for future agents.
- Preserve the lightweight custom class in `ffion-class/`; do not reintroduce the full Rho class stack unless explicitly requested.
- Preserve the current teal/light-blue palette and grey figure-panel treatment unless there is a deliberate redesign.
- Prefer editing section files and manuscript metadata over expanding class complexity.
- Keep figure-generation scripts in `scripts/` unless they become a reusable library large enough to justify a separate repo.
- The latest frozen template checkpoints are `template/frozen` and the annotated tag `ffion-scaffold-v2`.
- Older template tags are historical. Update `template/frozen` and mint a new versioned tag only when the scaffold itself changes deliberately.

## Cross-repo Pointers
- Style and aesthetic reference: `../possibility-verif`
- Parent manuscript lineage: `../preprint-clyfar-v0p9`
- Technical source system: `../clyfar`
- Durable supporting context: `../brc-knowledge`

## Working Rules
- Use relative paths only in repo docs.
- Keep manuscript claims synchronized with the relevant technical source repos when the paper starts carrying real implementation detail.
