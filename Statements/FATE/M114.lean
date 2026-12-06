/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/114.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M114. -/
import Mathlib

namespace FATE.M114

/--
If $H$ and $K$ are subgroups of a group $G$, then $H \cup K$ cannot be a subgroup
unless $H \subseteq K$ or $K \subseteq H$.
-/
theorem union_subgroup_iff_le {G : Type*} [Group G] {A B : Subgroup G} :
    (∃ C : Subgroup G , C = (A ∪ B : Set G)) ↔ A ≤ B ∨ B ≤ A := by
  sorry

end FATE.M114
