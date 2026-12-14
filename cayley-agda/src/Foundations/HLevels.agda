{-# OPTIONS --without-K --exact-split #-}

-- Propositions, sets, groupoids and their closure properties
-- (book §2.15, Lemma 2.20.4, Corollary 2.20.12).

module Foundations.HLevels where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence

private variable
  A B : Universe ℓ
  x y : A

------------------------------------------------------------------------
-- Definition 2.15.1

isProp : Universe ℓ → Universe ℓ
isProp A = (x y : A) → x ≡ y

isSet : Universe ℓ → Universe ℓ
isSet A = (x y : A) → isProp (x ≡ y)

isGrpd : Universe ℓ → Universe ℓ
isGrpd A = (x y : A) → isSet (x ≡ y)

------------------------------------------------------------------------
-- Lemma 2.15.2: cumulativity

isContr→isProp : isContr A → isProp A
isContr→isProp (c , h) x y = h x ⁻¹ · h y

isProp→isSet : isProp A → isSet A
isProp→isSet {A = A} P x y q q' = canon q · canon q' ⁻¹
  where
    g : (w : A) → x ≡ w
    g = P x
    canon : (q : x ≡ y) → q ≡ g x ⁻¹ · g y
    canon q = move-l q (g x) (g y) (trp-from x q (g x) ⁻¹ · apd g q)

isSet→isGrpd : isSet A → isGrpd A
isSet→isGrpd S x y = isProp→isSet (S x y)

inhabited-prop→isContr : isProp A → A → isContr A
inhabited-prop→isContr P a = a , P a

isProp→path-isContr : isProp A → (x y : A) → isContr (x ≡ y)
isProp→path-isContr P x y = inhabited-prop→isContr (isProp→isSet P x y) (P x y)

isProp-from-inhabited : (A → isProp A) → isProp A
isProp-from-inhabited h x y = h x x y

------------------------------------------------------------------------
-- Retracts (and hence equivalences) preserve levels

module _ (s : A → B) (r : B → A) (ε : (a : A) → r (s a) ≡ a) where

  isProp-retract : isProp B → isProp A
  isProp-retract P x y = ε x ⁻¹ · ap r (P (s x) (s y)) · ε y

  private
    paths-r : {x x' : A} → s x ≡ s x' → x ≡ x'
    paths-r {x} {x'} q = ε x ⁻¹ · ap r q · ε x'

    paths-ε : {x x' : A} (p : x ≡ x') → paths-r (ap s p) ≡ p
    paths-ε {x} refl = ap-r (ε x) (·-runit (ε x ⁻¹)) · ·-linv (ε x)

  isSet-retract : isSet B → isSet A
  isSet-retract S x x' = isProp-retract' (S (s x) (s x'))
    where isProp-retract' = λ P p q → paths-ε p ⁻¹ · ap paths-r (P (ap s p) (ap s q)) · paths-ε q

  isGrpd-retract : isGrpd B → isGrpd A
  isGrpd-retract G x x' =
    isSet-retract' (G (s x) (s x'))
    where
      isSet-retract' : isSet (s x ≡ s x') → isSet (x ≡ x')
      isSet-retract' S p q = isProp-retract'' (S (ap s p) (ap s q))
        where
          -- paths between paths of A are retracts of paths between paths of B
          isProp-retract'' : isProp (ap s p ≡ ap s q) → isProp (p ≡ q)
          isProp-retract'' P α β =
            paths²-ε α ⁻¹ · ap paths²-r (P (ap (ap s) α) (ap (ap s) β)) · paths²-ε β
            where
              paths²-r : ap s p ≡ ap s q → p ≡ q
              paths²-r θ = paths-ε p ⁻¹ · ap paths-r θ · paths-ε q
              paths²-ε : (γ : p ≡ q) → paths²-r (ap (ap s) γ) ≡ γ
              paths²-ε refl = ap (λ t → paths-ε p ⁻¹ · t · paths-ε p) (ap-∘ paths-r (ap s) refl) · ap-r (paths-ε p) (·-runit (paths-ε p ⁻¹))
                · ·-linv (paths-ε p)

module _ (e : A ≃ B) where
  isProp-≃ : isProp B → isProp A
  isProp-≃ = isProp-retract (fst e) (inv≃ e) (ret≃ e)

  isSet-≃ : isSet B → isSet A
  isSet-≃ = isSet-retract (fst e) (inv≃ e) (ret≃ e)

  isGrpd-≃ : isGrpd B → isGrpd A
  isGrpd-≃ = isGrpd-retract (fst e) (inv≃ e) (ret≃ e)

------------------------------------------------------------------------
-- Lemmas 2.15.4, 2.15.5: Π-types

isProp-Π : {B : A → Universe ℓ'} → ((a : A) → isProp (B a)) → isProp ((a : A) → B a)
isProp-Π P f g = funext λ a → P a (f a) (g a)

isSet-Π : {B : A → Universe ℓ'} → ((a : A) → isSet (B a)) → isSet ((a : A) → B a)
isSet-Π S f g = isProp-retract happly funext funext-happly (isProp-Π λ a → S a (f a) (g a))

isGrpd-Π : {B : A → Universe ℓ'} → ((a : A) → isGrpd (B a)) → isGrpd ((a : A) → B a)
isGrpd-Π G f g = isSet-retract happly funext funext-happly (isSet-Π λ a → G a (f a) (g a))

------------------------------------------------------------------------
-- Σ-types and subtypes (Lemma 2.20.4, Corollary 2.20.12)

module _ {B : A → Universe ℓ'} where

  isProp-Σ : isProp A → ((a : A) → isProp (B a)) → isProp (Σ A B)
  isProp-Σ PA PB (a , b) (a' , b') = Σ-path (PA a a') (PB a' _ b')

  private
    Σ-path-refl : {a : A} {b b' : B a} (r : b ≡ b') → Σ-path {B = B} refl r ≡ ap (a ,_) r
    Σ-path-refl refl = refl

    ap-fst-Σ-path : {a a' : A} {b : B a} {b' : B a'} (q : a ≡ a') (r : trp B q b ≡ b')
                  → ap fst (Σ-path {B = B} q r) ≡ q
    ap-fst-Σ-path refl refl = refl

  -- Lemma 2.20.4: in a subtype, ap fst is an equivalence
  Σ≡Prop≃ : ((a : A) → isProp (B a)) → {u v : Σ A B} → (u ≡ v) ≃ (fst u ≡ fst v)
  Σ≡Prop≃ PB {a , b} {a' , b'} = qinv→≃ (ap fst) (λ q → Σ-path q (PB a' _ b'))
    (λ { refl → Σ-path-refl (PB a b b) · ap (ap (a ,_)) (isProp→isSet (PB a) b b (PB a b b) refl) })
    (λ q → ap-fst-Σ-path q _)

  Σ≡Prop : ((a : A) → isProp (B a)) → {u v : Σ A B} → fst u ≡ fst v → u ≡ v
  Σ≡Prop PB = inv≃ (Σ≡Prop≃ PB)

  -- Corollary 2.20.12
  isSet-subtype : isSet A → ((a : A) → isProp (B a)) → isSet (Σ A B)
  isSet-subtype SA PB u v = isProp-≃ (Σ≡Prop≃ PB) (SA (fst u) (fst v))

  isGrpd-subtype : isGrpd A → ((a : A) → isProp (B a)) → isGrpd (Σ A B)
  isGrpd-subtype GA PB u v = isSet-≃ (Σ≡Prop≃ PB) (GA (fst u) (fst v))

------------------------------------------------------------------------
-- Lemma 2.15.7: the level predicates are propositions

isProp-isProp : isProp (isProp A)
isProp-isProp = isProp-from-inhabited λ P →
  isProp-Π λ x → isProp-Π λ y → isProp→isSet P x y

isProp-isSet : isProp (isSet A)
isProp-isSet = isProp-Π λ x → isProp-Π λ y → isProp-isProp

isProp-isContr : isProp (isContr A)
isProp-isContr = isProp-from-inhabited λ C →
  let P = isContr→isProp C in
  isProp-Σ P λ c → isProp-Π λ x → isProp→isSet P c x

isProp-isEquiv : {f : A → B} → isProp (isEquiv f)
isProp-isEquiv = isProp-Π λ b → isProp-isContr

-- two equivalences are equal iff their underlying maps are
≃-path : {e e' : A ≃ B} → fst e ≡ fst e' → e ≡ e'
≃-path = Σ≡Prop (λ f → isProp-isEquiv)

isSet-≃-type : isSet B → isSet (A ≃ B)
isSet-≃-type SB = isSet-subtype (isSet-Π λ _ → SB) (λ f → isProp-isEquiv)

-- logically equivalent propositions are equivalent
prop-≃ : isProp A → isProp B → (A → B) → (B → A) → A ≃ B
prop-≃ PA PB f g = qinv→≃ f g (λ a → PA _ a) (λ b → PB _ b)

isProp→isEquiv : isProp A → isProp B → (f : A → B) → (B → A) → isEquiv f
isProp→isEquiv PA PB f g = snd (prop-≃ PA PB f g)
