/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/132.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M132. -/
import Mathlib

namespace FATE.M132

/--
Show that a ring $R$ has no nonzero nilpotent element if and only if 0 is the only solution
of $x^{2}=0$ in $R$.
-/
theorem has_no_nilpotent_iff_zero_of_pow_two_zero {R : Type*} [Ring R] :
    (∀ x : R, ∀ k : ℕ, x ≠ 0 → x ^ k ≠ 0) ↔ (∀ x : R, x ^ 2 = 0 → x = 0) := by
  sorry

end FATE.M132
