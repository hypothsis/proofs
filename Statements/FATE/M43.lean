/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/43.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M43. -/
import Mathlib

namespace FATE.M43

/--
In a ring with unity, prove that if $a$ is nilpotent, then $a+1$ and $a-1$ are both invertible.
-/
theorem invertible_of_nilpotent {R : Type*} [Ring  R] (a : R) (h : IsNilpotent a) :
    IsUnit (1 + a) ∧ IsUnit (1 - a) := by
  sorry

end FATE.M43
