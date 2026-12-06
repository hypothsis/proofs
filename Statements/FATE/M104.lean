/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/104.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M104. -/
import Mathlib

namespace FATE.M104

/--
If $N \triangleleft G$, let $B(N)=\{x \in G \mid x a=a x$ for all $a \in N\}$.
Prove that $B(N) \triangleleft G$.
-/
theorem centralizer_normal (G : Type) [Group G] (N : Subgroup G) [nh : N.Normal] :
    (Subgroup.centralizer (N : Set G)).Normal := by
  sorry

end FATE.M104
