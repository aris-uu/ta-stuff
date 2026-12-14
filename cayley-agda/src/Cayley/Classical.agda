{-# OPTIONS --without-K --exact-split #-}

-- From Theorem 5.6.1 to the classical statement (Corollary "Classical Cayley", part 3):
-- the image of Uρ is a subset of Sym(UG), closed under id, composition and
-- inverses, consisting of the maps x ↦ g⁻¹ · x (left multiplication by the inverse;
-- right multiplication x ↦ x · g⁻¹ in the book's order), and UG is in
-- multiplication-preserving bijection with it.

open import Foundations.Base
open import Groups.Group

module Cayley.Classical (G : Group lzero) where

open import Foundations.Paths
open import Foundations.Equiv
open import Foundations.HLevels
open import Cayley.Rho G
open import Cayley.Proof1 G using (cayley₁)

private
  ρ-refl = UHom-refl {G = G} {H = Σ-UG} ρ
  ρ-⁻¹   = UHom-⁻¹   {G = G} {H = Σ-UG} ρ
  ρ-·    = UHom-·    {G = G} {H = Σ-UG} ρ

-- Im(Uρ) :≡ Σ π, (Uρ)⁻¹(π); no truncation is needed since the fibers are propositions
Im : Type₁
Im = Σ[ π ∈ U Σ-UG ] fiber Uρ π

isSet-Im : isSet Im
isSet-Im = isSet-subtype (isSet-U Σ-UG) cayley₁

Im-id : fiber Uρ refl
Im-id = refl , ρ-refl ⁻¹

Im-· : {π' π : U Σ-UG} → fiber Uρ π' → fiber Uρ π → fiber Uρ (π · π')
Im-· {π'} {π} (g' , p') (g , p) = g · g' , ap-l π p' · ap-r (Uρ g') p · ρ-· g' g ⁻¹

Im-⁻¹ : {π : U Σ-UG} → fiber Uρ π → fiber Uρ (π ⁻¹)
Im-⁻¹ (g , p) = g ⁻¹ , ap _⁻¹ p · ρ-⁻¹ g ⁻¹

-- the elements of the image are the right multiplications by inverses
Im-formula : ((π , g , p) : Im) (x : U G) → toPerm {UGset} π x ≡ g ⁻¹ · x
Im-formula (π , g , p) x = ap (λ ω → toPerm {UGset} ω x) p · Uρ-formula g x

-- the corestriction UG → Im(Uρ) is a bijection preserving multiplication
cores : U G → Im
cores g = Uρ g , g , refl

cores-isEquiv : isEquiv cores
cores-isEquiv = qinv→isEquiv (λ { (π , g , p) → g }) (λ g → refl)
  λ { (π , g , p) → Σ≡Prop cayley₁ (p ⁻¹) }

cores-· : (h g : U G) → fst (cores (g · h)) ≡ fst (cores g) · fst (cores h)
cores-· = ρ-·
