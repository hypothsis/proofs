/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/61.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M61. -/
import Mathlib

namespace FATE.M61

/--
Show that an intersection of normal subgroups of a group $G$ is again a normal subgroup of $G$.
-/
theorem Subgroup.inf_normal_of_normal {G : Type*} [Group G]
    (M : Subgroup G) [hM : M.Normal] (N : Subgroup G) [hN: N.Normal] :
    (M ⊓ N).Normal := by
  sorry

end FATE.M61
