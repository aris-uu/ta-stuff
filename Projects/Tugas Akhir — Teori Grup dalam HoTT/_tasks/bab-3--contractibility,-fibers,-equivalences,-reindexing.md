---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "iij7ys0fmxlpe1zv"
title: "Bab 3: contractibility, fibers, equivalences, reindexing"
type: "task"
status: "todo"
priority: "high"
start: "2026-12-16"
due: "2026-12-16"
progress: 0
assignees: []
tags: ["bab3", "missing-def", "missing-lemma"]
subtaskIds: []
dependencies: []
createdAt: "2026-12-13T10:31:03.067Z"
updatedAt: "2026-12-13T14:05:18.215Z"
timeEstimate: 3
---

**Missing definitions:** `isContr`, fiber `f⁻¹(b) :≡ Σ_a (b = f(a))` (book direction!), equivalence (contractible fibers), quasi-inverse. The thesis uses `≃` and "kuasi-invers" in Bab 3 without defining them.
**Missing lemmas:**
- qinv ⇒ equivalence — Constr 2.9.9 (state + cite). Agda `qinv→isEquiv`.
- Contracting singletons `Σ_x Σ_{i:a=x} B(x,i) ≃ B(a,refl)` — Lemma 2.9.2, 2.9.10, Cor 2.9.11. Agda `singl-isContr`, `contract-singl`.
- Reindexing fibers along equivalences (3 parts) — Ex 2.9.12. Agda `Σ-reindex`, `fiber-precomp`, `fiber-postcomp`.

**Convention (moved from the convention task):**
- [ ] When defining the fiber, state the convention explicitly: fibers point *into* the value, `f⁻¹(b) :≡ Σ_a (b = f(a))`, as in *Symmetry* (the HoTT book uses `f(a) = b`). This choice does not depend on the composition order.

Checklist #5, #6.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]