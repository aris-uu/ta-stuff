{-# OPTIONS --without-K --exact-split #-}

-- Proof 3 of Cayley's theorem: the direct computation.
-- Uρ(g) = Uρ(g') gives  g⁻¹ · x = g'⁻¹ · x  for all x; take x :≡ refl.

open import Foundations.Base
open import Groups.Group

module Cayley.Proof3 (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Injections
open import Cayley.Rho G

cayley₃ : isMono {G = G} {H = Σ-UG} ρ
cayley₃ = inj-sets← Uρ (isSet-U Σ-UG) λ {g} {g'} r →
  let e : g ⁻¹ ≡ g' ⁻¹
      e = ·-runit (g ⁻¹) ⁻¹ · Uρ-formula g refl ⁻¹ · ap (λ ω → toPerm ω refl) r
        · Uρ-formula g' refl · ·-runit (g' ⁻¹)
  in ⁻¹-invol g ⁻¹ · ap _⁻¹ e · ⁻¹-invol g'
