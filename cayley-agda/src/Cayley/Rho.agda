{-# OPTIONS --without-K --exact-split #-}

-- The regular representation ρ_G : Hom(G, Σ_UG)   (opening of §5.6)
-- and the formula  Uρ_G(g) = (x ↦ g⁻¹ · x)   (after Remark 5.6.2; x ↦ x · g⁻¹ in the book's order).

open import Foundations.Base
open import Groups.Group

module Cayley.Rho (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation
open import Foundations.SetUniverse

private
  BG = B G
  pt = sh G

-- UG as a set
UGset : hSet
UGset = (pt ≡ pt) , isSet-U G

Σ-UG : Group (lsuc lzero)
Σ-UG = Sym UGset

-- B ρ_G (z) :≡ P_z(sh_G) ≡ (z ≡ sh_G)
P-sh : BG → hSet
P-sh z = (z ≡ pt) , grpd G z pt

ρ-trunc : (z : BG) → ∥ UGset ≡ P-sh z ∥
ρ-trunc z = ∥∥-map (ap P-sh) (snd (conn G) pt z)

Bρ : BG → Set⟨ UGset ⟩
Bρ z = P-sh z , ρ-trunc z

-- B ρ_G (sh_G) and the base point have the same underlying set
ρ-pt : Set⟨⟩-pt UGset ≡ Bρ pt
ρ-pt = Σ≡Prop (λ _ → ∥∥-isProp) refl

ρ : Hom G Σ-UG
ρ = Bρ , ρ-pt

Uρ : U G → U Σ-UG
Uρ = UHom {G = G} {H = Σ-UG} ρ

------------------------------------------------------------------------
-- What ρ does to a symmetry

private
  k : Set⟨ UGset ⟩ → Type
  k T = fst (fst T)

  ap-k-ρ-pt : ap k ρ-pt ≡ refl
  ap-k-ρ-pt = ap-∘ fst fst ρ-pt · ap (ap fst) (sec≃ (Σ≡Prop≃ (λ _ → ∥∥-isProp)) refl)

  -- on underlying types, Uρ(g) is ap_{z ↦ (z ≡ sh)}(g)
  ap-k-Uρ : (g : U G) → ap k (Uρ g) ≡ ap (λ z → z ≡ pt) g
  ap-k-Uρ g = ap-conj k ρ-pt (ap Bρ g) · ap (conj (ap k ρ-pt)) (ap-∘ k Bρ g ⁻¹)
            · ap (λ r → conj r (ap (k ∘ Bρ) g)) ap-k-ρ-pt · ·-runit _

Uρ-formula : (g x : U G) → toPerm {UGset} (Uρ g) x ≡ g ⁻¹ · x
Uρ-formula g x =
    happly (idtoeqv-coe (ap fst (ap fst (Uρ g)))) x
  · ap (λ q → coe q x) (ap-∘ fst fst (Uρ g) ⁻¹ · ap-k-Uρ g)
  · coe-ap (λ z → z ≡ pt) g x
  · trp-to pt g x
