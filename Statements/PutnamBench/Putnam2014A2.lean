/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2014_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2014_a2.lean. -/
import Mathlib

open Topology Filter Nat

namespace PutnamBench

noncomputable abbrev putnam_2014_a2_solution : ℕ → ℝ :=
  (fun n : ℕ => (-1) ^ (n - 1) / ((n - 1)! * (n)!))

theorem putnam_2014_a2 (n : ℕ)
(A : Matrix (Fin n) (Fin n) ℝ)
(npos : n > 0)
(hA : ∀ i j : Fin n, A i j = 1 / min (i.1 + 1 : ℚ) (j.1 + 1))
: A.det = putnam_2014_a2_solution n :=
  sorry

end PutnamBench
