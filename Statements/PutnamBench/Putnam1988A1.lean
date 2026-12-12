/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1988_a1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1988_a1.lean. -/
import Mathlib

open MeasureTheory

namespace PutnamBench

noncomputable abbrev putnam_1988_a1_solution : ℝ :=
  6

theorem putnam_1988_a1 (R : Set (Fin 2 → ℝ))
    (hR : R = {p | |p 0| - |p 1| ≤ 1 ∧ |p 1| ≤ 1}) :
    (volume R).toReal = putnam_1988_a1_solution :=
  sorry

end PutnamBench
