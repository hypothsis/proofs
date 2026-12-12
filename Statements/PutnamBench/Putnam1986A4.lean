/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1986_a4.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1986_a4.lean. -/
import Mathlib

open  Real Equiv

namespace PutnamBench

noncomputable abbrev putnam_1986_a4_solution : ℚ × ℚ × ℚ × ℚ × ℚ × ℚ × ℚ :=
  (1, 4, 2, 3, -4, 2, 1)

theorem putnam_1986_a4 (f : ℕ → ℕ)
  (hf : f = fun n ↦
    Set.ncard {A : Matrix (Fin n) (Fin n) ℤ |
    (∀ i j : Fin n, A i j ∈ ({-1, 0, 1} : Set ℤ)) ∧
    ∃ S : ℤ, ∀ ϕ : Perm (Fin n), ∑ i : Fin n, A i (ϕ i) = S}) :
  let (a1, b1, a2, b2, a3, b3, a4) := putnam_1986_a4_solution;
  (∀ n > 0, f n = a1 * b1 ^ n + a2 * b2 ^ n + a3 * b3 ^ n + a4) :=
  sorry

end PutnamBench
