/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/130.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M130. -/
import Mathlib

namespace FATE.M130

/--
Let $G$ be a group, and $A$ is a subgroup of $G$. Show that $Z(G) \leq N_{G}(A)$.
-/
theorem subgroup_center_le_normalizer {G : Type*} [Group G] (A : Subgroup G) :
    (Subgroup.center G) ≤ (Subgroup.normalizer A) := by
  sorry

end FATE.M130
