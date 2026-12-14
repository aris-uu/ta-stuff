---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "hc93bebcmxlpe1w4"
title: "Bab 3: path algebra, ap, transport"
type: "task"
status: "in-progress"
priority: "high"
start: "2026-12-14"
due: "2026-12-14"
progress: 70
assignees: []
tags: ["bab3", "missing-def", "missing-lemma"]
subtaskIds: []
dependencies: []
createdAt: "2026-12-13T10:31:02.932Z"
updatedAt: "2026-12-13T12:18:47.504Z"
timeEstimate: 2.5
---

**Written:** section 2.8 "Aljabar Lintasan" (main.typ ~445–514): inverse, concatenation, groupoid laws, `ap_f` + functoriality, `trp^B`.

**Convention decided (Dec 13):** HoTT-book order, `p · q : x = z` for `p : x = y`, `q : y = z` (first p, then q). See the task "Convention: HoTT-book path composition".

**Remaining fixes from review:**
- [ ] Lemma 2.8.3 items 3–4 are swapped. They should be `p · p⁻¹ = refl_x` and `p⁻¹ · p = refl_y`.
- [ ] Lemma 2.8.5: hypotheses should be `p : x = y`, `q : y = z` (add `z : A`); declare `B` ("Misalkan A, B tipe").
- [ ] Typo "menanggap" → "menganggap" (~line 481).
- [ ] Optional: rephrase "menganggap x ≡ y" as "cukup didefinisikan untuk y ≡ x dan p ≡ refl_x" (based path induction).
- [ ] Optional: lemma vs definition. The HoTT book uses "Lemma 2.1.x"; either is fine as long as the computation rules (`refl⁻¹ ≡ refl`, `refl · q ≡ q`, `ap_f(refl) ≡ refl`, `trp(refl) ≡ id`) stay stated. If kept as lemmas, change "Dari kedua definisi di atas" (line ~465) to "lemma".

Related tasks split out: lintasan intro, universe, extra path lemmas.
Agda: `Foundations/Paths` (note: Agda uses the right-to-left convention).

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]