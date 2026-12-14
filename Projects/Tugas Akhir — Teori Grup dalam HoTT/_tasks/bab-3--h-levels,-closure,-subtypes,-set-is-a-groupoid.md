---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: 73j8o1nymxlpe22j
title: "Bab 3: h-levels, closure, subtypes, Set is a groupoid"
type: task
status: todo
priority: high
start: 2026-12-18
due: 2026-12-18
progress: 0
assignees: []
tags:
  - bab3
  - missing-def
  - missing-lemma
subtaskIds: []
dependencies: []
createdAt: 2026-12-13T10:31:03.163Z
updatedAt: 2026-12-13T10:38:04.020Z
timeEstimate: 3.5
---

**Missing definitions:** `isProp`, `isSet`, `isGrpd` (the thesis uses `isProp` in the truncation definition *before* defining it), `Prop`, `Set` (`hSet`), subtype.
**Missing lemmas:**
- Closure: props are sets, cumulativity; Π/Σ/× preserve levels; `isContr/isProp/isSet/isGrpd` are props — §2.15, Lemmas 2.15.2/2.15.4/2.15.5/2.15.7.
- Subtypes: `ap_fst` is an equivalence; subtype of n-type is n-type — Lemma 2.20.4, Cor 2.20.12. Agda `Σ≡Prop≃`, `isSet-subtype`, `isGrpd-subtype`.
- `Set` is a groupoid (+ `A → Set`, `Set_(S)`) — Lemma 2.22.1(2), 3.3.2. Agda `isSet-path-of-sets`, `isGrpd-hSet`. Used in the Cayley proof ("Set merupakan groupoid") without proof.

Checklist #12, #13. Agda: `Foundations/HLevels`, `SetUniverse`.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]