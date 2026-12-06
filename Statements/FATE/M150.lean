/- From FATE (https://github.com/frenzymath, commit 4eb33c8ccd0ff058b461cd763cc406509129743f), FATEM/150.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.M150. -/
import Mathlib

namespace FATE.M150

/--
Show that $m \mathbb{Z}$ is a subgroup of $n \mathbb{Z}$ if and only if $n$ divides $m$.
-/
theorem zmultiples_le_iff_dvd (m n : ℤ) :
    (AddSubgroup.zmultiples m : Set ℤ) ≤ AddSubgroup.zmultiples n ↔ n ∣ m := by
  sorry

end FATE.M150
