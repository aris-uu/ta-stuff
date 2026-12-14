---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: oth8wm6pmxlpeeuv
title: "Bab 3: injections, Constr 2.17.7, Lemma 2.17.8"
type: task
status: todo
priority: high
start: 2026-12-19
due: 2026-12-20
progress: 0
assignees: []
tags:
  - bab3
  - missing-def
  - missing-lemma
subtaskIds: []
dependencies:
  - "[[bab-3--paths-in-σ-types,-transport-in-identity-families,-nat|Bab 3: paths in Σ-types, transport in identity families, naturality]]"
  - "[[bab-3--contractibility,-fibers,-equivalences,-reindexing|Bab 3: contractibility, fibers, equivalences, reindexing]]"
createdAt: 2026-12-13T10:31:19.735Z
updatedAt: 2026-12-13T10:38:04.705Z
timeEstimate: 3
---

**Missing definition:** injection (all fibers are propositions) — Def 2.17.2.
**Missing lemmas:**
- Paths in a fiber are fibers of ap: `(z = z') ≃ ap_f⁻¹(p'·p⁻¹)` — Constr 2.17.7. Agda `fiber-paths≃`.
- Injection ⇔ every `ap_f` is an equivalence — Lemma 2.17.8. Agda `inj→ap-isEquiv`, `ap-isEquiv→isInjection`.
- Injections between sets ⇔ `f a = f a' → a = a'` — footnote to 2.17.8. Agda `inj-sets→`, `inj-sets←`.

Checklist #7, #8.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]