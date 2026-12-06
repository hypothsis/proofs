/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1967_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1967_a3.lean. -/
import Mathlib

open Polynomial

namespace PutnamBench

noncomputable abbrev putnam_1967_a3_solution : ℕ :=
  5

theorem putnam_1967_a3 :
    IsLeast
      {a | ∃ P : Polynomial ℤ,
        P.degree = 2 ∧
        (∃ z1 z2 : Set.Ioo (0 : ℝ) 1, z1 ≠ z2 ∧ aeval (z1 : ℝ) P = 0 ∧ aeval (z2 : ℝ) P = 0) ∧
        P.coeff 2 = a ∧ a > 0}
      putnam_1967_a3_solution :=
  sorry

end PutnamBench
