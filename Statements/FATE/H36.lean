/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/36.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H36. -/
import Mathlib

namespace FATE.H36

open Polynomial IntermediateField

/--
Let $f(X)=X^4-X^2-1\in \mathbb{Q}[X]$, $K$ is the splitting field of $f$ over $\mathbb{Q}$,
prove that the number of intermediate fields of $K/\mathbb{Q}$ is 10.
-/
theorem card_intermediateField_splittingField_eq_ten :
    Nat.card (IntermediateField ℚ (X ^ 4 - X ^ 2 - 1 : ℚ[X]).SplittingField) = 10 := by
  sorry

end FATE.H36
