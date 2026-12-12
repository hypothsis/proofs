/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1964_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1964_a2.lean. -/
import Mathlib

open Set

namespace PutnamBench

-- Note: uses (ℝ → ℝ) instead of (Icc 0 1 → ℝ)
noncomputable abbrev putnam_1964_a2_solution : ℝ → Set (ℝ → ℝ) :=
  fun _ ↦ ∅

theorem putnam_1964_a2 (α : ℝ)
: (putnam_1964_a2_solution α = {f : ℝ → ℝ | (∀ x ∈ Icc 0 1, f x > 0) ∧ ContinuousOn f (Icc 0 1) ∧ ∫ x in (0)..1, f x = 1 ∧ ∫ x in (0)..1, x * f x = α ∧ ∫ x in (0)..1, x^2 * f x = α^2}) :=
  sorry

end PutnamBench
