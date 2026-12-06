/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/4.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M4. -/
import Mathlib

namespace FATE.M4

/--
Let $\phi: G \rightarrow G^{\prime}$ be a group homomorphism. Show that $ab\in \operatorname{Ker}\phi$ if and only if $ba\in \operatorname{Ker}\phi$.
-/
theorem mul_mem_ker_comm {G G' : Type*} [Group G] [Group G'] (f : G →* G') {a b : G} :
    (a * b ∈ f.ker)  ↔ (b * a ∈ f.ker) := by
  sorry

end FATE.M4
