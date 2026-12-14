---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: 4g19s57qmxlpeew4
title: "Bab 3: Cor 2.17.9 — fibers vs ap (n = 0), equivalences of connected types"
type: task
status: todo
priority: critical
start: 2026-12-21
due: 2026-12-21
progress: 0
assignees: []
tags:
  - bab3
  - missing-lemma
  - missing-thm
subtaskIds: []
dependencies:
  - "[[bab-3--connectedness,-components,-connected-induction|Bab 3: connectedness, components, connected induction]]"
  - "[[bab-3--injections,-constr-2.17.7,-lemma-2.17.8|Bab 3: injections, Constr 2.17.7, Lemma 2.17.8]]"
createdAt: 2026-12-13T10:31:19.780Z
updatedAt: 2026-12-13T10:38:05.091Z
timeEstimate: 3
---

**Missing corollaries (the key bridge):**
- Cor 2.17.9(1),(2) for n = 0: fibers of f are sets ⇔ fibers of ap_f are props; for connected A, enough to check at the base point. Agda `ap-fibers-prop→setBundle`, `setBundle→ap-fibers-prop`, `conn-ap-fibers-prop→setBundle`. **Prove in full.**
- Cor 2.17.9(3),(4): f between connected types is an equivalence iff ap_f on loops is. Agda `conn-equiv`. State + sketch.

Checklist #9, #10.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]