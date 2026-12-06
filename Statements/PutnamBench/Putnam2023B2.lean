/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2023_b2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2023_b2.lean. -/
import Mathlib

open Nat

namespace PutnamBench

noncomputable abbrev putnam_2023_b2_solution : ℕ :=
  3

theorem putnam_2023_b2 : sInf {(digits 2 (2023*n)).sum | n > 0} = putnam_2023_b2_solution :=
  sorry

end PutnamBench
