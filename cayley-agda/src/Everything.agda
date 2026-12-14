{-# OPTIONS --without-K --exact-split #-}

-- Cayley's theorem in univalent mathematics (Symmetry, Theorem 5.6.1),
-- formalised from scratch in Agda with --without-K (no cubical, no libraries).
--
-- Axioms (all in Foundations.Univalence / Foundations.Truncation):
--   funext-axiom   : happly is an equivalence
--   univalence     : idtoeqv is an equivalence (for Type)
--   ∥_∥, ∣_∣, ∥∥-isProp, ∥∥-rec : propositional truncation as a postulated HIT

module Everything where

-- Chapter 2: foundations
import Foundations.Base
import Foundations.Paths
import Foundations.Equiv
import Foundations.Univalence
import Foundations.HLevels
import Foundations.Truncation
import Foundations.Injections
import Foundations.SetUniverse
import Foundations.Pointed
import Foundations.Yoneda      -- type-theoretic Yoneda lemma (Ex 3.5.4)

-- Chapters 4, 5: groups, homomorphisms, torsors
import Groups.Group
import Groups.Torsor
import Groups.YonedaAlt       -- second proof of Lemma 5.5.6, via Ex 3.5.4

-- §5.6: the regular representation and Cayley's theorem
import Cayley.Rho
import Cayley.Proof1   -- via torsors (the book's proof)
import Cayley.Proof2   -- via the fibers (Remark 5.6.2)
import Cayley.Proof3   -- direct computation
import Cayley.Classical
import Cayley

open import Foundations.Base
open import Groups.Group
open import Cayley.Rho using (Σ-UG; ρ)

-- Theorem 5.6.1, all three proofs side by side
cayley-torsor cayley-fiber cayley-direct
  : (G : Group lzero) → isMono {G = G} {H = Σ-UG G} (ρ G)
cayley-torsor = Cayley.Proof1.cayley₁
cayley-fiber  = Cayley.Proof2.cayley₂
cayley-direct = Cayley.Proof3.cayley₃
