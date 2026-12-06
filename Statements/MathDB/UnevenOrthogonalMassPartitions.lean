/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/405456/AUnevenOrthogonalMassPartitions.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.UnevenOrthogonalMassPartitions: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

namespace MathDB.UnevenOrthogonalMassPartitions

/-
Copyright 2026 The mathdb-lean Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/



open MeasureTheory

namespace Problem

/-- One open quadrant determined by a center and two perpendicular normals. -/
def quadrant (a u v : EuclideanSpace ℝ (Fin 2)) : Set (EuclideanSpace ℝ (Fin 2)) :=
  {x | 0 < inner ℝ u (x - a) ∧ 0 < inner ℝ v (x - a)}

/-- The prescribed masses in the cyclic order `(+,+),(-,+),(-,-),(+,-)`. -/
def HasCyclicMasses (μ : Measure (EuclideanSpace ℝ (Fin 2))) (t : ℝ)
    (a u v : EuclideanSpace ℝ (Fin 2)) : Prop :=
  μ (quadrant a u v) = ENNReal.ofReal t ∧
  μ (quadrant a (-u) v) = ENNReal.ofReal t ∧
  μ (quadrant a (-u) (-v)) = ENNReal.ofReal (1 / 2 - t) ∧
  μ (quadrant a u (-v)) = ENNReal.ofReal (1 / 2 - t)

/-- Some absolutely continuous mass has no orthogonal partition with these proportions. -/
theorem uneven_orthogonal_mass_partitions :
  ∃ μ : Measure (EuclideanSpace ℝ (Fin 2)), IsProbabilityMeasure μ ∧ μ ≪ volume ∧
    ∃ t ∈ Set.Ioo (0 : ℝ) (1 / 4),
      ∀ a u v : EuclideanSpace ℝ (Fin 2),
        ‖u‖ = 1 → ‖v‖ = 1 → inner ℝ u v = 0 → ¬ HasCyclicMasses μ t a u v := by
  sorry
end Problem

end MathDB.UnevenOrthogonalMassPartitions
