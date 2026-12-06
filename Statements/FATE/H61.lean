/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/61.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H61. -/
import Mathlib

namespace FATE.H61

open Polynomial
/--
Prove that the polynomial $x^4+1$ is not irreducible over any field of positive characteristic.
-/
theorem not_irreducible_X_pow_four_add_one {F : Type} [Field F] {p : ℕ} [Fact p.Prime]
    [CharP F p] : ¬ Irreducible (X ^ 4 + C 1 : F[X]) := by
  sorry

end FATE.H61
