---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: 1jtpfrovmxlpe21a
title: "Bab 3: function extensionality, univalence, idtoeqv∘ap = transport"
type: task
status: todo
priority: high
start: 2026-12-17
due: 2026-12-17
progress: 0
assignees: []
tags:
  - bab3
  - missing-def
  - missing-lemma
subtaskIds: []
dependencies: []
createdAt: 2026-12-13T10:31:03.118Z
updatedAt: 2026-12-13T10:38:03.643Z
timeEstimate: 2.5
---

**Missing axioms/principles:** funext (Principle 2.9.18; thesis says "Dengan ekstensionalitas" without stating it), univalence (Principle 2.13.2, never stated in the thesis but it's the title of the field).
**Missing lemmas:**
- `idtoeqv(ap_X(q)) = trp^X(q)`, `idtoeqv(q·p) = idtoeqv(q)∘idtoeqv(p)` — Def 2.13.1. Agda `idtoeqv-coe`, `coe-ap`, `coe-·`.
- Paths between families `(P=Q) ≃ Π_x (P x ≃ Q x)`; equivalences equal iff underlying functions equal. Agda `comp-ext` (only the form needed).

Agda: `Foundations/Univalence` (the two postulates).

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]