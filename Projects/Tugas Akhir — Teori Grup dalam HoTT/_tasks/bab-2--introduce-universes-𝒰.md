---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "s4qqnwl2mxlt8mog"
title: "Bab 2: introduce universes 𝒰"
type: "task"
status: "todo"
priority: "high"
start: "2026-12-17"
due: "2026-12-19"
progress: 0
assignees: []
tags: ["bab2", "missing-def"]
subtaskIds: []
dependencies: []
createdAt: "2026-12-13T12:18:48.400Z"
updatedAt: "2026-12-13T12:18:48.400Z"
timeEstimate: 1
---

`B : A → 𝒰` is used in Lemma 2.8.6 (transport), and `𝒰` appears throughout Bab 3 (`P : 𝒰`, `𝒰_*`, `A → Set`), but no universe is ever introduced.
Add a short paragraph/definition to Bab 2: a universe 𝒰 is a type whose elements are types (closed under Π, Σ, +, 0, 1, ℕ, =); a type family over A is then a function `B : A → 𝒰`. Link it to the existing "Keluarga Tipe" section 2.3. Mention the hierarchy 𝒰₀ : 𝒰₁ : … briefly (avoids Russell-style paradox; the Agda code uses Type and Type₁).
Alternative (minimum): phrase Lemma 2.8.6 as "B keluarga tipe atas A".

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]