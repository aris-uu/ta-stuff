{-# OPTIONS --without-K --exact-split #-}

-- Injections and the fibers of ap
-- (Construction 2.17.7, Lemma 2.17.8 + footnote, Corollary 2.17.9).

module Foundations.Injections where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.HLevels
open import Foundations.Truncation

private variable
  A B C : Universe ℓ

------------------------------------------------------------------------
-- Definition 2.17.2 and Definition 3.3.1

isInjection : (A → B) → Universe _
isInjection f = ∀ b → isProp (fiber f b)

isSetBundle : (A → B) → Universe _
isSetBundle f = ∀ b → isSet (fiber f b)

isContr-≃ : A ≃ B → isContr B → isContr A
isContr-≃ e C = inv≃ e (fst C) , λ x → isProp-≃ e (isContr→isProp C) _ x

------------------------------------------------------------------------
-- Construction 2.17.7: paths in a fiber are fibers of ap

module _ (f : A → B) {b : B} where

  fiber-paths≃ : {a a' : A} (p : b ≡ f a) (p' : b ≡ f a')
               → ((a , p) ≡ (a' , p')) ≃ fiber (ap f) (p ⁻¹ · p')
  fiber-paths≃ p p' =
        Σ-cong (λ q → shuffle-≃ (ap f q) p p')
    ≃∘ Σ-cong (λ q → pre-≃ (trp-from-ap b f q p))
    ≃∘ Σ-path≃

------------------------------------------------------------------------
-- Lemma 2.17.8: f is an injection iff every ap f is an equivalence

module _ (f : A → B) where

  -- every r : f x ≡ f x' is of the form p⁻¹ · p'  (take p = refl, p' = r)
  ap-fiber≃ : {x x' : A} (r : f x ≡ f x')
            → fiber (ap f) r ≃ (_≡_ {A = fiber f (f x)} (x , refl) (x' , r))
  ap-fiber≃ r = ≃-sym (fiber-paths≃ f refl r)

  inj→ap-isEquiv : isInjection f → (x x' : A) → isEquiv (ap {x = x} {y = x'} f)
  inj→ap-isEquiv I x x' r =
    isContr-≃ (ap-fiber≃ r) (isProp→path-isContr (I (f x)) _ _)

  ap-isEquiv→isInjection : ((x x' : A) → isEquiv (ap {x = x} {y = x'} f)) → isInjection f
  ap-isEquiv→isInjection E b (a , p) (a' , p') =
    inv≃ (fiber-paths≃ f p p') (fst (E a a' (p ⁻¹ · p')))

  -- footnote: injections between sets
  inj-sets→ : isInjection f → {a a' : A} → f a ≡ f a' → a ≡ a'
  inj-sets→ I {a} {a'} r = ap fst (I (f a) (a , refl) (a' , r))

  inj-sets← : isSet B → ({a a' : A} → f a ≡ f a' → a ≡ a') → isInjection f
  inj-sets← SB inj b (a , p) (a' , p') =
    Σ-path (inj (p ⁻¹ · p')) (SB b (f a') _ p')

isEquiv→isInjection : {f : A → B} → isEquiv f → isInjection f
isEquiv→isInjection e b = isContr→isProp (e b)

ap-isEquiv : {f : A → B} → isEquiv f → (x x' : A) → isEquiv (ap {x = x} {y = x'} f)
ap-isEquiv {f = f} e = inj→ap-isEquiv f (isEquiv→isInjection e)

------------------------------------------------------------------------
-- Corollary 2.17.9 (1), (2) for n = 0

module _ (f : A → B) where

  -- (1)
  ap-fibers-prop→setBundle : ((x x' : A) (r : f x ≡ f x') → isProp (fiber (ap f) r))
                           → isSetBundle f
  ap-fibers-prop→setBundle P b (a , p) (a' , p') =
    isProp-≃ (fiber-paths≃ f p p') (P a a' (p ⁻¹ · p'))

  setBundle→ap-fibers-prop : isSetBundle f
                           → (x x' : A) (r : f x ≡ f x') → isProp (fiber (ap f) r)
  setBundle→ap-fibers-prop S x x' r = isProp-≃ (ap-fiber≃ f r) (S (f x) _ _)

  -- (2) for connected A it suffices to look at loops at one point
  conn-ap-fibers-prop→setBundle : (a : A) → isConnected A
    → ((r : f a ≡ f a) → isProp (fiber (ap f) r)) → isSetBundle f
  conn-ap-fibers-prop→setBundle a c P =
    ap-fibers-prop→setBundle
      (conn-ind2 a c (λ x x' → (r : f x ≡ f x') → isProp (fiber (ap f) r))
         (λ x x' → isProp-Π λ r → isProp-isProp) P)

------------------------------------------------------------------------
-- Corollary 2.17.9 (4): a map between connected types is an equivalence
-- as soon as it induces an equivalence on loops at one point.

conn-equiv : (f : A → B) (a : A) → isConnected A → isConnected B
           → isEquiv (ap {x = a} {y = a} f) → isEquiv f
conn-equiv f a cA cB e b = inhabited-prop→isContr (I b)
    (∥∥-rec (I b) (λ p → a , p) (snd cB b (f a)))
  where
    I : isInjection f
    I = ap-isEquiv→isInjection f
          (conn-ind2 a cA (λ x x' → isEquiv (ap {x = x} {y = x'} f)) (λ _ _ → isProp-isEquiv) e)

------------------------------------------------------------------------
-- Exercise 2.9.12 (3): postcomposition with an equivalence

module _ {c : B → C} (ec : isEquiv c) where

  path-adj≃ : {y : B} {y' : C} → (y' ≡ c y) ≃ (inv ec y' ≡ y)
  path-adj≃ {y} {y'} = ≃-sym (pre-≃ (sec ec y') ≃∘ (ap c , ap-isEquiv ec _ _))

  fiber-postcomp : (h : A → B) (y' : C) → fiber (c ∘ h) y' ≃ fiber h (inv ec y')
  fiber-postcomp h y' = Σ-cong λ x → path-adj≃

  inj-postcomp← : (h : A → B) → isInjection h → isInjection (c ∘ h)
  inj-postcomp← h I y' = isProp-≃ (fiber-postcomp h y') (I _)

  inj-postcomp→ : (h : A → B) → isInjection (c ∘ h) → isInjection h
  inj-postcomp→ h I y = trp (λ w → isProp (fiber h w)) (ret ec y)
    (isProp-≃ (≃-sym (fiber-postcomp h (c y))) (I (c y)))
