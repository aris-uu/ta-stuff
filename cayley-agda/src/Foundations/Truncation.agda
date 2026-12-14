{-# OPTIONS --without-K --exact-split #-}

-- Propositional truncation as a postulated higher inductive type, and
-- connectedness (Definitions 2.16.1, 2.16.8, Exercise 2.16.9).

module Foundations.Truncation where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.HLevels

private variable
  A B : Universe ℓ

------------------------------------------------------------------------
-- The HIT ∥ A ∥: a point constructor ∣_∣, a path constructor making it a
-- proposition, and the recursion principle into propositions.
-- (Its β-rule holds propositionally automatically, since B is a proposition.)

postulate
  ∥_∥       : Universe ℓ → Universe ℓ
  ∣_∣       : A → ∥ A ∥
  ∥∥-isProp : isProp ∥ A ∥
  ∥∥-rec    : isProp B → (A → B) → ∥ A ∥ → B

-- dependent elimination into families of propositions
∥∥-elim : {P : ∥ A ∥ → Universe ℓ'} → ((t : ∥ A ∥) → isProp (P t))
        → ((a : A) → P ∣ a ∣) → (t : ∥ A ∥) → P t
∥∥-elim {P = P} PP h t = ∥∥-rec (PP t) (λ a → trp P (∥∥-isProp ∣ a ∣ t) (h a)) t

∥∥-map : (A → B) → ∥ A ∥ → ∥ B ∥
∥∥-map f = ∥∥-rec ∥∥-isProp (λ a → ∣ f a ∣)

∥∥-rec2 : {C : Universe ℓ''} → isProp C → (A → B → C) → ∥ A ∥ → ∥ B ∥ → C
∥∥-rec2 PC f s t = ∥∥-rec PC (λ a → ∥∥-rec PC (f a) t) s

------------------------------------------------------------------------
-- Connectedness

isConnected : Universe ℓ → Universe ℓ
isConnected A = ∥ A ∥ × ((x y : A) → ∥ x ≡ y ∥)

isProp-isConnected : isProp (isConnected A)
isProp-isConnected = isProp-Σ ∥∥-isProp λ _ → isProp-Π λ x → isProp-Π λ y → ∥∥-isProp

-- a pointed type is connected as soon as every point is merely equal to the base point
pointed-connected : (a : A) → ((x : A) → ∥ a ≡ x ∥) → isConnected A
pointed-connected a c = ∣ a ∣ , λ x y → ∥∥-rec2 ∥∥-isProp (λ p q → ∣ p ⁻¹ · q ∣) (c x) (c y)

-- Exercise 2.16.9: connected induction (only for families of propositions!)
conn-ind : (a : A) → isConnected A → (P : A → Universe ℓ')
         → ((x : A) → isProp (P x)) → P a → (x : A) → P x
conn-ind a c P PP u x = ∥∥-rec (PP x) (λ p → trp P p u) (snd c a x)

conn-ind2 : (a : A) → isConnected A → (P : A → A → Universe ℓ')
          → ((x y : A) → isProp (P x y)) → P a a → (x y : A) → P x y
conn-ind2 a c P PP u =
  conn-ind a c (λ x → ∀ y → P x y) (λ x → isProp-Π (PP x))
    (conn-ind a c (P a) (PP a) u)
