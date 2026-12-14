---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "epvjeafemxlt8n0c"
title: "Bab 2: extra path lemmas (ap of inverse, inverse of concat, transport of concat)"
type: "task"
status: "todo"
priority: "high"
start: "2026-12-14"
due: "2026-12-15"
progress: 0
assignees: []
tags: ["bab2", "missing-lemma"]
subtaskIds: []
dependencies: []
createdAt: "2026-12-13T12:18:48.828Z"
updatedAt: "2026-12-13T12:18:48.828Z"
timeEstimate: 1
---

Add to section 2.8 (HoTT-book convention, `p · q` = first p, then q):
- `ap_f(p⁻¹) = ap_f(p)⁻¹`: needed for Lemma 4.4.6 (`Uf` preserves inverses; Agda `UHom-⁻¹`).
- `(p · q)⁻¹ = q⁻¹ · p⁻¹`
- `trp^B(p · q) = trp^B(q) ∘ trp^B(p)`: needed later for `idtoeqv(p · q) = idtoeqv(q) ∘ idtoeqv(p)` (Bab 3, funext/UA task).
All by path induction on p (refl · q ≡ q makes each case compute). HoTT book: Lemma 2.1.4, 2.2.2, 2.3.9.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]