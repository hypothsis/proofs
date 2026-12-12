/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1968_b5.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1968_b5.lean. -/
import Mathlib

open Finset Polynomial Topology Filter Metric

namespace PutnamBench

noncomputable abbrev putnam_1968_b5_solution : ℕ → ℕ :=
  fun p => p^2 + p

theorem putnam_1968_b5 (p : ℕ)
(hp : Prime p)
: {M : Matrix (Fin 2) (Fin 2) (ZMod p) | M 0 0 + M 1 1 = 1 ∧ M 0 0 * M 1 1 - M 0 1 * M 1 0 = 0}.ncard = putnam_1968_b5_solution p :=
  sorry

end PutnamBench
