/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/86.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M86. -/
import Mathlib

namespace FATE.M86

/--
Let $G$ be a group of order 4. Prove that $G$ must be abelian.
-/
theorem commutative_of_card_eq_four {G : Type*} [Group G] [Fintype G] (h : Fintype.card G = 4) :
    ∀ a b : G, a * b = b * a := by
  sorry

end FATE.M86
