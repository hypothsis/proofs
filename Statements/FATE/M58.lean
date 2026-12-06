/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/58.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M58. -/
import Mathlib

namespace FATE.M58

/--
Show that if $\sigma$ is a cycle of odd length, then $\sigma^{2}$ is a cycle.
-/
theorem Equiv.Perm.pow_two_isCycle_of_odd (n : ℕ) (f : Equiv.Perm (Fin n))
    (cyc : Equiv.Perm.IsCycle f) (oddcyc : Odd (orderOf f)) : Equiv.Perm.IsCycle (f ^ 2) := by
  sorry

end FATE.M58
