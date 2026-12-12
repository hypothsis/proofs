/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1985_a1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1985_a1.lean. -/
import Mathlib

open Set

namespace PutnamBench

noncomputable abbrev putnam_1985_a1_solution : ℕ × ℕ × ℕ × ℕ :=
  (10, 10, 0, 0)

theorem putnam_1985_a1 :
  let (a, b, c, d) := putnam_1985_a1_solution;
  {(A1, A2, A3) : Set ℤ × Set ℤ × Set ℤ | A1 ∪ A2 ∪ A3 = Icc 1 10 ∧ A1 ∩ A2 ∩ A3 = ∅}.ncard = 2 ^ a * 3 ^ b * 5 ^ c * 7 ^ d :=
  sorry

end PutnamBench
