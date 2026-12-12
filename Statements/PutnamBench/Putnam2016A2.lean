/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2016_a2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2016_a2.lean. -/
import Mathlib

open Polynomial Filter Topology Real Set Nat

namespace PutnamBench

noncomputable abbrev putnam_2016_a2_solution : ℝ :=
  (3 + √ 5) / 2

theorem putnam_2016_a2 (M : ℕ → ℕ)
    (hM : ∀ n > 0, IsGreatest {m | 0 < m ∧ (m - 1).choose n < m.choose (n - 1)} (M n)) :
    Tendsto (fun n ↦ M n / (n : ℝ)) atTop (𝓝 putnam_2016_a2_solution) :=
  sorry

end PutnamBench
