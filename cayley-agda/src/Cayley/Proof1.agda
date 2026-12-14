{-# OPTIONS --without-K --exact-split #-}

-- Proof 1 of Cayley's theorem (the book's proof of Theorem 5.6.1), via torsors.

open import Foundations.Base
open import Groups.Group

module Cayley.Proof1 (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation
open import Foundations.Injections
open import Foundations.Pointed
open import Foundations.SetUniverse
open import Groups.Torsor G
open import Cayley.Rho G

private
  BG = B G
  pt = sh G

-- Step 2: evaluation at the shape, and the factorisation  Bρ = ev ∘ P_
ev : Torsor → Set⟨ UGset ⟩
ev (X , t) = X pt , ∥∥-map (λ p → happly p pt) t

factor : (z : BG) → Bρ z ≡ ev (PT z)
factor z = Σ≡Prop (λ _ → ∥∥-isProp) refl

module _ (S : Set⟨ UGset ⟩) where

  private
    S₀ = fst S

  -- Step 3: move to ev, using that P_ is an equivalence (Theorem 5.5.7)
  step3 : fiber Bρ S ≃ fiber ev S
  step3 = fiber-precomp PT BG≃Torsor ev S ≃∘ fiber-~ factor S

  -- Step 4: embed into pointed maps BG →∗ (Set, S₀)
  step4 : fiber ev S ≃ (Σ[ φ ∈ ((BG , pt) →∗ (hSet , S₀)) ] ∥ P pt ≡ fst φ ∥)
  step4 = qinv→≃ (λ { ((X , t) , φ) → (X , φ) , t }) (λ { ((X , φ) , t) → (X , t) , φ })
                  (λ _ → refl) (λ _ → refl)
        ≃∘ Σ-cong (λ T → Set⟨⟩-path≃)

  -- Steps 5, 6: pointed maps form a set (Lemma 4.4.12), so does the subtype
  fiber-isSet : isSet (fiber Bρ S)
  fiber-isSet = isSet-≃ (step4 ≃∘ step3)
    (isSet-subtype (isSet-→∗ (conn G) isGrpd-hSet) (λ _ → ∥∥-isProp))

-- Theorem 5.6.1 (Cayley): ρ_G is a monomorphism
cayley₁ : isMono {G = G} {H = Σ-UG} ρ
cayley₁ = setBundle→mono {G = G} {H = Σ-UG} ρ fiber-isSet
