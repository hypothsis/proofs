/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/143.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M143. -/
import Mathlib

namespace FATE.M143

/--
Let $G$ be a group, and $a, b \in G$. For any positive integer $n$ we define $a$ has an
$n$th root in $G$ if $a=z^{n}$ for some $z \in G$.
Prove the following: If $a^{3}=e$, then $a$ has a square root.
-/
theorem isSquare_of_pow_three_eq_one {G : Type} [Group G] (a : G) (h : a ^ 3 = 1) :
    ∃ x : G, x ^ 2 = a := by
  sorry

end FATE.M143
