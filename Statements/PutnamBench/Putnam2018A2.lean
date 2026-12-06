/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2018_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2018_a2.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_2018_a2_solution : ℕ → ℝ :=
  (fun n : ℕ => if n = 1 then 1 else -1)

theorem putnam_2018_a2 (n : ℕ)
(S : Fin (2 ^ n - 1) → Set ℕ)
(M : Matrix (Fin (2 ^ n - 1)) (Fin (2 ^ n - 1)) ℝ)
(npos : n ≥ 1)
(hS : Set.range S = (Set.Icc 1 n).powerset \ {∅})
(hM : ∀ i j, M i j = if (S i ∩ S j = ∅) = True then 0 else 1) :
M.det = putnam_2018_a2_solution n :=
  sorry

end PutnamBench
