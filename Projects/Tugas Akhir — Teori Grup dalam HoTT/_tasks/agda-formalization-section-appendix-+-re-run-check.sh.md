---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "x2flnr7mmxlpfzh0"
title: "Agda formalization section/appendix + re-run check.sh"
type: "task"
status: "todo"
priority: "high"
start: "2026-12-30"
due: "2026-12-30"
progress: 0
assignees: []
tags: ["agda"]
subtaskIds: []
dependencies: ["[[bab-4--rewrite-cayley-theorem-5.6.1-—-proof-1-(torsors)|Bab 4: rewrite Cayley Theorem 5.6.1 — Proof 1 (torsors)]]"]
createdAt: "2026-12-13T10:32:33.108Z"
updatedAt: "2026-12-13T14:05:19.522Z"
timeEstimate: 2
---

The thesis mentions "formalisasi agda" only as a note. The formalization is **complete** (all 3 proofs, `cayley : (G : Group lzero) → isMono (ρ G)`), but the thesis does not present it.
- ~~Run `./check.sh`~~ — done Dec 13 after the convention change: all 19 modules typecheck (takes >15 min from scratch).
- Write a section or appendix covering the setup, the axioms table, a table mapping each thesis result to its Agda name (reuse the README table), excerpts of key code, and deviations (ρ-pt is not refl, Proof 2 generalization, comp-ext).
- After Bab 3–4 are written, add an "Agda: `name`" line to each def/lemma.

**Convention (moved from the convention task):**
- [ ] One sentence: the Agda code uses the same composition order as the thesis (`p · q` = first p, then q; `_·_` is `infixl 30`, `refl · q = q`), and lemma names follow the side of the path (`·-lunit : refl · p ≡ p`, etc.; see README "Conventions").

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]