/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/30.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M30. -/
import Mathlib

namespace FATE.M30

open Classical

/--
The order of a permutation is equal to the least common multiple of the lengths of its disjoint cycles
in the cycle decomposition.
-/
theorem lcm_eq_orderOf {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α) :
    σ.cycleType.lcm = orderOf σ := by
  sorry

end FATE.M30
