/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2010_b4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2010_b4.lean. -/
import Mathlib

open Filter Topology Set

namespace PutnamBench

noncomputable abbrev putnam_2010_b4_solution : Set (Polynomial ℝ × Polynomial ℝ) :=
  {(p, q) : Polynomial ℝ × Polynomial ℝ | p.degree ≤ 1 ∧ q.degree ≤ 1 ∧ p.coeff 0 * q.coeff 1 - p.coeff 1 * q.coeff 0 = 1}

theorem putnam_2010_b4 (p q : Polynomial ℝ)
: (∀ x : ℝ, p.eval x * q.eval (x + 1) - p.eval (x + 1) * q.eval x = 1) ↔ (p, q) ∈ putnam_2010_b4_solution :=
  sorry

end PutnamBench
