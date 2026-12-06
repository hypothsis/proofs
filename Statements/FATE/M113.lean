/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/113.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M113. -/
import Mathlib

namespace FATE.M113

open Polynomial

/--
Show that for every positive integer $n$, $X^n -2$ is an irreducible polynomial over the integers.
-/
theorem irreducible_X_pow_n_minus_two (n : ℕ) (npos : 1 ≤ n) : Irreducible (X ^ n - 2 : ℤ[X]) := by
  sorry

end FATE.M113
