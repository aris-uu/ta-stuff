{-# OPTIONS --without-K --exact-split #-}

-- Contractible types, fibers, equivalences (book §2.9, §2.10).

module Foundations.Equiv where

open import Foundations.Base
open import Foundations.Paths

private variable
  A B C : Universe ℓ
  x y : A

------------------------------------------------------------------------
-- Definitions 2.9.1, 2.9.3, 2.9.4, 2.9.5
--
-- NB: fibers point *into* the value, as in the book.

isContr : Universe ℓ → Universe ℓ
isContr A = Σ[ c ∈ A ] ((x : A) → c ≡ x)

fiber : (f : A → B) → B → Universe _
fiber {A = A} f b = Σ[ a ∈ A ] (b ≡ f a)

isEquiv : (A → B) → Universe _
isEquiv f = ∀ b → isContr (fiber f b)

infix 4 _≃_
_≃_ : Universe ℓ → Universe ℓ' → Universe (ℓ ⊔ ℓ')
A ≃ B = Σ (A → B) isEquiv

------------------------------------------------------------------------
-- Paths in Σ-types, the two maps (Lemma 2.10.3; the equivalence is below)

module _ {B : A → Universe ℓ'} where

  Σ-path→ : {u v : Σ A B} → u ≡ v → Σ[ q ∈ fst u ≡ fst v ] (trp B q (snd u) ≡ snd v)
  Σ-path→ refl = refl , refl

  Σ-path : {a a' : A} {b : B a} {b' : B a'} (q : a ≡ a') → trp B q b ≡ b' → (a , b) ≡ (a' , b')
  Σ-path refl refl = refl

------------------------------------------------------------------------
-- Quasi-inverses give equivalences (Construction 2.9.9; HoTT book Thm 4.2.3)
-- via a half-adjoint refinement of the counit.

module _ {f : A → B} (g : B → A)
         (η : (a : A) → g (f a) ≡ a) (ε : (b : B) → f (g b) ≡ b) where

  private
    ε' : (b : B) → f (g b) ≡ b
    ε' b = ε (f (g b)) ⁻¹ · ap f (η (g b)) · ε b

    τ : (a : A) → ap f (η a) ≡ ε' (f a)
    τ a = (ε' (f a)
            ≡⟨ ap-r (ε (f a)) (ap-l (E ⁻¹) K) ⟩
          E ⁻¹ · ap (f ∘ g) (ap f (η a)) · ε (f a)
            ≡⟨ ·-assoc (ε (f a)) _ (E ⁻¹) ⁻¹ ⟩
          E ⁻¹ · (ap (f ∘ g) (ap f (η a)) · ε (f a))
            ≡⟨ ap-l (E ⁻¹) (~-natural ε (ap f (η a))) ⟩
          E ⁻¹ · (E · ap id (ap f (η a)))
            ≡⟨ ·-assoc _ E (E ⁻¹) ⟩
          E ⁻¹ · E · ap id (ap f (η a))
            ≡⟨ ap-r (ap id (ap f (η a))) (·-linv E) ⟩
          ap id (ap f (η a))
            ≡⟨ ap-id (ap f (η a)) ⟩
          ap f (η a) ∎) ⁻¹
      where
        E = ε (f (g (f a)))
        K : ap f (η (g (f a))) ≡ ap (f ∘ g) (ap f (η a))
        K = ap (ap f) (~-id-commute η a) · ap-∘ f (g ∘ f) (η a) ⁻¹ · ap-∘ (f ∘ g) f (η a)

    center : (b : B) → fiber f b
    center b = g b , ε' b ⁻¹

