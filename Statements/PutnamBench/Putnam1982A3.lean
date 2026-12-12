/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1982_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1982_a3.lean. -/
import Mathlib

open Set Function Filter Topology Polynomial Real

namespace PutnamBench

noncomputable abbrev putnam_1982_a3_solution : ℝ :=
  (Real.pi / 2) * log Real.pi

theorem putnam_1982_a3 :
  Tendsto (fun t ↦ ∫ x in (0)..t, (arctan (Real.pi * x) - arctan x) / x) atTop (𝓝 putnam_1982_a3_solution) :=
  sorry

end PutnamBench
