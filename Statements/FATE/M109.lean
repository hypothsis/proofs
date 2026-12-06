/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/109.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M109. -/
import Mathlib

namespace FATE.M109

/--
If $R$ is an integral domain and $a b=a c$ for $a \neq 0, b, c \in R$, show that $b=c$.
-/
theorem mul_left_cancel_of_NoZeroDivisors {R :Type*} [Ring R] [NoZeroDivisors R]
    (a b c : R) (h₁ : ¬ a = 0 ∧ a * b = a * c) : b = c := by
  sorry

end FATE.M109
