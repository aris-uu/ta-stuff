{-# OPTIONS --without-K --exact-split #-}

-- Basic type formers, built from scratch (only Agda.Primitive is imported).
--
-- Universes.  Everything happens in `Type` (= Type₀) and `Type₁`.
-- Type₁ is needed only because the universe of sets (and hence the
-- classifying type of a permutation group Σ_S) lives one level up.
-- Generic lemmas therefore take a level, but they are only ever used
-- at level 0 and 1.

module Foundations.Base where

open import Agda.Primitive public
  using (Level; lzero; lsuc; _⊔_)
  renaming (Set to Universe)

Type : Universe (lsuc lzero)
Type = Universe lzero

Type₁ : Universe (lsuc (lsuc lzero))
Type₁ = Universe (lsuc lzero)

variable
  ℓ ℓ' ℓ'' : Level

------------------------------------------------------------------------
-- Identity types (book: §2.5)

infix 4 _≡_

data _≡_ {A : Universe ℓ} (x : A) : A → Universe ℓ where
  refl : x ≡ x

------------------------------------------------------------------------
-- Σ-types and products

record Σ (A : Universe ℓ) (B : A → Universe ℓ') : Universe (ℓ ⊔ ℓ') where
  constructor _,_
  field
    fst : A
    snd : B fst
open Σ public

infixr 4 _,_

Σ-syntax : (A : Universe ℓ) → (A → Universe ℓ') → Universe (ℓ ⊔ ℓ')
Σ-syntax = Σ
syntax Σ-syntax A (λ x → B) = Σ[ x ∈ A ] B
infix 2 Σ-syntax

infixr 5 _×_
_×_ : Universe ℓ → Universe ℓ' → Universe (ℓ ⊔ ℓ')
A × B = Σ A (λ _ → B)

record ⊤ : Type where
  constructor tt

------------------------------------------------------------------------
-- Functions

id : {A : Universe ℓ} → A → A
id x = x

infixr 9 _∘_
_∘_ : {A : Universe ℓ} {B : Universe ℓ'} {C : Universe ℓ''}
    → (B → C) → (A → B) → A → C
(g ∘ f) x = g (f x)

-- logical equivalence
infix 2 _↔_
_↔_ : Universe ℓ → Universe ℓ' → Universe (ℓ ⊔ ℓ')
A ↔ B = (A → B) × (B → A)
