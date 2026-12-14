---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: wqn3wdonmxlpgek1
title: "Final pass: notation, cross-refs, formatting, compile"
type: task
status: todo
priority: high
start: 2026-12-31
due: 2026-12-31
progress: 0
assignees: []
tags:
  - fix
subtaskIds: []
dependencies:
  - "[[front-matter--abstrak,-abstract,-kata-kunci,-kata-pengantar|Front matter: abstrak, abstract, kata kunci, kata pengantar]]"
  - "[[bab-5--simpulan-dan-saran|Bab 5: Simpulan dan Saran]]"
  - "[[agda-formalization-section-appendix-+-re-run-check.sh|Agda formalization section/appendix + re-run check.sh]]"
  - "[[bab-1--rumusan-masalah,-tujuan,-metodologi|Bab 1: Rumusan Masalah, Tujuan, Metodologi]]"
  - "[[bab-1--latar-belakang-—-rewrite-notes-into-prose-+-citations|Bab 1: Latar Belakang — rewrite notes into prose + citations]]"
  - "[[bab-2--rules-for-+,-0,-1,-ℕ,-identity-type-+-fix-typos|Bab 2: rules for +, 0, 1, ℕ, identity type + fix typos]]"
  - "[[bab-2--inference-rules-for-π,-→,-σ,-×-+-translate-to-indones|Bab 2: inference rules for Π, →, Σ, × + translate to Indonesian]]"
createdAt: 2026-12-13T10:32:52.657Z
updatedAt: 2026-12-13T10:38:40.899Z
timeEstimate: 2
---

- One convention everywhere: right-to-left composition, fibers `b = f(a)`, pointed maps `pt_Y = f(pt_X)` (check against roadmap §1).
- Terminology consistency (ekivalensi/kesetaraan, proposisi/pernyataan, terhubung).
- `lemma`/`remark` supplements are still English ("Lemma", "Remark"). Add `.with(supplement: ...)` like definition/theorem.
- Every `@label` resolves; no "lemma ..." placeholders; delete the commented-out draft block (lines ~601–633).
- Font: Times New Roman is commented out. Check the faculty's formatting rules.
- Compile with no warnings and check the bibliography.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]