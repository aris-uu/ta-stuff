---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "z7fwx899mxlpeexi"
title: "Bab 3: fix pointed types + paths of pointed maps + set bundles"
type: "task"
status: "todo"
priority: "high"
start: "2026-12-22"
due: "2026-12-22"
progress: 0
assignees: []
tags: ["bab3", "fix", "missing-def", "missing-lemma"]
subtaskIds: []
dependencies: ["[[bab-3--function-extensionality,-univalence,-idtoeqv∘ap-=-tra|Bab 3: function extensionality, univalence, idtoeqv∘ap = transport]]", "[[bab-3--h-levels,-closure,-subtypes,-set-is-a-groupoid|Bab 3: h-levels, closure, subtypes, Set is a groupoid]]", "[[bab-3--connectedness,-components,-connected-induction|Bab 3: connectedness, components, connected induction]]"]
createdAt: "2026-12-13T10:31:19.830Z"
updatedAt: "2026-12-13T14:05:19.028Z"
timeEstimate: 3
---

**Fixes to the existing "Tipe Berpangkal" section:**
- Def of `ev_a` doesn't declare `B`.
- Theorem `(A → B_÷) ≃ (A_+ →* B)`: the (⇐) direction is unfinished and no inverse laws are given. Finish it or drop it (it is **not** on the Cayley roadmap).
- ~~Pointing order in the proof of @connected-to-groupoid~~ — no longer an issue: with the HoTT-order convention, `f_pt · happly(p, pt_A) = g_pt` is correct (Agda `ptd-paths≃` now reads `f_pt · h(pt) = g_pt`).

**Convention (moved from the convention task):**
- [ ] State the pointed-map convention explicitly where pointed maps are defined: `f_pt : pt_Y = f(pt_X)` (pointing path goes *into* the value, as in *Symmetry*). The thesis already uses this; check that the wording says so.

**Missing lemma:** paths between pointed maps `(f = g) ≃ Σ_h f_pt · h(pt_X) = g_pt` — Constr 2.21.8 (formula in HoTT order). The proof of @connected-to-groupoid uses it silently.
**Missing definition:** set bundle (Def 3.3.1) + families ↔ bundles (Constr 2.25.6), `fst⁻¹(b) ≃ P(b)`. Used in the Cayley proof ("set bundle") but never defined.
**Move/generalize** @connected-to-groupoid to Lemma 4.4.12 form (X connected, Y groupoid ⇒ X →* Y is a set). Agda `isSet-→∗`.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]