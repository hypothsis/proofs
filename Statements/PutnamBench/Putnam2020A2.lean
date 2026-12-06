/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2020_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2020_a2.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_2020_a2_solution : ℕ → ℕ :=
  fun k ↦ 4 ^ k

theorem putnam_2020_a2 (k : ℕ)
: (∑ j ∈ Finset.Icc 0 k, 2 ^ (k - j) * Nat.choose (k + j) j = putnam_2020_a2_solution k) :=
  sorry

end PutnamBench
