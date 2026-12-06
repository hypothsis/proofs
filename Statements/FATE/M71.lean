/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/71.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M71. -/
import Mathlib

namespace FATE.M71

/--
Prove that every subgroup of a cyclic group is cyclic.
-/
theorem subgroup_isCyclic_of_isCyclic {G : Type*} [Group G] {H : Subgroup G} (h : IsCyclic G) :
    IsCyclic H := by
  sorry

end FATE.M71
