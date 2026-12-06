/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/110.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M110. -/
import Mathlib

namespace FATE.M110

/--
If $R$ is a ring and $e \in R$ is such that $e^{2}=e$, show that $(x e-e x e)^{2}=0$ for
every $x \in R$.
-/
theorem pow_two_zero_of_relations {R : Type*} [Ring R] (e : R) (h : e * e = e) :
    ∀ x : R, (x * e - e * x * e) ^ 2 = 0 := by
  sorry

end FATE.M110
