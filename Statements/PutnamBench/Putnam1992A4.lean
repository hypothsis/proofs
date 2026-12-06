/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1992_a4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1992_a4.lean. -/
import Mathlib

open Topology Filter Nat Function

namespace PutnamBench

noncomputable abbrev putnam_1992_a4_solution : ℕ → ℝ :=
  fun k ↦ ite (Even k) ((-1) ^ (k / 2) * factorial k) 0

theorem putnam_1992_a4 (f : ℝ → ℝ)
(hfdiff : ContDiff ℝ ⊤ f)
(hf : ∀ n : ℕ, n > 0 → f (1 / n) = n ^ 2 / (n ^ 2 + 1))
: (∀ k : ℕ, k > 0 → iteratedDeriv k f 0 = putnam_1992_a4_solution k) :=
  sorry

end PutnamBench
