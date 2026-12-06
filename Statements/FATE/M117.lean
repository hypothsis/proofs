/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/117.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M117. -/
import Mathlib

namespace FATE.M117

/--
Let $R$ be a commutative ring, and suppose $a^2=b^3=0$ for some $a, b \in R$. Show that $(a+b)^4 = 0$.
-/
theorem add_pow_four_eq_zero {R : Type*} [CommRing R] (a b : R)
    (h1 : a ^ 2 = 0) (h2 : b ^ 3 = 0) : (a + b) ^ 4 = 0 := by
  sorry

end FATE.M117
