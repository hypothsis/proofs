/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/107.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M107. -/
import Mathlib

namespace FATE.M107

/--
Prove that for any permutation $\sigma, \sigma \tau \sigma^{-1}$ is a transposition
if $\tau$ is a transposition.
-/
theorem cong_isSwap_of_Swap {α : Type*} [Fintype α] [DecidableEq α] (f : Equiv.Perm α) (g : Equiv.Perm α)
    (hg : Equiv.Perm.IsSwap g) : Equiv.Perm.IsSwap (f * g * f⁻¹) := by
  sorry

end FATE.M107
