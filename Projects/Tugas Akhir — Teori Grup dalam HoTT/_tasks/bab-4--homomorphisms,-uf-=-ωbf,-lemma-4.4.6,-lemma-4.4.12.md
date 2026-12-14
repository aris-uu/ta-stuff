---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: wdbq6cb3mxlpeymw
title: "Bab 4: homomorphisms, Uf = ΩBf, Lemma 4.4.6, Lemma 4.4.12"
type: task
status: todo
priority: critical
start: 2026-12-24
due: 2026-12-24
progress: 0
assignees: []
tags:
  - bab4
  - missing-def
  - missing-lemma
subtaskIds: []
dependencies:
  - "[[bab-4--groups,-ug,-permutation-groups-σ_s|Bab 4: groups, UG, permutation groups Σ_S]]"
createdAt: 2026-12-13T10:31:45.368Z
updatedAt: 2026-12-13T10:38:06.115Z
timeEstimate: 2.5
---

**Missing definitions:** `Hom(G,H)` as `BG →* BH` (Def 4.4.2), `Uf :≡ ΩBf`, `Uf(g) = Bf_pt⁻¹·ap_Bf(g)·Bf_pt` (Def 4.4.3, Rem 4.4.4), isomorphism (Def 4.4.7). The existing Def "monomorfisma" uses `U f` before it is defined.
**Missing lemmas:**
- Lemma 4.4.6: Uf preserves refl, inverses, concatenation. Agda `UHom-refl`, `UHom-⁻¹`, `UHom-·`.
- Lemma 4.4.12 + fn 20: X →* Y is a set (X connected, Y groupoid); Hom(G,H) is a set. Already proved as @connected-to-groupoid. Restate and reuse it. Agda `isSet-→∗`.

Checklist #14, #20.

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]