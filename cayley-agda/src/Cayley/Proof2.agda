{-# OPTIONS --without-K --exact-split #-}

-- Proof 2 of Cayley's theorem (Remark 5.6.2): compute the fibers of Bρ directly.
-- Avoids torsors and the Yoneda lemma.

open import Foundations.Base
open import Groups.Group

module Cayley.Proof2 (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation
open import Foundations.Injections
open import Foundations.SetUniverse
open import Cayley.Rho G

private
  BG = B G
  pt = sh G
  B' : BG → Type
  B' z = z ≡ pt

-- Step 3–5: for any type A, the type  Σ z, (A ≡ (z ≡ sh))  is a set
module _ (A : Type) where

  F : Type₁
  F = Σ[ z ∈ BG ] (A ≡ B' z)

  private
    -- at z₁ ≡ sh the path p is determined:  p = (φ₂(φ₁⁻¹(refl)))⁻¹
    determined : (φ₁ : A ≡ B' pt) (z₂ : BG) (φ₂ : A ≡ B' z₂) (p : pt ≡ z₂)
               → trp (λ z → A ≡ B' z) p φ₁ ≡ φ₂
               → p ≡ coe φ₂ (coe (φ₁ ⁻¹) refl) ⁻¹
    determined φ₁ z₂ φ₂ p α =
      let r = coe (φ₁ ⁻¹) refl
          α̃ : φ₁ · ap B' p ≡ φ₂
          α̃ = trp-from-ap A B' p φ₁ ⁻¹ · α
          e : p ⁻¹ ≡ coe φ₂ r
          e = ·-runit (p ⁻¹) ⁻¹
            · trp-to pt p refl ⁻¹
            · coe-ap B' p refl ⁻¹
            · ap (coe (ap B' p)) (trp-⁻¹-l id φ₁ refl ⁻¹)
            · coe-· (ap B' p) φ₁ r ⁻¹
            · ap (λ ψ → coe ψ r) α̃
      in ⁻¹-invol p ⁻¹ · ap _⁻¹ e

    base : (φ₁ : A ≡ B' pt) (w : F) → isProp ((pt , φ₁) ≡ w)
    base φ₁ (z₂ , φ₂) = isProp-≃ Σ-path≃ λ { (p , α) (p' , α') →
      let q : p ≡ p'
          q = determined φ₁ z₂ φ₂ p α · determined φ₁ z₂ φ₂ p' α' ⁻¹
      in Σ-path q (isSet-path-of-sets (grpd G z₂ pt) _ _ _ α') }

  -- Step 4: by connected induction we may assume z₁ ≡ sh
  F-isSet : isSet F
  F-isSet (z₁ , φ₁) w =
    conn-ind pt (conn G) (λ z₁ → (φ₁ : A ≡ B' z₁) (w : F) → isProp ((z₁ , φ₁) ≡ w))
      (λ z₁ → isProp-Π λ _ → isProp-Π λ _ → isProp-isProp) base z₁ φ₁ w

-- Step 2: the fiber of Bρ over S ≡ (S₀, s) is  Σ z, (S₀ ≡ (z ≡ sh))
fiber≃ : (S : Set⟨ UGset ⟩) → fiber Bρ S ≃ F (fst (fst S))
fiber≃ S = Σ-cong λ z → hSet-path≃ ≃∘ Set⟨⟩-path≃

cayley₂ : isMono {G = G} {H = Σ-UG} ρ
cayley₂ = setBundle→mono {G = G} {H = Σ-UG} ρ
  λ S → isSet-≃ (fiber≃ S) (F-isSet (fst (fst S)))
