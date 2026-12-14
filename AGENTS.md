# Agent rules for this project

## The thesis book is the author's writing only

**Do not write, edit, rewrite, reformat or "fix" anything in the thesis book (`buku ta/`).**
All writing in it is the author's own words and theirs only. This covers prose, definitions,
lemma and theorem statements, proofs, formulas, notation, typos, Typst markup and front matter
(`main.typ`, `abstract.typ`, `pengantar.typ`, `pengesahan.typ`, `title.typ`, `bib.bib`, `TA.bib`, …).

Allowed in `buku ta/`:
- Reading the files and compiling them (`typst compile`) to check that they build or to render pages.
- Reviewing: point out errors, missing definitions or inconsistencies **in chat or in dotpm tasks**,
  with file and line references. Describe what is wrong; do not draft replacement text for the thesis.

If a fix in the thesis seems needed, report it or add it to a dotpm task. Never apply it, even
if it looks trivial (a swapped index, a typo) and even when a broader request ("convert everything",
"fix all formulas") would otherwise seem to include it.

## Conventions

- Path composition uses the HoTT-book order: `p · q : x = z` for `p : x = y`, `q : y = z`
  ("first p, then q"). The roadmap, `cayley-agda` and `cayley-hott` follow it. *Symmetry*
  (Bezem et al.) writes `q · p`; reverse every concatenation when reading it.
- Kept from *Symmetry*: fibers `f⁻¹(b) :≡ Σ_a (b = f(a))`; pointed maps `f_pt : pt_Y = f(pt_X)`.
