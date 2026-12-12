/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1989_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1989_a2.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_1989_a2_solution : ℝ → ℝ → ℝ :=
  (fun a b : ℝ => (Real.exp (a ^ 2 * b ^ 2) - 1) / (a * b))

theorem putnam_1989_a2 (a b : ℝ)
(abpos : a > 0 ∧ b > 0)
: ∫ x in Set.Ioo 0 a, ∫ y in Set.Ioo 0 b, Real.exp (max (b ^ 2 * x ^ 2) (a ^ 2 * y ^ 2)) = putnam_1989_a2_solution a b :=
  sorry

end PutnamBench
