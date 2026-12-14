---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: y5zfpyn8mxlpeyln
title: "Bab 4: groups, UG, permutation groups Σ_S"
type: task
status: todo
priority: critical
start: 2026-12-23
due: 2026-12-23
progress: 0
assignees: []
tags:
  - bab4
  - missing-def
  - missing-lemma
subtaskIds: []
dependencies:
  - "[[bab-3--fix-pointed-types-+-paths-of-pointed-maps-+-set-bundl|Bab 3: fix pointed types + paths of pointed maps + set bundles]]"
createdAt: 2026-12-13T10:31:45.323Z
updatedAt: 2026-12-13T10:38:05.796Z
timeEstimate: 3
---

Bab 4 currently starts directly with "monomorfisma"; **nothing it uses is defined.**
**Missing definitions:** group as pointed connected groupoid `(BG, sh_G)` (Def 4.2.5/4.2.8), `UG :≡ (sh_G = sh_G)` and its group structure (Def 4.2.11, Lemma 4.3.3), `Aut_A(a)` (Def 4.2.10), permutation group `Σ_S :≡ Aut_Set(S)`, `BΣ_S ≡ Set_(S)` (Ex 4.2.20).
**Missing lemmas:** `UG` is a set; `Set_(S)` is a pointed connected groupoid; `UΣ_S ≃ (S = S) ≃ (S ≃ S)`, concatenation ↦ composition.

Agda: `Groups/Group` — `Group`, `U`, `Sym`, `UΣ≃`, `toPerm`, `toPerm-·`. Checklist #20.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]