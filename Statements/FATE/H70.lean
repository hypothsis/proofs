/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/70.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H70. -/
import Mathlib

namespace FATE.H70

open Polynomial

/--
Show that $\mathbb{Z}[X]/(x^2+4)$ is not integrally closed.
-/
theorem not_isIntegrallyClosed_adjoinRoot_pow_two_add_four :
    ¬ IsIntegrallyClosed (AdjoinRoot (X ^ 2 + C 4 : ℤ[X])) := by
  sorry

end FATE.H70
