/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/13.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M13. -/
import Mathlib

namespace FATE.M13

/--
Let $R$ be a ring, and suppose that $a^3=a, \forall a\in R$. Prove that $R$ is commutative.
-/
theorem commutative_of_relations {R : Type*} [Ring R] : (∀ a : R, a ^ 3 = a) →
    ∀ (a b : R), a * b = b * a := by
  sorry

end FATE.M13