    contract' : (a : A) (b : B) (q : f a ≡ b) → center b ≡ (a , q ⁻¹)
    contract' a _ refl = Σ-path (η a)
      (trp-from-ap (f a) f (η a) (ε' (f a) ⁻¹) · ap-l (ε' (f a) ⁻¹) (τ a) · ·-linv (ε' (f a)))

  qinv→isEquiv : isEquiv f
  qinv→isEquiv b = center b , λ { (a , p) →
    trp (λ r → center b ≡ (a , r)) (⁻¹-invol p) (contract' a b (p ⁻¹)) }

qinv→≃ : (f : A → B) (g : B → A) → (∀ a → g (f a) ≡ a) → (∀ b → f (g b) ≡ b) → A ≃ B
qinv→≃ f g η ε = f , qinv→isEquiv g η ε

------------------------------------------------------------------------
-- Inverse data of an equivalence (half-adjoint)

module _ {f : A → B} (e : isEquiv f) where

  inv : B → A
  inv b = fst (fst (e b))

  sec : (b : B) → f (inv b) ≡ b
  sec b = snd (fst (e b)) ⁻¹

  private
    ret-data : (a : A) → Σ[ q ∈ inv (f a) ≡ a ] (trp (λ x → f a ≡ f x) q (snd (fst (e (f a)))) ≡ refl)
    ret-data a = Σ-path→ (snd (e (f a)) (a , refl))

  ret : (a : A) → inv (f a) ≡ a
  ret a = fst (ret-data a)

  coh : (a : A) → ap f (ret a) ≡ sec (f a)
  coh a = move-l (ap f (ret a)) _ refl
            (trp-from-ap (f a) f (ret a) _ ⁻¹ · snd (ret-data a)) · ·-runit _

  isEquiv→inj : {a a' : A} → f a ≡ f a' → a ≡ a'
  isEquiv→inj {a} {a'} r = ret a ⁻¹ · ap inv r · ret a'

module _ (e : A ≃ B) where
  inv≃ = inv (snd e)
  sec≃ = sec (snd e)
  ret≃ = ret (snd e)

------------------------------------------------------------------------
-- Basic equivalences

idEquiv : (A : Universe ℓ) → A ≃ A
idEquiv A = qinv→≃ id id (λ _ → refl) (λ _ → refl)

≃-sym : A ≃ B → B ≃ A
≃-sym (f , e) = qinv→≃ (inv e) f (sec e) (ret e)

infixr 30 _≃∘_
_≃∘_ : B ≃ C → A ≃ B → A ≃ C
(h , eh) ≃∘ (k , ek) = qinv→≃ (h ∘ k) (inv ek ∘ inv eh)
  (λ a → ap (inv ek) (ret eh (k a)) · ret ek a)
  (λ c → ap h (sec ek (inv eh c)) · sec eh c)

isEquiv-∘ : {h : B → C} {k : A → B} → isEquiv h → isEquiv k → isEquiv (h ∘ k)
isEquiv-∘ {h = h} {k} eh ek = snd ((h , eh) ≃∘ (k , ek))

isEquiv-inv : {f : A → B} (e : isEquiv f) → isEquiv (inv e)
isEquiv-inv {f = f} e = snd (≃-sym (f , e))

-- homotopy invariance
isEquiv-~ : {f f' : A → B} → f ~ f' → isEquiv f → isEquiv f'
isEquiv-~ {f = f} {f'} H e = qinv→isEquiv (inv e)
  (λ a → ap (inv e) (H a ⁻¹) · ret e a)
  (λ b → H (inv e b) ⁻¹ · sec e b)

-- 2-out-of-3
isEquiv-cancel-l : {g : B → C} {f : A → B} → isEquiv g → isEquiv (g ∘ f) → isEquiv f
isEquiv-cancel-l {g = g} {f} eg egf =
  isEquiv-~ (λ a → ret eg (f a)) (isEquiv-∘ (isEquiv-inv eg) egf)

------------------------------------------------------------------------
-- Lemma 2.10.3: paths in Σ-types

Σ-path≃ : {B : A → Universe ℓ'} {a a' : A} {b : B a} {b' : B a'}
        → ((a , b) ≡ (a' , b')) ≃ (Σ[ q ∈ a ≡ a' ] (trp B q b ≡ b'))
Σ-path≃ {B = B} = qinv→≃ Σ-path→ (λ { (q , r) → Σ-path q r }) back-forth forth-back
  where
    back-forth : ∀ {u v : Σ _ B} (p : u ≡ v) → Σ-path (fst (Σ-path→ p)) (snd (Σ-path→ p)) ≡ p
    back-forth refl = refl
    forth-back : ∀ {a a' b b'} (w : Σ[ q ∈ a ≡ a' ] (trp B q b ≡ b')) → Σ-path→ (Σ-path (fst w) (snd w)) ≡ w
    forth-back (refl , refl) = refl

------------------------------------------------------------------------
-- Fiberwise equivalences induce equivalences of total spaces

Σ-cong : {P : A → Universe ℓ'} {Q : A → Universe ℓ''}
       → ((a : A) → P a ≃ Q a) → Σ A P ≃ Σ A Q
Σ-cong e = qinv→≃ (λ { (a , u) → a , fst (e a) u }) (λ { (a , v) → a , inv≃ (e a) v })
  (λ { (a , u) → ap (a ,_) (ret≃ (e a) u) })
  (λ { (a , v) → ap (a ,_) (sec≃ (e a) v) })

------------------------------------------------------------------------
-- Singletons and contraction (Lemma 2.9.2, Lemma 2.9.10, Corollary 2.9.11)

singl-isContr : (a : A) → isContr (Σ[ x ∈ A ] (a ≡ x))
singl-isContr a = (a , refl) , λ { (x , refl) → refl }

singl'-isContr : (a : A) → isContr (Σ[ x ∈ A ] (x ≡ a))
singl'-isContr a = (a , refl) , λ { (x , refl) → refl }

contract-singl : (a : A) (B : (x : A) → a ≡ x → Universe ℓ')
               → (Σ[ x ∈ A ] Σ[ i ∈ a ≡ x ] B x i) ≃ B a refl
contract-singl a B = qinv→≃ to (λ u → a , refl , u) (λ { (x , refl , u) → refl }) (λ _ → refl)
  where
    to : (Σ[ x ∈ _ ] Σ[ i ∈ a ≡ x ] B x i) → B a refl
    to (x , refl , u) = u

------------------------------------------------------------------------
-- Exercise 2.9.12: reindexing along an equivalence, and fibers

Σ-reindex : (e : A → B) → isEquiv e → (P : B → Universe ℓ'')
          → (Σ[ x ∈ A ] P (e x)) ≃ (Σ[ y ∈ B ] P y)
Σ-reindex e ee P = qinv→≃ (λ { (x , u) → e x , u })
  (λ { (y , u) → inv ee y , trp P (sec ee y ⁻¹) u })
  (λ { (x , u) → Σ-path (ret ee x)
         (trp-ap P e (ret ee x) _
          · ap (λ p → trp P p (trp P (sec ee (e x) ⁻¹) u)) (coh ee x)
          · trp-⁻¹-l P (sec ee (e x)) u) })
  (λ { (y , u) → Σ-path (sec ee y) (trp-⁻¹-l P (sec ee y) u) })

-- (2) precomposing with an equivalence does not change fibers
fiber-precomp : (e : A → B) → isEquiv e → (g : B → C) (c : C)
              → fiber (g ∘ e) c ≃ fiber g c
fiber-precomp e ee g c = Σ-reindex e ee (λ y → c ≡ g y)

-- homotopic maps have equivalent fibers
fiber-~ : {f g : A → B} → f ~ g → (b : B) → fiber f b ≃ fiber g b
fiber-~ H b = Σ-cong λ a → qinv→≃ (λ p → p · H a) (λ q → q · H a ⁻¹)
  (λ p → ·-assoc (H a ⁻¹) (H a) p ⁻¹ · ap-l p (·-rinv (H a)) · ·-runit p)
  (λ q → ·-assoc (H a) (H a ⁻¹) q ⁻¹ · ap-l q (·-linv (H a)) · ·-runit q)

------------------------------------------------------------------------
-- Some equivalences of path types

⁻¹-≃ : (x ≡ y) ≃ (y ≡ x)
⁻¹-≃ = qinv→≃ _⁻¹ _⁻¹ ⁻¹-invol ⁻¹-invol

-- (p · q ≡ r) ≃ (p⁻¹ · r ≡ q)
shuffle-≃ : {x y z : A} (q : y ≡ z) (p : x ≡ y) (r : x ≡ z) → (p · q ≡ r) ≃ (p ⁻¹ · r ≡ q)
shuffle-≃ q refl r = ⁻¹-≃

-- precomposition with a path:  (u ≡ v) ≃ (u' ≡ v)  for  s : u ≡ u'
pre-≃ : {u u' v : A} → u ≡ u' → (u ≡ v) ≃ (u' ≡ v)
pre-≃ refl = idEquiv _
