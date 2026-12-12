/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1984_b1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1984_b1.lean. -/
import Mathlib

open Topology Filter Nat

namespace PutnamBench

-- Note: This problem may have multiple correct answers.
noncomputable abbrev putnam_1984_b1_solution : Polynomial ℝ × Polynomial ℝ :=
  (Polynomial.X + 3, -Polynomial.X - 2)

theorem putnam_1984_b1 (f : ℕ → ℤ)
(hf : ∀ n > 0, f n = ∑ i : Set.Icc 1 n, ((i)! : ℤ))
: let (P, Q) := putnam_1984_b1_solution; ∀ n ≥ 1, f (n + 2) = P.eval (n : ℝ) * f (n + 1) + Q.eval (n : ℝ) * f n :=
  sorry

end PutnamBench
