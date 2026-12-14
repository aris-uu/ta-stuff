---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: nl6a261smxlpe1yf
title: "Bab 3: paths in Σ-types, transport in identity families, naturality"
type: task
status: todo
priority: high
start: 2026-12-15
due: 2026-12-15
progress: 0
assignees: []
tags:
  - bab3
  - missing-lemma
subtaskIds: []
dependencies: []
createdAt: 2026-12-13T10:31:03.015Z
updatedAt: 2026-12-13T10:38:02.920Z
timeEstimate: 3
---

**Missing lemmas:**
- Paths in Σ-types: `((a,b)=(a',b')) ≃ Σ_{q:a=a'} trp^B(q)(b)=b'` — Lemma 2.10.3. Agda `Σ-path≃`.
- Transport in identity families `trp^Z(e)(i) = ap_g(e)·i·ap_f(e)⁻¹` + 3 special cases — Constr 2.14.3, Ex 2.14.4. Agda `trp-paths`, `trp-from`, `trp-to`, `trp-from-ap`.
- Transport commutes with fiberwise maps — Agda `trp-natural`.

Checklist #2, #3, #4. All proved by path induction.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]