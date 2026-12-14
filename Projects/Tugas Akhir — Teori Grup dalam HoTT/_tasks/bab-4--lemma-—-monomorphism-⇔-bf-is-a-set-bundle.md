---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: z0cw1exlmxlpeyo3
title: "Bab 4: Lemma — monomorphism ⇔ Bf is a set bundle"
type: task
status: todo
priority: critical
start: 2026-12-25
due: 2026-12-25
progress: 0
assignees: []
tags:
  - bab4
  - missing-lemma
subtaskIds: []
dependencies:
  - "[[bab-3--cor-2.17.9-—-fibers-vs-ap-(n-=-0),-equivalences-of-co|Bab 3: Cor 2.17.9 — fibers vs ap (n = 0), equivalences of connected types]]"
createdAt: 2026-12-13T10:31:45.411Z
updatedAt: 2026-12-13T10:38:06.880Z
timeEstimate: 2.5
---

**Missing lemma.** The Cayley proof opens with "Berdasarkan lemma... cukup untuk membuktikan bahwa Bρ_G merupakan suatu set bundle", which is a placeholder.
- Fix the definition of monomorphism: the book says `Ui` is an *injection* (fibers are props), Def 5.3.13. Mention the set-level reformulation.
- Prove: `Uf = c ∘ ap_Bf` with c conjugation (an equivalence); fibers via Ex 2.9.12(3); then Cor 2.17.9(2) with n = 0. Also give the short direction (set bundle ⇒ mono, no connectedness).

Agda `setBundle→mono`, `mono→setBundle`. Checklist #15, **prove in full**.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]