/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/111.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M111. -/
import Mathlib

namespace FATE.M111

/--
If $a^{2}=0$ in $R$, show that $a x+x a$ commutes with $a$.
-/
theorem commute_of_pow_two_zero (R : Type) [Ring R] (a : R) (h : a ^ 2 = 0) :
    ∀ x : R, Commute (a * x + x * a) a := by
  sorry

end FATE.M111
