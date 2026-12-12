/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1988_b5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1988_b5.lean. -/
import Mathlib

open Set Filter Topology

namespace PutnamBench

noncomputable abbrev putnam_1988_b5_solution : ℕ → ℕ :=
  (fun n : ℕ => 2 * n)

theorem putnam_1988_b5 (n : ℕ) (hn : n > 0)
    (Mn : Matrix (Fin (2 * n + 1)) (Fin (2 * n + 1)) ℝ)
    (Mnskewsymm : ∀ i j, Mn i j = -(Mn j i))
    (hMn1 : ∀ i j, (1 ≤ (i.1 : ℤ) - j.1 ∧ (i.1 : ℤ) - j.1 ≤ n) → Mn i j = 1)
    (hMnn1 : ∀ i j, (i.1 : ℤ) - j.1 > n → Mn i j = -1) :
    Mn.rank = putnam_1988_b5_solution n :=
  sorry

end PutnamBench
