/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/134.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M134. -/
import Mathlib

namespace FATE.M134

/--
Show that if $H$ is a normal subgroup of $G$ and $H$ is a $p$-group, then $H$ is contained in
every Sylow $p$-subgroup of $G$.
-/
theorem Sylow.le_of_normal {G : Type*} [Group G] [Finite G] (H : Subgroup G) [H.Normal] (p : ℕ)
    (hp : p.Prime) (hH : IsPGroup p H) (P : Sylow p G) : H ≤ P := by
  sorry

end FATE.M134
