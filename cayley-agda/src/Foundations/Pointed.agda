{-# OPTIONS --without-K --exact-split #-}

-- Pointed types and pointed maps (Definition 2.21.1, Construction 2.21.8),
-- and Lemma 4.4.12 (with footnote 20).

module Foundations.Pointed where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation

Type∗ : (ℓ : Level) → Universe (lsuc ℓ)
Type∗ ℓ = Σ[ A ∈ Universe ℓ ] A

-- NB: the pointing path goes *into* the value, as in the book.
infixr 0 _→∗_
_→∗_ : Type∗ ℓ → Type∗ ℓ' → Universe (ℓ ⊔ ℓ')
(A , a) →∗ (B , b) = Σ[ f ∈ (A → B) ] (b ≡ f a)

------------------------------------------------------------------------
-- Construction 2.21.8: paths between pointed maps

module _ {A : Universe ℓ} {a : A} {B : Universe ℓ'} {b : B} where

  private
    trp-ev : {f₀ g₀ : A → B} (e : f₀ ≡ g₀) (f₁ : b ≡ f₀ a)
           → trp (λ k → b ≡ k a) e f₁ ≡ f₁ · happly e a
    trp-ev refl f₁ = ·-runit f₁ ⁻¹

  ptd-paths≃ : (f g : (A , a) →∗ (B , b))
             → (f ≡ g) ≃ (Σ[ h ∈ fst f ~ fst g ] (snd f · h a ≡ snd g))
  ptd-paths≃ (f₀ , f₁) (g₀ , g₁) =
        Σ-reindex happly funext-axiom (λ h → f₁ · h a ≡ g₁)
    ≃∘ Σ-cong (λ e → pre-≃ (trp-ev e f₁))
    ≃∘ Σ-path≃

  -- Lemma 4.4.12: pointed maps from a connected type into a groupoid form a set
  isSet-→∗ : isConnected A → isGrpd B → isSet ((A , a) →∗ (B , b))
  isSet-→∗ cA GB f g = isProp-≃ (ptd-paths≃ f g) P
    where
      f₁ = snd f
      g₁ = snd g
      P : isProp (Σ[ h ∈ fst f ~ fst g ] (f₁ · h a ≡ g₁))
      P (h , α) (j , β) = Σ-path h≡j (GB b (fst g a) _ _ _ β)
        where
          base : h a ≡ j a
          base = move-l (h a) f₁ g₁ α · move-l (j a) f₁ g₁ β ⁻¹
          h≡j : h ≡ j
          h≡j = funext (conn-ind a cA (λ x → h x ≡ j x) (λ x → GB _ _ (h x) (j x)) base)
