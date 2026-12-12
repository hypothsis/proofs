/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1986_b2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1986_b2.lean. -/
import Mathlib

open  Real Equiv

namespace PutnamBench

noncomputable abbrev putnam_1986_b2_solution : Finset (ℂ × ℂ × ℂ) :=
  {(0, 0, 0), (0, -1, 1), (1, 0, -1), (-1, 1, 0)}

theorem putnam_1986_b2 : ({T : ℂ × ℂ × ℂ | ∃ x y z : ℂ, T = (x - y, y - z, z - x) ∧ x * (x - 1) + 2 * y * z = y * (y - 1) + 2 * z * x ∧ y * (y - 1) + 2 * z * x = z * (z - 1) + 2 * x * y} = putnam_1986_b2_solution) :=
  sorry

end PutnamBench
