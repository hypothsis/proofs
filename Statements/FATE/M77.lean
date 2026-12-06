/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/77.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M77. -/
import Mathlib

namespace FATE.M77

/--
Suppose that $G$ is an infinite group, and $H$ is a subgroup of $G$ with finitely many elements.
Then there are infinitly many distinct cosets of $H$.
-/
theorem quotient_infinite {G : Type*} [Group G] (H : Subgroup G)
    (hH : Finite H) (hG : Infinite G) : Infinite (G ⧸ H) := by
  sorry

end FATE.M77
