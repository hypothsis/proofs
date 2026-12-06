/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/62.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M62. -/
import Mathlib

namespace FATE.M62

open Pointwise

/--
Show that if $H$ and $K$ are normal subgroups of a group $G$ such that $H \cap K=\{e\}$, then
$h k=k h$ for all $h \in H$ and $k \in K$.
-/
theorem mul_comm_of_normal_inf_eq_bot {G : Type*} [Group G] (N K : Subgroup G)
    [nN : N.Normal] [nK : K.Normal] (h1 : N ⊓ K = ⊥)
    {n k : G} (nin : n ∈ N) (kin : k ∈ K) : n * k = k * n := by
  sorry

end FATE.M62
