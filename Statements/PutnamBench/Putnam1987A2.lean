/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1987_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1987_a2.lean. -/
import Mathlib


namespace PutnamBench

noncomputable abbrev putnam_1987_a2_solution : ℕ :=
  1984

theorem putnam_1987_a2 (seqind seqsize f : ℕ → ℕ)
    (hseqind : seqind 1 = 1 ∧ ∀ i ≥ 2, seqind i = seqind (i - 1) + (Nat.digits 10 (i - 1)).length)
    (hseqsize : ∀ i ≥ 1, ∀ j : Fin ((Nat.digits 10 i).length), seqsize (seqind i + j) = (Nat.digits 10 i).length)
    (hf : ∀ n : ℕ, f n = seqsize (10 ^ n)) :
    f 1987 = putnam_1987_a2_solution :=
  sorry

end PutnamBench
