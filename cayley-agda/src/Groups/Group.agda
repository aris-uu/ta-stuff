{-# OPTIONS --without-K --exact-split #-}

-- Groups as pointed connected groupoids (Definitions 4.2.5–4.2.11),
-- homomorphisms (Definitions 4.4.2–4.4.5, Lemma 4.4.6), monomorphisms
-- (Definition 5.3.13), mono ⇔ set bundle, and permutation groups
-- (Definition 4.2.10, Example 4.2.20).

module Groups.Group where

open import Foundations.Base
open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.Univalence
open import Foundations.HLevels
open import Foundations.Truncation
open import Foundations.Injections
open import Foundations.Pointed
open import Foundations.SetUniverse

-- The level is only there because Σ_S lives one universe up;
-- all groups we use are `Group lzero` or `Group (lsuc lzero)`.
record Group (ℓ : Level) : Universe (lsuc ℓ) where
  constructor group
  field
    B    : Universe ℓ
    sh   : B
    conn : isConnected B
    grpd : isGrpd B

open Group public

-- the symmetries of the shape (abstract group, Lemma 4.3.3)
U : Group ℓ → Universe ℓ
U G = sh G ≡ sh G

isSet-U : (G : Group ℓ) → isSet (U G)
isSet-U G = grpd G (sh G) (sh G)

------------------------------------------------------------------------
-- Homomorphisms

Hom : Group ℓ → Group ℓ' → Universe (ℓ ⊔ ℓ')
Hom G H = (B G , sh G) →∗ (B H , sh H)

-- conjugation by a path
conj : {X : Universe ℓ} {b c : X} → b ≡ c → c ≡ c → b ≡ b
conj p s = p · s · p ⁻¹

-- Definition 4.4.3:  Uf(g) = f_pt · ap_f(g) · f_pt⁻¹
UHom : {G : Group ℓ} {H : Group ℓ'} → Hom G H → U G → U H
UHom (f , fpt) g = conj fpt (ap f g)

module _ {X : Universe ℓ} where

  isEquiv-conj : {b c : X} (p : b ≡ c) → isEquiv (conj p)
  isEquiv-conj refl = isEquiv-~ (λ s → ·-runit s ⁻¹) (snd (idEquiv _))

  conj-refl : {b c : X} (p : b ≡ c) → conj p refl ≡ refl
  conj-refl refl = refl

  conj-· : {b c : X} (p : b ≡ c) (t s : c ≡ c) → conj p (s · t) ≡ conj p s · conj p t
  conj-· refl t s = ·-runit (s · t) · (ap-l (s · refl) (·-runit t) · ap-r t (·-runit s)) ⁻¹

  conj-⁻¹ : {b c : X} (p : b ≡ c) (s : c ≡ c) → conj p (s ⁻¹) ≡ (conj p s) ⁻¹
  conj-⁻¹ refl s = ·-runit (s ⁻¹) · ap _⁻¹ (·-runit s) ⁻¹

ap-conj : {X : Universe ℓ} {Y : Universe ℓ'} (k : X → Y) {b c : X} (p : b ≡ c) (s : c ≡ c)
        → ap k (conj p s) ≡ conj (ap k p) (ap k s)
ap-conj k refl s = ap-· k refl s

-- Lemma 4.4.6: Uf preserves the unit, inverses and composition
module _ {G : Group ℓ} {H : Group ℓ'} (f : Hom G H) where

  UHom-refl : UHom {G = G} {H} f refl ≡ refl
  UHom-refl = conj-refl (snd f)

  UHom-⁻¹ : (g : U G) → UHom {G = G} {H} f (g ⁻¹) ≡ (UHom {G = G} {H} f g) ⁻¹
  UHom-⁻¹ g = ap (conj (snd f)) (ap-⁻¹ (fst f) g) · conj-⁻¹ (snd f) (ap (fst f) g)

  UHom-· : (h g : U G) → UHom {G = G} {H} f (g · h) ≡ UHom {G = G} {H} f g · UHom {G = G} {H} f h
  UHom-· h g = ap (conj (snd f)) (ap-· (fst f) h g) · conj-· (snd f) (ap (fst f) h) (ap (fst f) g)

------------------------------------------------------------------------
-- Monomorphisms (Definition 5.3.13)

isMono : {G : Group ℓ} {H : Group ℓ'} → Hom G H → Universe (ℓ ⊔ ℓ')
isMono {G = G} {H} f = isInjection (UHom {G = G} {H} f)

-- Lemma (before Def. 5.3.13, via Corollary 2.17.9(2)):  mono ⇔ set bundle.
-- Note that  UHom f ≡ conj f_pt ∘ ap f  holds definitionally.
module _ {G : Group ℓ} {H : Group ℓ'} (f : Hom G H) where

  setBundle→mono : isSetBundle (fst f) → isMono {G = G} {H} f
  setBundle→mono S = inj-postcomp← (isEquiv-conj (snd f)) (ap (fst f))
    (setBundle→ap-fibers-prop (fst f) S (sh G) (sh G))

  mono→setBundle : isMono {G = G} {H} f → isSetBundle (fst f)
  mono→setBundle M = conn-ap-fibers-prop→setBundle (fst f) (sh G) (conn G)
    (inj-postcomp→ (isEquiv-conj (snd f)) (ap (fst f)) M)

------------------------------------------------------------------------
-- Permutation groups Σ_S :≡ Aut_Set(S), with BΣ_S ≡ Set_(S)

Sym : hSet → Group (lsuc lzero)
Sym S = group Set⟨ S ⟩ (Set⟨⟩-pt S) (isConnected-Set⟨⟩ S) (isGrpd-Set⟨⟩ S)

-- U Σ_S ≃ (S ≡ S) ≃ (S ≃ S)
UΣ≃ : (S : hSet) → U (Sym S) ≃ (fst S ≃ fst S)
UΣ≃ S = (idtoeqv , univalence) ≃∘ hSet-path≃ ≃∘ Set⟨⟩-path≃

toPerm : {S : hSet} → U (Sym S) → fst S → fst S
toPerm {S} ω = fst (fst (UΣ≃ S) ω)

-- under this identification, concatenation becomes composition
toPerm-· : {S : hSet} (ω' ω : U (Sym S)) (x : fst S)
         → toPerm {S} (ω · ω') x ≡ toPerm {S} ω' (toPerm {S} ω x)
toPerm-· ω' ω x =
     happly (idtoeqv-coe (ap fst (ap fst (ω · ω')))) x
   · ap (λ q → coe q x) (ap (ap fst) (ap-· fst ω' ω) · ap-· fst (ap fst ω') (ap fst ω))
   · coe-· (ap fst (ap fst ω')) (ap fst (ap fst ω)) x
   · ap (coe (ap fst (ap fst ω'))) (happly (idtoeqv-coe (ap fst (ap fst ω))) x ⁻¹)
   · happly (idtoeqv-coe (ap fst (ap fst ω'))) _ ⁻¹
