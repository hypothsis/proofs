/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/118.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M118. -/
import Mathlib

namespace FATE.M118

/--
Let $R$ be a commutative ring. $a,b\in R$ are nilpotent. Prove that $a+b$ is also nilpotent.
-/
theorem isNilpotent_add_of_isNilpotent {R : Type*} [CommRing  R] (a b : R)
    {h₁ : IsNilpotent a} {h₂ : IsNilpotent b}: IsNilpotent (a + b) := by
  sorry

end FATE.M118
