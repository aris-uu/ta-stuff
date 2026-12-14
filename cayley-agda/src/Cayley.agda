{-# OPTIONS --without-K --exact-split #-}

-- Theorem 5.6.1 (Cayley).  For any group G, the regular representation
--   ρ_G : Hom(G, Σ_UG),   Bρ_G(z) :≡ (z ≡ sh_G),
-- is a monomorphism: "any symmetry is a symmetry in Set".

module Cayley where

open import Foundations.Base
open import Groups.Group
open import Cayley.Rho using (Σ-UG; ρ)
open import Cayley.Proof1 using (cayley₁)

cayley : (G : Group lzero) → isMono {G = G} {H = Σ-UG G} (ρ G)
cayley = cayley₁
