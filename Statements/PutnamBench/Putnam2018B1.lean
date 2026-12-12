/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2018_b1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2018_b1.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_2018_b1_solution : Set (Fin 2 → ℤ) :=
  {v : Fin 2 → ℤ | ∃ b : ℤ, 0 ≤ b ∧ b ≤ 100 ∧ Even b ∧ v = ![1, b]}

theorem putnam_2018_b1 (P Pvdiff : Finset (Fin 2 → ℤ))
(v : Fin 2 → ℤ)
(hP : P = {v' : Fin 2 → ℤ | 0 ≤ v' 0 ∧ v' 0 ≤ 2 ∧ 0 ≤ v' 1 ∧ v' 1 ≤ 100})
(hPvdiff : Pvdiff = P \ ({v} : Finset (Fin 2 → ℤ)))
: (v ∈ P ∧ (∃ Q R : Finset (Fin 2 → ℤ),
    (Q ∪ R = Pvdiff) ∧ (Q ∩ R = ∅) ∧ (Q.card = R.card) ∧
    (∑ q ∈ Q, q 0 = ∑ r ∈ R, r 0) ∧ (∑ q ∈ Q, q 1 = ∑ r ∈ R, r 1)))
  ↔ v ∈ putnam_2018_b1_solution :=
  sorry

end PutnamBench
