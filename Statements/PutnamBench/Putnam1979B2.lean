/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_1979_b2.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_1979_b2.lean. -/
import Mathlib

open Set Topology Filter

namespace PutnamBench

noncomputable abbrev putnam_1979_b2_solution : ℝ × ℝ → ℝ :=
  fun (a, b) => (Real.exp (-1))*(b^b/a^a)^(1/(b-a))

theorem putnam_1979_b2 : ∀ a b : ℝ, 0 < a ∧ a < b → Tendsto (fun t : ℝ => (∫ x in Icc 0 1, (b*x + a*(1 - x))^t)^(1/t)) (𝓝[≠] 0) (𝓝 (putnam_1979_b2_solution (a, b))) :=
  sorry

end PutnamBench
