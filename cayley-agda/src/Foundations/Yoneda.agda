{-# OPTIONS --without-K --exact-split #-}

-- The type-theoretic Yoneda lemma (Exercise 3.5.4).

module Foundations.Yoneda where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence

module _ {A : Universe ℓ} (a : A) (B : A → Universe ℓ') where

  ev-refl : ((x : A) → a ≡ x → B x) → B a
  ev-refl φ = φ a refl

  yo : B a → (x : A) → a ≡ x → B x
  yo u x p = trp B p u

  -- evaluation at refl is an equivalence, with inverse u ↦ (x, p ↦ trp B p u)
  ev-refl-isEquiv : isEquiv ev-refl
  ev-refl-isEquiv = qinv→isEquiv yo
    (λ φ → funext λ x → funext λ p → natural φ p)
    (λ u → refl)
    where
      natural : (φ : (x : A) → a ≡ x → B x) {x : A} (p : a ≡ x) → trp B p (φ a refl) ≡ φ x p
      natural φ refl = refl
