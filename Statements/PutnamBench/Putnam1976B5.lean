/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1976_b5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1976_b5.lean. -/
import Mathlib

open Polynomial Filter Topology ProbabilityTheory MeasureTheory

namespace PutnamBench

noncomputable abbrev putnam_1976_b5_solution : ℕ → Polynomial ℤ :=
  fun n => C (Nat.factorial n)

theorem putnam_1976_b5 : ∀ n : ℕ, ∑ k ∈ Finset.range (n + 1), C ((-(1 : ℤ))^k * Nat.choose n k) * (X - (C (k : ℤ)))^n = putnam_1976_b5_solution n :=
  sorry

end PutnamBench
