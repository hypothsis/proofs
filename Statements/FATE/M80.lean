/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/80.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M80. -/
import Mathlib

namespace FATE.M80

/--
Show that an $r$-cycle is an even permutation if and only if $r$ is odd.
-/
theorem isCycle_sign_one_iff_odd {α : Type*} [Fintype α] [DecidableEq α] (r : ℕ) {σ : Equiv.Perm α}
    (h1 : σ.IsCycle) (h2 : σ.support.card = r) : Equiv.Perm.sign σ = 1 ↔ Odd (r) := by
  sorry

end FATE.M80
