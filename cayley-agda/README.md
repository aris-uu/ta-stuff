# Cayley's theorem in HoTT — Agda formalization

This is a formalization of *Symmetry*, Theorem 5.6.1, following `../cayley_theorem_roadmap.tex`.

- Checked with **Agda 2.8.0**, using `--without-K --exact-split`. There is no cubical mode.
- No library is used. Not even the standard library, which isn't installed here. Everything is built from `Agda.Primitive`.
- The library file `cayley-agda.agda-lib` has no dependencies, so your default `agda-base` library is not used.

```bash
./check.sh
```

`./check.sh` typechecks `src/Everything.agda`. It switches the Windows code page to UTF-8 first. You can also pass a single file, e.g. `./check.sh Cayley/Proof2.agda`.

## Axioms (the only postulates)

| Postulate | Where | Meaning |
|---|---|---|
| `funext-axiom` | `Foundations/Univalence` | `happly` is an equivalence (Principle 2.9.18) |
| `univalence` | `Foundations/Univalence` | `idtoeqv` is an equivalence for `Type` (Principle 2.13.2) |
| `∥_∥`, `∣_∣`, `∥∥-isProp`, `∥∥-rec` | `Foundations/Truncation` | propositional truncation as a HIT |

## Conventions

- **Path composition runs left to right, as in the HoTT book** (*not* as in *Symmetry*). For `p : x ≡ y` and `q : y ≡ z`, `p · q : x ≡ z` ("first `p`, then `q`"); `_·_` is `infixl 30`. Every formula from *Symmetry* appears here with its concatenations reversed, e.g. `Uρ(g) = (x ↦ g⁻¹ · x)` and transport in `λ z → a ≡ z` is `i ↦ i · e`. Transport and `idtoeqv` reverse the order: `trp P (p · q) ≡ trp P q ∘ trp P p`.
- **Lemma names follow the side on which the path sits:** `·-lunit : refl · p ≡ p`, `·-runit : p · refl ≡ p`, `·-linv : p⁻¹ · p ≡ refl`, `·-rinv : p · p⁻¹ ≡ refl`, `ap-l r : p ≡ q → r · p ≡ r · q`, `ap-r r : p ≡ q → p · r ≡ q · r`, `cancel-l`, `cancel-r`, `move-l : p · q ≡ r → q ≡ p⁻¹ · r`, `move-l⁻` (the old right-to-left names `move-r`, `move-r⁻` are gone).
- **Fibers point into the value:** `fiber f b = Σ a , (b ≡ f a)`.
- **Pointed maps** `(A , a) →∗ (B , b)` are pairs `(f , b ≡ f a)`.
- **Universes.** Only `Type` (= Type₀) and `Type₁` are used. A level parameter appears only where it is unavoidable. `hSet`, and so `BΣ_S = Set⟨ S ⟩`, live in `Type₁`, so `Group ℓ` and the generic lemmas take a level. Univalence is postulated only for `Type`.

## Roadmap → Agda

