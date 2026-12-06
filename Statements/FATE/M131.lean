/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/131.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M131. -/
import Mathlib

namespace FATE.M131

/--
Let $H$ be a subgroup of order 2 in $G$. Show that $N_{G}(H)=C_{G}(H)$.
-/
theorem normalizer_eq_centralizer_of_subgroup_orderOf_two
    {G : Type*} [Group G] (H : Subgroup G) (h : Nat.card H = 2) :
    (Subgroup.center G) = (Subgroup.normalizer H) := by
  sorry

end FATE.M131
