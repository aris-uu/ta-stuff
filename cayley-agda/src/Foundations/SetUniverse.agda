{-# OPTIONS --without-K --exact-split #-}

-- The universe of sets is a groupoid (Lemma 2.22.1), and its components.

module Foundations.SetUniverse where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation

hSet : Type₁
hSet = Σ[ X ∈ Type ] isSet X

-- Lemma 2.22.1 (2): paths between sets form a set
isSet-path-of-sets : {X Y : Type} → isSet Y → isSet (X ≡ Y)
isSet-path-of-sets SY = isSet-≃ (idtoeqv , univalence) (isSet-≃-type SY)

-- paths in hSet are paths of underlying types
hSet-path≃ : {X Y : hSet} → (X ≡ Y) ≃ (fst X ≡ fst Y)
hSet-path≃ = Σ≡Prop≃ (λ _ → isProp-isSet)

isGrpd-hSet : isGrpd hSet
isGrpd-hSet X Y = isSet-≃ hSet-path≃ (isSet-path-of-sets (snd Y))

------------------------------------------------------------------------
-- The component Set_(S) of a set S (the classifying type of Σ_S)

Set⟨_⟩ : hSet → Type₁
Set⟨ S ⟩ = Σ[ X ∈ hSet ] ∥ S ≡ X ∥

Set⟨⟩-pt : (S : hSet) → Set⟨ S ⟩
Set⟨⟩-pt S = S , ∣ refl ∣

Set⟨⟩-path≃ : {S : hSet} {X Y : Set⟨ S ⟩} → (X ≡ Y) ≃ (fst X ≡ fst Y)
Set⟨⟩-path≃ = Σ≡Prop≃ (λ _ → ∥∥-isProp)

isGrpd-Set⟨⟩ : (S : hSet) → isGrpd Set⟨ S ⟩
isGrpd-Set⟨⟩ S = isGrpd-subtype isGrpd-hSet (λ _ → ∥∥-isProp)

isConnected-Set⟨⟩ : (S : hSet) → isConnected Set⟨ S ⟩
isConnected-Set⟨⟩ S = pointed-connected (Set⟨⟩-pt S)
  λ { (X , t) → ∥∥-map (λ p → Σ≡Prop (λ _ → ∥∥-isProp) p) t }
