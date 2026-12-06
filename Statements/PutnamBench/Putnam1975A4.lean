/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1975_a4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1975_a4.lean. -/
import Mathlib

open Polynomial Real Complex

namespace PutnamBench

noncomputable abbrev putnam_1975_a4_solution : ℕ → Polynomial ℤ :=
  fun m => ∑ j ∈ Finset.range ((m - 1) / 2), Polynomial.X ^ (2 * j + 1)

theorem putnam_1975_a4 (m : ℕ)
(hm : Odd m ∧ m > 1)
(θ : ℂ)
(hθ : θ = cexp (2 * Real.pi * I / (2 * m)))
: 1/(1 - θ) = Polynomial.aeval θ (putnam_1975_a4_solution m) :=
  sorry

end PutnamBench
