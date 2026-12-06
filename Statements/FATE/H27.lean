/- From FATE (https://github.com/frenzymath, commit 17967b3118082adfba7c5a5fc03b5f4a53717b59), FATEH/27.lean, under the MIT License (Copyright (c) 2025 FrenzyMath). Vendored by Thesis as FATE.H27. -/
import Mathlib

namespace FATE.H27

/--
Let $F$ be a field contained in the ring of $n \times n$ matrices over $\mathbb{Q}$.
Prove that $[F:\mathbb{Q}] \leq n$.
-/
theorem rank_le_of_subalgebra_matrix {n : ℕ} (F : Subalgebra ℚ (Matrix (Fin n) (Fin n) ℚ))
    (h : IsField F) : Module.rank ℚ F ≤ n := by
  sorry

end FATE.H27
