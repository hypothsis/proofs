/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/64.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M64. -/
import Mathlib

namespace FATE.M64

/--
Suppose that $G$ is a group and $g, h \in G$. Prove that $g x=h$ has a unique solution;
likewise, prove that $x g=h$ has a unique solution.
-/
theorem existUnique_solution {G : Type*} [Group G] (g h : G) :
    ∃! x, g * x = h ∧ ∃! x, x * g = h := by
  sorry

end FATE.M64
