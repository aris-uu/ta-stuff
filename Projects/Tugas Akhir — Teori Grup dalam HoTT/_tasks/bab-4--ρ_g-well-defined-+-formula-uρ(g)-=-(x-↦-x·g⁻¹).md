---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: zfbbhtdjmxlpfci2
title: "Bab 4: ρ_G well defined + formula Uρ(g) = (x ↦ x·g⁻¹)"
type: task
status: todo
priority: critical
start: 2026-12-28
due: 2026-12-28
progress: 0
assignees: []
tags:
  - bab4
  - fix
  - missing-lemma
subtaskIds: []
dependencies:
  - "[[bab-4--g-sets-and-the-families-p_y|Bab 4: G-sets and the families P_y]]"
  - "[[bab-4--homomorphisms,-uf-=-ωbf,-lemma-4.4.6,-lemma-4.4.12|Bab 4: homomorphisms, Uf = ΩBf, Lemma 4.4.6, Lemma 4.4.12]]"
createdAt: 2026-12-13T10:32:03.338Z
updatedAt: 2026-12-13T10:38:25.791Z
timeEstimate: 2.5
---

**Fix the definition of ρ_G:** the thesis writes `Bρ_G(z) :≡ (z = sh_G)` but its codomain is `Set_(UG)`, so the truncation component `‖UG = (z = sh_G)‖` is missing. The pointing `refl` is also **not** definitional: Agda needs `ρ-pt = Σ≡Prop _ refl` (README "Small deviations"). Mention this.
**Missing lemmas:**
- ρ_G well defined: `(z = sh)` is a set and `‖UG = (z = sh)‖` by connected induction; `Bρ = P_-(sh)`.
- `Uρ_G(g) = (x ↦ x·g⁻¹)`, the formula after Rem 5.6.2.
Agda `Cayley/Rho`: `UGset`, `Bρ`, `ρ`, `ρ-pt`, `Uρ`, `Uρ-formula`. Checklist #21.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]