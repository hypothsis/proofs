/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/116.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M116. -/
import Mathlib

namespace FATE.M116

/--
In any ring $R$ and $a,b\in R$, if $a b=-b a$, then $(a+b)^{2}=(a-b)^{2}=a^{2}+b^{2}$.
-/
theorem pow_add_pow_eq {R : Type*} (a b : R) [Ring R]
    (h : a * b = - (b * a)) :
    (a + b) ^ 2 = a ^ 2 + b ^ 2 ∧ (a - b) ^ 2 = a ^ 2 + b ^ 2  := by
  sorry

end FATE.M116
