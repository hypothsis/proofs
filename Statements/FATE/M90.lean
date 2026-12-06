/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/90.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M90. -/
import Mathlib

namespace FATE.M90

/--
If $G$ is a group and $G / Z(G)$ is cyclic, where $Z(G)$ denotes the center of $G$,
prove that $G$ is abelian; that is, $G=Z(G)$.
-/
theorem comm_of_isCyclic_center_quotient {G : Type} [Group G]
    (h : IsCyclic (G ⧸ (Subgroup.center G))) : ∀ a b : G, a * b = b * a := by
  sorry

end FATE.M90
