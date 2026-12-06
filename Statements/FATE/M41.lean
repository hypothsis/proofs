/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/41.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M41. -/
import Mathlib

namespace FATE.M41

/--
Suppose $g=(a, b) \in G \times H$, where $a$ has order $m$ and $b$ has order $n$.
Prove that $\operatorname{ord}(g)=\operatorname{LCM}(m,n)$.
-/
theorem orderOf_prod {G H : Type*} [Group G] [Group H] {a : G} {b : H} :
    orderOf (a, b) = Nat.lcm (orderOf a) (orderOf b) := by
  sorry

end FATE.M41
