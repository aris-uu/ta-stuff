{-# OPTIONS --without-K --exact-split #-}

-- An alternative proof of Lemma 5.5.6 (Yoneda for groups), via the
-- type-theoretic Yoneda lemma (Exercise 3.5.4).
--
-- Instead of exhibiting the inverse Q of ap P directly (Groups.Torsor.yoneda),
-- we build an equivalence E : (P_y ≡ P_z) ≃ (z ≡ y) as a chain
--
--   (P_y ≡ P_z) → Π x, (P_y x ≡ P_z x)        happly         (funext)
--               → Π x, ((y ≡ x) ≡ (z ≡ x))     Π ap fst       (subtype hSet)
--               → Π x, ((y ≡ x) ≃ (z ≡ x))     Π idtoeqv      (univalence)
--               → Π x, ((y ≡ x) → (z ≡ x))     ι = Π fst      (Lemma 2)
--               → (z ≡ y)                       ev_refl        (TT Yoneda)
--
-- and then show  E ∘ ap P ~ (−)⁻¹  by path induction.

open import Foundations.Base
open import Groups.Group

module Groups.YonedaAlt (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.SetUniverse
open import Foundations.Yoneda
open import Groups.Torsor G using (P)

private
  BG = B G

module _ {y z : BG} where

  ----------------------------------------------------------------------
  -- Lemma 1: transport in a path family is postcomposition.
  -- (This is `trp-from z p q : trp (λ x → z ≡ x) p q ≡ q · p`.)

  ----------------------------------------------------------------------
  -- Lemma 2: every fiberwise map between representables is a fiberwise
  -- equivalence, since it is  p ↦ φ_y(refl) · p.

  Fib : Type
  Fib = (x : BG) → y ≡ x → z ≡ x

  φ-formula : (φ : Fib) (x : BG) (p : y ≡ x) → φ x p ≡ φ y refl · p
  φ-formula φ x p =
      happly (happly (ret (ev-refl-isEquiv y (λ x → z ≡ x)) φ) x) p ⁻¹
    · trp-from z p (φ y refl)

  private
    q·-isEquiv : {x : BG} (q : z ≡ y) → isEquiv (λ (p : y ≡ x) → q · p)
    q·-isEquiv q = qinv→isEquiv (λ r → q ⁻¹ · r)
      (λ p → ·-assoc p q (q ⁻¹) · ap-r p (·-linv q))
      (λ r → ·-assoc r (q ⁻¹) q · ap-r r (·-rinv q))

  lemma2 : (φ : Fib) (x : BG) → isEquiv (φ x)
  lemma2 φ x = isEquiv-~ (λ p → φ-formula φ x p ⁻¹) (q·-isEquiv (φ y refl))

  -- Consequence: forgetting that the components are equivalences is an equivalence
  ι : ((x : BG) → (y ≡ x) ≃ (z ≡ x)) → Fib
  ι e x = fst (e x)

  ι-isEquiv : isEquiv ι
  ι-isEquiv = qinv→isEquiv (λ φ x → φ x , lemma2 φ x)
    (λ e → funext λ x → ≃-path refl)
    (λ φ → refl)

  ----------------------------------------------------------------------
  -- Step 1: the chain of equivalences

  E≃ : (P y ≡ P z) ≃ (z ≡ y)
  E≃ = (ev-refl y (λ x → z ≡ x) , ev-refl-isEquiv y (λ x → z ≡ x))
    ≃∘ (ι , ι-isEquiv)
    ≃∘ Π-≃ (λ x → idtoeqv , univalence)
    ≃∘ Π-≃ (λ x → hSet-path≃)
    ≃∘ (happly , funext-axiom)

  E : P y ≡ P z → z ≡ y
  E = fst E≃

-- Steps 2, 3: E (ap P p) ≡ p⁻¹.  At p ≡ refl both sides compute to refl.
E-ap : {y z : BG} (p : y ≡ z) → E (ap P p) ≡ p ⁻¹
E-ap refl = refl

-- Step 4: ap P ~ E⁻¹ ∘ (−)⁻¹, a composite of equivalences
yoneda' : {y z : BG} → isEquiv (ap {x = y} {y = z} P)
-- NB: h and k must be given explicitly.  Otherwise Agda tries to solve the
-- non-pattern constraint  h ∘ k =?= λ p → inv eE (p ⁻¹)  by unfolding
-- inv eE, the inverse of a five-fold composite, and does not terminate in
-- reasonable time.
yoneda' {y} {z} = isEquiv-~ H
    (isEquiv-∘ {h = inv eE} {k = _⁻¹} (isEquiv-inv eE) (snd ⁻¹-≃))
  where
    eE : isEquiv (E {y} {z})
    eE = snd (E≃ {y} {z})
    H : (p : y ≡ z) → inv eE (p ⁻¹) ≡ ap P p
    H p = ap (inv eE) (E-ap p) ⁻¹ · ret eE (ap P p)