| Roadmap | Agda |
|---|---|
| path algebra, `ap`, transport (Def 2.5.x, 2.6.1) | `Foundations/Paths` |
| transport in identity families (Constr 2.14.3) | `trp-paths`, `trp-from`, `trp-to`, `trp-from-ap` |
| naturality of fiberwise maps | `trp-natural` |
| qinv ⇒ equivalence (Constr 2.9.9) | `qinv→isEquiv` (half-adjoint proof) |
| paths in Σ (Lemma 2.10.3) | `Σ-path≃` |
| contraction (Lemma 2.9.10) | `singl-isContr`, `contract-singl` |
| reindexing fibers (Ex 2.9.12) | `Σ-reindex`, `fiber-precomp`, `fiber-postcomp` |
| `idtoeqv` of `ap` is transport | `idtoeqv-coe`, `coe-ap`, `coe-·` |
| levels, closure, subtypes (§2.15, Lemma 2.20.4, Cor 2.20.12) | `Foundations/HLevels` (`Σ≡Prop≃`, `isSet-subtype`, `isGrpd-subtype`, …) |
| connected induction (Ex 2.16.9) | `conn-ind`, `conn-ind2` |
| Constr 2.17.7 | `fiber-paths≃` |
| Lemma 2.17.8 + footnote | `inj→ap-isEquiv`, `ap-isEquiv→isInjection`, `inj-sets→`, `inj-sets←` |
| Cor 2.17.9 (1), (2) for n = 0 | `ap-fibers-prop→setBundle`, `setBundle→ap-fibers-prop`, `conn-ap-fibers-prop→setBundle` |
| Cor 2.17.9 (4) | `conn-equiv` |
| `Set` is a groupoid (Lemma 2.22.1) | `isSet-path-of-sets`, `isGrpd-hSet` |
| paths of pointed maps (Constr 2.21.8) | `ptd-paths≃` |
| Lemma 4.4.12 + fn 20 | `isSet-→∗` |
| groups, `UG`, `Hom`, `Uf` (Ch. 4) | `Groups/Group`: `Group`, `U`, `Hom`, `UHom` |
| Lemma 4.4.6 | `UHom-refl`, `UHom-⁻¹`, `UHom-·` |
| mono ⇔ set bundle | `setBundle→mono`, `mono→setBundle` |
| Σ_S, `UΣ_S ≃ (S ≃ S)` | `Sym`, `UΣ≃`, `toPerm`, `toPerm-·` |
| G-sets, `P_y`, Rem 5.5.5 | `Groups/Torsor`: `GSet`, `P`, `P-trp` |
| `Torsor_G` is a connected groupoid | `isGrpd-Torsor`, `isConnected-Torsor`, `PT` |
| Lemma 5.5.6 (Yoneda) | `yoneda` (inverse `Q`, extensionality `comp-ext`) |
| TT Yoneda (Ex 3.5.4) | `Foundations/Yoneda`: `ev-refl-isEquiv` |
| Lemma 5.5.6, second proof | `Groups/YonedaAlt`: `yoneda'` (chain `E≃ : (P_y ≡ P_z) ≃ (z ≡ y)`, `E-ap`, `lemma2`, `ι-isEquiv`) |
| Thm 5.5.7 | `BG≃Torsor` |
| ρ_G well defined | `Cayley/Rho`: `Bρ`, `ρ` |
| `Uρ(g) = (x ↦ g⁻¹ · x)` | `Uρ-formula` |
| **Thm 5.6.1**, proof 1 (torsors) | `Cayley/Proof1`: `cayley₁` |
| proof 2 (Rem 5.6.2) | `Cayley/Proof2`: `cayley₂` |
| proof 3 (direct) | `Cayley/Proof3`: `cayley₃` |
| classical reading, part 3 | `Cayley/Classical`: `Im`, `isSet-Im`, `Im-id`, `Im-·`, `Im-⁻¹`, `Im-formula`, `cores-isEquiv`, `cores-·` |

The main statement is in `src/Cayley.agda`:

```agda
cayley : (G : Group lzero) → isMono {G = G} {H = Σ-UG G} (ρ G)
```

## Small deviations from the roadmap

- `Bρ(sh)` and the base point of `Set_(UG)` are equal, but not definitionally: their truncation components differ. So `ρ` is pointed by `ρ-pt = Σ≡Prop _ refl`, not by `refl`. `Uρ-formula` shows this pointing path disappears on underlying types.
- Proof 2 shows that `Σ z , (A ≡ (z ≡ sh))` is a set for *any* type `A`. It works with type paths and `coe` rather than equivalences. Univalence is needed only to know that `A ≡ (z ≡ sh)` is a set.
- The Yoneda lemma uses the components `comp f x = trp (λ H → fst (H x)) f`. The family-paths lemma is used only in the form it needs: `comp-ext`, i.e. two paths of G-sets with equal components are equal.
