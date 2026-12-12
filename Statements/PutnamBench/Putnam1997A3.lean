/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1997_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1997_a3.lean. -/
import Mathlib

open Filter Topology

namespace PutnamBench

noncomputable abbrev putnam_1997_a3_solution : ℝ :=
  Real.sqrt (Real.exp 1)

theorem putnam_1997_a3 (series1 series2 : ℝ → ℝ)
(hseries1 : series1 = fun x => ∑' n : ℕ, (-1)^n * x^(2*n + 1)/(∏ i : Finset.range n, 2 * ((i : ℝ) + 1)))
(hseries2 : series2 = fun x => ∑' n : ℕ, x^(2*n)/(∏ i : Finset.range n, (2 * ((i : ℝ) + 1))^2))
: Tendsto (fun t => ∫ x in Set.Icc 0 t, series1 x * series2 x) atTop (𝓝 (putnam_1997_a3_solution)) :=
  sorry

end PutnamBench
