/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2024_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2024_a2.lean. -/
import Mathlib

open Polynomial

namespace PutnamBench

noncomputable abbrev putnam_2024_a2_solution : Set ℝ[X] :=
  {s • X + C a | (s : ℤˣ) (a : ℝ)}

theorem putnam_2024_a2 :
    { p : Polynomial ℝ | ∃ (q : Polynomial ℝ),
      ∀ x, p.eval (p.eval x) - x = (p.eval x - x) ^ 2 * q.eval x } = putnam_2024_a2_solution :=
  sorry

end PutnamBench
