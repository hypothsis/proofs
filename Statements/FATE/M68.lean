/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/68.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M68. -/
import Mathlib

namespace FATE.M68

/--
Show that the order of $g^{-1}$ is the same as $g$.
-/
theorem orderOf_inv_eq_orderOf {G : Type*} [Group G] (a : G) : orderOf a = orderOf (a⁻¹) := by
  sorry

end FATE.M68
