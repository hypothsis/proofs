/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/17.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H17. -/
import Mathlib

namespace FATE.H17

open Polynomial

/--
Prove that $\frac{x^{p}-1}{x-1}$ is irreducible in $\mathbb{Z}[x].$
-/
theorem irreducible_X_pow_p_sub_one_div_X_sub_one (p : ℕ) [hp : Fact (Nat.Prime p)] :
    Irreducible (((Polynomial.X : ℤ[X]) ^ p - 1) /ₘ (Polynomial.X - 1)) := by
  sorry

end FATE.H17
