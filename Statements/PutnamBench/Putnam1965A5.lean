/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1965_a5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1965_a5.lean. -/
import Mathlib

open EuclideanGeometry Topology Filter Complex

namespace PutnamBench

noncomputable abbrev putnam_1965_a5_solution : ℕ → ℕ :=
  fun n => 2^(n - 1)

theorem putnam_1965_a5 : ∀ n > 0, {p ∈ permsOfFinset (Finset.Icc 1 n) | ∀ m ∈ Finset.Icc 2 n, ∃ k ∈ Finset.Ico 1 m, p m = p k + 1 ∨ p m = p k - 1}.card = putnam_1965_a5_solution n :=
  sorry

end PutnamBench
