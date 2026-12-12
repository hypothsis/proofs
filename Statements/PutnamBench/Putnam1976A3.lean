/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1976_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1976_a3.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_1976_a3_solution : Set (ℕ × ℕ × ℕ × ℕ) :=
  {(3, 2, 2, 3), (2, 3, 3, 2)}

theorem putnam_1976_a3 : {(p, r, q, s) : ℕ × ℕ × ℕ × ℕ | Nat.Prime p ∧ Nat.Prime q ∧ r > 1 ∧ s > 1 ∧ |(p^r : ℤ) - q^s| = 1} = putnam_1976_a3_solution :=
  sorry

end PutnamBench
