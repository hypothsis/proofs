/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/127.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M127. -/
import Mathlib

namespace FATE.M127

/--
Let $G$ be a monoid with identity. An element $b \in G$ is the inverse of $a \in G$ if and only if
the following relations hold:
\[ a b a = a \quad \text{and} \quad a b^2 a = 1. \]
-/
theorem inverse_iff_relations {G : Type*} [Monoid G] (a b : G) :
    (b * a = 1 ∧ a * b = 1) ↔ (a * b * a = a ∧ a * b ^ 2 * a = 1) := by
  sorry

end FATE.M127
