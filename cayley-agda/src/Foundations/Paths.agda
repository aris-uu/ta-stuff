{-# OPTIONS --without-K --exact-split #-}

-- Path algebra, ap, transport (book §2.5, §2.6, §2.14).
--
-- CONVENTION (as in the HoTT book, *not* as in Symmetry): composition is
-- written left to right (diagrammatic order).
-- For p : x ≡ y and q : y ≡ z we write  p · q : x ≡ z  ("first p, then q").

module Foundations.Paths where

open import Foundations.Base

private variable
  A B C : Universe ℓ
  x y z w : A

------------------------------------------------------------------------
-- Inverse and composition (Definitions 2.5.1, 2.5.2)

infix  40 _⁻¹
infixl 30 _·_

_⁻¹ : x ≡ y → y ≡ x
refl ⁻¹ = refl

_·_ : x ≡ y → y ≡ z → x ≡ z
refl · q = q

------------------------------------------------------------------------
-- Equational reasoning.  `x ≡⟨ p ⟩ q` is  p · q.

infixr 2 _≡⟨_⟩_ _≡⟨⟩_
infix  3 _∎

_≡⟨_⟩_ : (x : A) → x ≡ y → y ≡ z → x ≡ z
_ ≡⟨ p ⟩ q = p · q

_≡⟨⟩_ : (x : A) → x ≡ y → x ≡ y
_ ≡⟨⟩ p = p

_∎ : (x : A) → x ≡ x
_ ∎ = refl

------------------------------------------------------------------------
-- Groupoid laws (Exercise 2.5.3)

·-lunit : (p : x ≡ y) → refl · p ≡ p
·-lunit p = refl

·-runit : (p : x ≡ y) → p · refl ≡ p
·-runit refl = refl

·-assoc : (r : z ≡ w) (q : y ≡ z) (p : x ≡ y) → p · (q · r) ≡ (p · q) · r
·-assoc r q refl = refl

·-rinv : (p : x ≡ y) → p · p ⁻¹ ≡ refl
·-rinv refl = refl

·-linv : (p : x ≡ y) → p ⁻¹ · p ≡ refl
·-linv refl = refl

⁻¹-invol : (p : x ≡ y) → (p ⁻¹) ⁻¹ ≡ p
⁻¹-invol refl = refl

·-⁻¹ : (q : y ≡ z) (p : x ≡ y) → (p · q) ⁻¹ ≡ q ⁻¹ · p ⁻¹
·-⁻¹ refl refl = refl

-- whiskering
ap-r : (r : y ≡ z) {p q : x ≡ y} → p ≡ q → p · r ≡ q · r
ap-r r refl = refl

ap-l : {p q : y ≡ z} (r : x ≡ y) → p ≡ q → r · p ≡ r · q
ap-l r refl = refl

-- cancellation
cancel-r : (r : y ≡ z) {p q : x ≡ y} → p · r ≡ q · r → p ≡ q
cancel-r refl {p} {q} e = ·-runit p ⁻¹ · e · ·-runit q

cancel-l : {p q : y ≡ z} (r : x ≡ y) → r · p ≡ r · q → p ≡ q
cancel-l refl e = e

-- moving a path to the other side:  p · q ≡ r  ↔  q ≡ p⁻¹ · r
move-l : (q : y ≡ z) (p : x ≡ y) (r : x ≡ z) → p · q ≡ r → q ≡ p ⁻¹ · r
move-l q refl r e = e

move-l⁻ : (q : y ≡ z) (p : x ≡ y) (r : x ≡ z) → q ≡ p ⁻¹ · r → p · q ≡ r
move-l⁻ q refl r e = e

------------------------------------------------------------------------
-- ap (Definition 2.6.1) and its functoriality

ap : (f : A → B) → x ≡ y → f x ≡ f y
ap f refl = refl

ap-· : (f : A → B) (q : y ≡ z) (p : x ≡ y) → ap f (p · q) ≡ ap f p · ap f q
ap-· f q refl = refl

ap-⁻¹ : (f : A → B) (p : x ≡ y) → ap f (p ⁻¹) ≡ (ap f p) ⁻¹
ap-⁻¹ f refl = refl

ap-id : (p : x ≡ y) → ap id p ≡ p
ap-id refl = refl

ap-∘ : (g : B → C) (f : A → B) (p : x ≡ y) → ap (g ∘ f) p ≡ ap g (ap f p)
ap-∘ g f refl = refl

ap-const : (c : B) (p : x ≡ y) → ap (λ _ → c) p ≡ refl
ap-const c refl = refl

------------------------------------------------------------------------
-- Transport (Definition 2.5.4) and dependent ap

trp : (P : A → Universe ℓ') → x ≡ y → P x → P y
trp P refl u = u

apd : {P : A → Universe ℓ'} (f : (a : A) → P a) (p : x ≡ y) → trp P p (f x) ≡ f y
apd f refl = refl

trp-· : (P : A → Universe ℓ') (q : y ≡ z) (p : x ≡ y) (u : P x)
      → trp P (p · q) u ≡ trp P q (trp P p u)
trp-· P q refl u = refl

trp-ap : (P : B → Universe ℓ'') (f : A → B) (p : x ≡ y) (u : P (f x))
       → trp (P ∘ f) p u ≡ trp P (ap f p) u
trp-ap P f refl u = refl

trp-⁻¹-l : (P : A → Universe ℓ') (p : x ≡ y) (u : P y) → trp P p (trp P (p ⁻¹) u) ≡ u
trp-⁻¹-l P refl u = refl

trp-⁻¹-r : (P : A → Universe ℓ') (p : x ≡ y) (u : P x) → trp P (p ⁻¹) (trp P p u) ≡ u
trp-⁻¹-r P refl u = refl

trp-const : (p : x ≡ y) (u : B) → trp (λ _ → B) p u ≡ u
trp-const refl u = refl

------------------------------------------------------------------------
-- Transport in identity families (Construction 2.14.3, Exercise 2.14.4)

trp-paths : (f g : A → B) (e : x ≡ y) (i : f x ≡ g x)
          → trp (λ a → f a ≡ g a) e i ≡ (ap f e) ⁻¹ · i · ap g e
trp-paths f g refl i = ·-runit i ⁻¹

trp-from : (a : A) (e : x ≡ y) (i : a ≡ x) → trp (λ z → a ≡ z) e i ≡ i · e
trp-from a refl i = ·-runit i ⁻¹

trp-to : (a : A) (e : x ≡ y) (i : x ≡ a) → trp (λ z → z ≡ a) e i ≡ e ⁻¹ · i
trp-to a refl i = refl

trp-from-ap : (a : B) (h : A → B) (e : x ≡ y) (i : a ≡ h x)
            → trp (λ z → a ≡ h z) e i ≡ i · ap h e
trp-from-ap a h refl i = ·-runit i ⁻¹

------------------------------------------------------------------------
-- Transport commutes with fiberwise maps (naturality)

trp-natural : (P : A → Universe ℓ') (Q : A → Universe ℓ'')
              (h : (a : A) → P a → Q a) (e : x ≡ y) (u : P x)
            → trp Q e (h x u) ≡ h y (trp P e u)
trp-natural P Q h refl u = refl

------------------------------------------------------------------------
-- Homotopies and their naturality

infix 4 _~_
_~_ : {P : A → Universe ℓ'} → ((a : A) → P a) → ((a : A) → P a) → Universe _
f ~ g = ∀ a → f a ≡ g a

-- for H : f ~ g and p : x ≡ y :  ap f p · H y ≡ H x · ap g p
~-natural : {f g : A → B} (H : f ~ g) (p : x ≡ y) → ap f p · H y ≡ H x · ap g p
~-natural {x = x} H refl = ·-runit (H x) ⁻¹

-- η (k a) ≡ ap k (η a)  for  η : k ~ id
~-id-commute : {k : A → A} (η : k ~ id) (a : A) → η (k a) ≡ ap k (η a)
~-id-commute {k = k} η a =
  cancel-r (η a) ((~-natural η (η a) · ap-l (η (k a)) (ap-id (η a))) ⁻¹)
