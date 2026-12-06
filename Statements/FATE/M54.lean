/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/54.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M54. -/
import Mathlib

namespace FATE.M54

/--
Prove that if $G$ is a cyclic group and $|G| \geq 3$, then $G$ has at least 2 generators.
-/
theorem exist_two_generators {G : Type*} [Group G] [Fintype G] [hc : IsCyclic G]
    (h : Fintype.card G ≥ 3) :
    ∃ g₁ g₂ : G, g₁ ≠ g₂ ∧ Subgroup.zpowers g₁ = ⊤ ∧ Subgroup.zpowers g₂ = ⊤ := by
  sorry

end FATE.M54
