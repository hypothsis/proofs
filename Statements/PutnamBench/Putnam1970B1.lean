/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1970_b1.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1970_b1.lean. -/
import Mathlib

open Metric Set EuclideanGeometry Filter Topology

namespace PutnamBench

noncomputable abbrev putnam_1970_b1_solution : ℝ :=
  Real.exp (2 * Real.log 5 - 4 + 2 * Real.arctan 2)

theorem putnam_1970_b1 : Tendsto (fun n => 1/(n^4) * ∏ i ∈ Finset.Icc (1 : ℤ) (2*n), ((n^2 + i^2) : ℝ)^((1 : ℝ)/n)) atTop (𝓝 putnam_1970_b1_solution) :=
  sorry

end PutnamBench
