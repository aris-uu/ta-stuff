---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: 5myxi2rqmxlpfco4
title: "Bab 4: rewrite Cayley Theorem 5.6.1 — Proof 1 (torsors)"
type: task
status: todo
priority: critical
start: 2026-12-29
due: 2026-12-29
progress: 0
assignees: []
tags:
  - bab4
  - missing-thm
  - fix
subtaskIds: []
dependencies:
  - "[[bab-4--theorem-5.5.7-—-bg-≃-torsor_g|Bab 4: Theorem 5.5.7 — BG ≃ Torsor_G]]"
  - "[[bab-4--ρ_g-well-defined-+-formula-uρ(g)-=-(x-↦-x·g⁻¹)|Bab 4: ρ_G well defined + formula Uρ(g) = (x ↦ x·g⁻¹)]]"
  - "[[bab-4--lemma-—-monomorphism-⇔-bf-is-a-set-bundle|Bab 4: Lemma — monomorphism ⇔ Bf is a set bundle]]"
createdAt: 2026-12-13T10:32:03.556Z
updatedAt: 2026-12-13T10:38:27.796Z
timeEstimate: 3
---

Replace the two "Berdasarkan lemma ..." placeholders with real references. Fill in the missing steps:
1. Reduce to set bundles (mono ⇔ set bundle lemma).
2. **Define** `ev_sh : Torsor_G → Set_(UG)` (truncation component + pointing), and prove the triangle commutes. Agda `ev`, `factor`.
3. Reindex the fiber along the equivalence P_- (Ex 2.9.12(2)). The thesis just asserts "≃".
4. `(S = ev(X,t)) ≃ (S₀ = X(sh))` via subtype paths. The current "≃ Σ … × ‖P_sh = X‖" step skips this.
5. Lemma 4.4.12 → set; subtype of a set is a set.
Fix the notation `Set_((UG))` (double parentheses) and `B rho_G ^(-1)`.
Agda `cayley₁` (Cayley/Proof1). Checklist #23.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]