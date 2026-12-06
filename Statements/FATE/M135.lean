/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/135.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M135. -/
import Mathlib

namespace FATE.M135

open BigOperators

/--
Prove that $1^{3}+2^{3}+\cdots+n^{3}=\frac{1}{4} n^{4}+\frac{1}{2} n^{3}+\frac{1}{4} n^{2}$.
-/
theorem Finset.sum_cubic (n : ℕ) :
    ((∑ i ∈ Finset.range (n + 1), i ^ 3) : ℚ) =
    ((n : ℚ) ^ 4 / 4) + ((n : ℚ) ^ 3 / 2) + ((n : ℚ) ^ 2 / 4) := by
  sorry

end FATE.M135
