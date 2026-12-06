/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/74.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M74. -/
import Mathlib

namespace FATE.M74

/--
Show that if $G$ is a group and $H_{1}, H_{2}$ are proper subgroups, then it is impossible that $G=H_{1} \cup H_{2}$.
-/
theorem Subgroup.union_neq_top {G : Type*} [Group G] (H₁ H₂ : Subgroup G) (p₁ : H₁ ≠ ⊤) (p₂ : H₂ ≠ ⊤) :
    ¬ (H₁.carrier ∪ H₂.carrier = ⊤) := by
  sorry

end FATE.M74
