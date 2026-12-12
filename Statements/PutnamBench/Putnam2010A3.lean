/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2010_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2010_a3.lean. -/
import Mathlib


namespace PutnamBench

theorem putnam_2010_a3 (h : ℝ × ℝ → ℝ)
    (a b M : ℝ)
    (H : ContDiff ℝ 1 h)
    (H' : ∀ x, h x = a * (fderiv ℝ h x (1, 0)) + b * (fderiv ℝ h x (0, 1)))
    (H'' : ∀ x, |h x| ≤ M) : h = 0 :=
  sorry

end PutnamBench
