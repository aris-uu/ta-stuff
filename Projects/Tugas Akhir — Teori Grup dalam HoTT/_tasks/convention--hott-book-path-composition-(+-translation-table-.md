---
pm-task: true
projectId: "[[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]"
parentId:
id: "solxof07mxlt93wh"
title: "Convention: HoTT-book path composition (+ translation table from Symmetry)"
type: "task"
status: "todo"
priority: "critical"
start: "2026-12-14"
due: "2026-12-14"
progress: 0
assignees: []
tags: ["bab2", "fix"]
subtaskIds: []
dependencies: []
createdAt: "2026-12-13T12:19:10.721Z"
updatedAt: "2026-12-13T14:05:20.049Z"
timeEstimate: 1
---

**Decision (Dec 13):** the thesis uses the HoTT-book order: `p · q : x = z` for `p : x = y`, `q : y = z` (first p, then q).
The roadmap (.tex/.pdf), the Agda code (`cayley-agda`) and the guided discovery (`cayley-hott`) were converted to this order on Dec 13, so they agree with the thesis. Only *Symmetry* itself still writes `q · p`. **Rule when reading Symmetry: reverse every concatenation.** Backup of the old versions: `D:\projects\ta\.backup-before-hott-convention\`.

**To do (you write this; agents don't touch the thesis):**
- [ ] Remark in §2.8, after Def 2.8.2 (concatenation): `p · q` = first p, then q, as in the HoTT book; *Symmetry* writes `q · p`, so formulas cited from it are reversed. Consequences worth naming: transport reverses order, `trp(p·q) = trp(q) ∘ trp(p)`; G-sets are right actions; `Uρ(g) = (x ↦ g⁻¹ · x)`.

Moved elsewhere: the fiber convention → "Bab 3: contractibility, fibers, …"; the pointed-map convention → "Bab 3: fix pointed types …"; the Agda sentence → "Agda formalization section/appendix".

**Edits an agent made in main.typ on Dec 13 (review; revert if you prefer your own wording):**
- Lemma 2.8.3 items 3–4: changed to `p · p⁻¹ = refl_x` and `p⁻¹ · p = refl_y` (they were swapped).
- Pointed-map composition (~l.636): `g_pt bullet g_div(f_pt)` → `g_pt dot ap_(g_div)(f_pt)`.

**Translation table (Symmetry → thesis = roadmap = Agda):**
| Result | Symmetry | Thesis (HoTT order) |
|---|---|---|
| Transport in `x ↦ f(x) = g(x)` (2.14.3) | `ap_g(e)·i·ap_f(e)⁻¹` | `ap_f(e)⁻¹ · i · ap_g(e)` |
| …in `z ↦ (a = z)` | `e·i` | `i · e` |
| …in `z ↦ (z = a)` | `i·e⁻¹` | `e⁻¹ · i` |
| …in `z ↦ (a = h(z))` | `ap_h(e)·i` | `i · ap_h(e)` |
| Paths in a fiber (2.17.7) | `ap_f⁻¹(p'·p⁻¹)` | `ap_f⁻¹(p⁻¹ · p')` |
| Paths of pointed maps (2.21.8) | `h(pt)·f_pt = g_pt` | `f_pt · h(pt) = g_pt` |
| `Uf = Ω Bf` (4.4.3) | `f_pt⁻¹·ap_f(g)·f_pt` | `f_pt · ap_f(g) · f_pt⁻¹` |
| Transport in `P_-(x)` along q (Rem 5.5.5) | `p ↦ p·q⁻¹` | `p ↦ q⁻¹ · p` |
| Yoneda (5.5.6) | `f_x(p) = p·f_y(refl)` | `f_x(p) = f_y(refl_y) · p` |
| `idtoeqv` of concatenation | `idtoeqv(q·p) = idtoeqv(q)∘idtoeqv(p)` | `idtoeqv(p · q) = idtoeqv(q) ∘ idtoeqv(p)` |
| `Uρ(g)` (after Rem 5.6.2) | `x ↦ x·g⁻¹` | `x ↦ g⁻¹ · x` (**left** mult. by inverse) |

⚠️ G-sets become **right** actions (`x ⋆ (g·h) = (x ⋆ g) ⋆ h`). Concatenation in `UΣ_S` is diagrammatic composition, so ρ is still a homomorphism. Ex 5.6.4: Im(Uρ) = permutations with `π(q·r) = π(q)·r` (commuting with *right* multiplication).

Project: [[Tugas Akhir — Teori Grup dalam HoTT|Tugas Akhir — Teori Grup dalam HoTT]]