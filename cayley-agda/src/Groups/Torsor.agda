{-# OPTIONS --without-K --exact-split #-}

-- G-sets, the families P_y, torsors, the Yoneda lemma for groups and
-- BG ≃ Torsor_G (Definitions 5.2.1, 5.5.1, 5.5.4, Lemma 5.5.6, Theorem 5.5.7).

open import Foundations.Base
open import Groups.Group

module Groups.Torsor (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation
open import Foundations.Injections
open import Foundations.SetUniverse

private
  BG = B G
  pt = sh G

private variable
  x y z : BG

------------------------------------------------------------------------
-- G-sets (Definition 5.2.1)

GSet : Type₁
GSet = BG → hSet

isGrpd-GSet : isGrpd GSet
isGrpd-GSet = isGrpd-Π λ _ → isGrpd-hSet

-- the families P_y z :≡ (y ≡ z)   (Example 5.2.4)
P : BG → GSet
P y z = (y ≡ z) , grpd G y z

-- Remark 5.5.5: transport in P_(-)(x) along q sends p to q⁻¹ · p
P-trp : (q : y ≡ z) (p : y ≡ x) → trp (λ w → fst (P w x)) q p ≡ q ⁻¹ · p
P-trp {x = x} q p = trp-to x q p

------------------------------------------------------------------------
-- Torsors (Definition 5.5.1)

Torsor : Type₁
Torsor = Σ[ X ∈ GSet ] ∥ P pt ≡ X ∥

Torsor-pt : Torsor
Torsor-pt = P pt , ∣ refl ∣

isGrpd-Torsor : isGrpd Torsor
isGrpd-Torsor = isGrpd-subtype isGrpd-GSet (λ _ → ∥∥-isProp)

isConnected-Torsor : isConnected Torsor
isConnected-Torsor = pointed-connected Torsor-pt
  λ { (X , t) → ∥∥-map (Σ≡Prop (λ _ → ∥∥-isProp)) t }

-- every P_y is a torsor (Definition 5.5.4)
PT : BG → Torsor
PT y = P y , ∥∥-map (ap P) (snd (conn G) pt y)

------------------------------------------------------------------------
-- Paths between G-sets are determined by their components

comp : {F F' : GSet} → F ≡ F' → (x : BG) → fst (F x) → fst (F' x)
comp f x = trp (λ H → fst (H x)) f

comp-ext : {F F' : GSet} {f f' : F ≡ F'}
         → ((x : BG) (u : fst (F x)) → comp f x u ≡ comp f' x u) → f ≡ f'
comp-ext {f = f} {f'} H =
  isEquiv→inj funext-axiom (funext λ x →
    isEquiv→inj (snd hSet-path≃)
      (isEquiv→inj univalence
        (≃-path (funext λ u → key f x u · H x u · key f' x u ⁻¹))))
  where
    key : {F F' : GSet} (f : F ≡ F') (x : BG) (u : fst (F x))
        → fst (idtoeqv (ap fst (happly f x))) u ≡ comp f x u
    key refl x u = refl

------------------------------------------------------------------------
-- Lemma 5.5.6 (Yoneda for groups):  P_ : (y ≡ z) → (P_y ≡ P_z) is an equivalence

module _ {y z : BG} where

  Q : P y ≡ P z → y ≡ z
  Q f = comp f y refl ⁻¹

  Q-ap : (q : y ≡ z) → Q (ap P q) ≡ q
  Q-ap refl = refl

  private
    comp-ap : (q : y ≡ z) (x : BG) (u : y ≡ x) → comp (ap P q) x u ≡ trp (λ w → w ≡ x) q u
    comp-ap refl x u = refl

    -- naturality: f_x(u) = f_y(refl) · u
    comp-formula : (f : P y ≡ P z) (x : BG) (u : y ≡ x) → comp f x u ≡ comp f y refl · u
    comp-formula f x u =
        ap (comp f x) (trp-from y u refl) ⁻¹
      · trp-natural (λ w → y ≡ w) (λ w → z ≡ w) (comp f) u refl ⁻¹
      · trp-from z u (comp f y refl)

  ap-Q : (f : P y ≡ P z) → ap P (Q f) ≡ f
  ap-Q f = comp-ext λ x u →
      comp-ap (Q f) x u
    · trp-to x (Q f) u
    · ap-r u (⁻¹-invol (comp f y refl))
    · comp-formula f x u ⁻¹

  yoneda : isEquiv (ap {x = y} {y = z} P)
  yoneda = qinv→isEquiv Q Q-ap ap-Q

------------------------------------------------------------------------
-- Theorem 5.5.7:  P_ : BG → Torsor_G is an equivalence

ap-PT-isEquiv : isEquiv (ap {x = pt} {y = pt} PT)
ap-PT-isEquiv = isEquiv-cancel-l (snd (Σ≡Prop≃ (λ _ → ∥∥-isProp)))
  (isEquiv-~ (λ q → ap-∘ fst PT q) yoneda)

BG≃Torsor : isEquiv PT
BG≃Torsor = conn-equiv PT pt (conn G) isConnected-Torsor ap-PT-isEquiv
