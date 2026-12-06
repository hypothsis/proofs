/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/48.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M48. -/
import Mathlib

namespace FATE.M48

/--
Suppose that $G$ is a group and $a, b \in G$ satisfy $a * b=b * a^{\prime}$ where as usual,
$a^{\prime}$ is the inverse for $a$. Prove that $b * a=a^{\prime} * b$.
-/
theorem relations_of_relations {G : Type*} [Group G] (a b : G) (h : a * b = b * a⁻¹) :
    b * a = a⁻¹ * b := by
  sorry

end FATE.M48
