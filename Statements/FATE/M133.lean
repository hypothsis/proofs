/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/133.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M133. -/
import Mathlib

namespace FATE.M133

open Polynomial

/--
$\mathbb{Q}[x] /\left\langle x^{2}-5 x+6\right\rangle$ is not a field.
-/
theorem not_isField_quotient_ideal_span : ¬ IsField (ℚ[X] ⧸ Ideal.span {(X ^ 2 - 5 * X + 6 : ℚ[X])}) := by
  sorry

end FATE.M133
