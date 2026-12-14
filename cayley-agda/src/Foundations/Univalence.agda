{-# OPTIONS --without-K --exact-split #-}

-- Function extensionality (Principle 2.9.18) and univalence (Principle 2.13.2),
-- both postulated as axioms.

module Foundations.Univalence where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv

private variable
  A B : Universe ℓ
  x y : A

------------------------------------------------------------------------
-- Function extensionality

happly : {B : A → Universe ℓ'} {f g : (a : A) → B a} → f ≡ g → f ~ g
happly refl a = refl

postulate
  funext-axiom : {A : Universe ℓ} {B : A → Universe ℓ'} {f g : (a : A) → B a}
               → isEquiv (happly {f = f} {g = g})

funext : {B : A → Universe ℓ'} {f g : (a : A) → B a} → f ~ g → f ≡ g
funext = inv funext-axiom

happly-funext : {B : A → Universe ℓ'} {f g : (a : A) → B a} (h : f ~ g) → happly (funext h) ≡ h
happly-funext = sec funext-axiom

funext-happly : {B : A → Universe ℓ'} {f g : (a : A) → B a} (p : f ≡ g) → funext (happly p) ≡ p
funext-happly = ret funext-axiom

------------------------------------------------------------------------
-- Univalence (for the base universe Type; this is the only universe whose
-- identity types we need to compute)

coe : A ≡ B → A → B
coe = trp id

idtoeqv : {X Y : Universe ℓ} → X ≡ Y → X ≃ Y
idtoeqv {X = X} refl = idEquiv X

postulate
  univalence : {X Y : Type} → isEquiv (idtoeqv {X = X} {Y = Y})

ua : {X Y : Type} → X ≃ Y → X ≡ Y
ua = inv univalence

idtoeqv-ua : {X Y : Type} (e : X ≃ Y) → idtoeqv (ua e) ≡ e
idtoeqv-ua = sec univalence

------------------------------------------------------------------------
-- Lemma: idtoeqv of ap is transport; idtoeqv turns p · q into (idtoeqv q) ∘ (idtoeqv p)

idtoeqv-coe : {X Y : Universe ℓ} (p : X ≡ Y) → fst (idtoeqv p) ≡ coe p
idtoeqv-coe refl = refl

coe-ap : (X : A → Universe ℓ') (q : x ≡ y) (u : X x) → coe (ap X q) u ≡ trp X q u
coe-ap X refl u = refl

coe-· : {X Y Z : Universe ℓ} (q : Y ≡ Z) (p : X ≡ Y) (u : X) → coe (p · q) u ≡ coe q (coe p u)
coe-· q refl u = refl

------------------------------------------------------------------------
-- A fiberwise family of equivalences gives an equivalence of Π-types

Π-≃ : {P : A → Universe ℓ'} {Q : A → Universe ℓ''}
    → ((a : A) → P a ≃ Q a) → ((a : A) → P a) ≃ ((a : A) → Q a)
Π-≃ e = qinv→≃ (λ h a → fst (e a) (h a)) (λ k a → inv≃ (e a) (k a))
  (λ h → funext λ a → ret≃ (e a) (h a))
  (λ k → funext λ a → sec≃ (e a) (k a))
