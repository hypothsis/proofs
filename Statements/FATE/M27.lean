/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/27.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M27. -/
import Mathlib

namespace FATE.M27

open Polynomial

/--
If $D$ is an integral domain but not a field, then the polynomial ring $D[x]$ is not a principal
ideal domain (PID).
-/
theorem Polynomial.not_isPrincipalIdealRing {D : Type*} [CommRing D] [IsDomain D] (not_field : ¬ IsField D) : ¬ (IsPrincipalIdealRing D[X]) := by
  sorry

end FATE.M27
