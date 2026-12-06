/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/55.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M55. -/
import Mathlib

namespace FATE.M55

/--
Show that a group with no proper nontrivial subgroups is cyclic.
-/
theorem isCyclic_of_subgroup_eq_bot_or_top {G : Type*} [Group G]
    (h : ∀ H : Subgroup G, H = ⊥ ∨ H = ⊤) : IsCyclic G := by
  sorry

end FATE.M55
