/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/11.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M11. -/
import Mathlib

namespace FATE.M11

/--
In any ring $R$ and $a,b,c\in R$, $a(b-c)=a b-a c$ and $(b-c) a=b a-c a$.
-/
theorem mul_sub_and_sub_mul {R : Type*} [Ring R] (a b c : R) :
    a * (b - c) = a * b - a * c ∧ (b - c) * a = b * a - c * a := by
  sorry

end FATE.M11
