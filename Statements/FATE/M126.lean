/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/126.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M126. -/
import Mathlib

namespace FATE.M126

/--
Suppose $N \triangleleft G, N \cap[G, G]=\{1\}$. Then $N \leqslant Z(G)$.
-/
theorem le_center_of_inf_commutator_eq_bot {G : Type*} [Group G] (N : Subgroup G) [hN : N.Normal]
    (h : N ⊓ (commutator G) = ⊥) : N ≤ Subgroup.center G := by
  sorry

end FATE.M126
