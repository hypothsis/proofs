/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1975_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1975_a2.lean. -/
import Mathlib

open Polynomial

namespace PutnamBench

noncomputable abbrev putnam_1975_a2_solution : (ℝ × ℝ) → Prop :=
  fun (b, c) => c < 1 ∧ c - b > -1 ∧ c + b > -1

theorem putnam_1975_a2 : ∀ b c : ℝ, (∀ z : ℂ, (X^2 + (C (b : ℂ))*X + (C (c : ℂ)) : Polynomial ℂ).eval z = 0 → ‖z‖ < 1) ↔ putnam_1975_a2_solution (b, c) :=
  sorry

end PutnamBench
