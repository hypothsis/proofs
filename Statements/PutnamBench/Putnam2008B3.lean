/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2008_b3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2008_b3.lean. -/
import Mathlib

open Metric Filter Topology Set Nat

namespace PutnamBench

noncomputable abbrev putnam_2008_b3_solution : ℝ :=
  Real.sqrt 2 / 2

theorem putnam_2008_b3 (H : Set (EuclideanSpace ℝ (Fin 4)))
    (H_def : H = {P : EuclideanSpace ℝ (Fin 4) | ∀ i : Fin 4, |P i| ≤ 1 / 2})
    (contains : ℝ → Prop)
    (contains_def : ∀ r, contains r ↔
      ∃ᵉ (A : AffineSubspace ℝ (EuclideanSpace ℝ (Fin 4))) (C ∈ A),
        Module.finrank ℝ A.direction = 2 ∧
        sphere C r ∩ A ⊆ H) :
    IsGreatest contains putnam_2008_b3_solution :=
  sorry

end PutnamBench
