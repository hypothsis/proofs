/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/99.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H99. -/
import Mathlib

namespace FATE.H99

/--
For a commutative ring \(R\) and \(n \in \mathbb{N}\) such that \(2\) is invertible in \(R\).
If \(A \in SO(2n + 1,  R)\), then \(det(I - A) = 0\).
-/
theorem determinant_eq_zero (R : Type) [CommRing R] (n : ℕ) (h2_inv : IsUnit (2 : R))
    (A : Matrix.specialOrthogonalGroup (Fin (2 * n + 1)) R) : (1 - A.1).det = 0 := by
  sorry

end FATE.H99
