---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: kec4t9mumxlpfyrx
title: "Bab 2: inference rules for Π, →, Σ, × + translate to Indonesian"
type: task
status: todo
priority: high
start: 2026-12-14
due: 2026-12-16
progress: 0
assignees: []
tags:
  - bab2
  - missing-def
  - fix
subtaskIds: []
dependencies: []
createdAt: 2026-12-13T10:32:32.205Z
updatedAt: 2026-12-13T10:46:20.287Z
timeEstimate: 3
---

The sections "dependent function", "function", "dependent pair", "product" are English notes ("pertama kasih dalam bentuk inference rule").
**Missing definitions:** Π-type and Σ-type as full rule sets (formation, introduction, elimination, computation, η) in `prooftree`. Fill in the "jelaskan" note under "Tipe Dasar".
**Fixes:**
- The text says "empat aturan dasar" but lists five.
- Σ-induction type is malformed: `product_(b : B(x)) -> C((x,y))` should be `Π_{x:A} Π_{y:B(x)} C((x,y))`.
- The `remark("currying")` is empty.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]