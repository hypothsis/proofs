/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/136.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M136. -/
import Mathlib

namespace FATE.M136

/--
If $a$ and $b$ are positive integers with $(a, b)=1$, and if $a b$ is a square,
prove that both $a$ and $b$ are squares.
-/
theorem isSquare_of_mul_isSquare_of_isCoprime {a b : ℤ} (hab : IsCoprime a b)
    (pos : a > 0 ∧ b > 0) (hn : IsSquare (a * b)) : IsSquare a ∧ IsSquare b := by
  sorry

end FATE.M136
