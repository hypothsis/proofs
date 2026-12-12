/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/366503/ASpecialLinearSymmetries.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.SpecialLinearSymmetries: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs

namespace MathDB.SpecialLinearSymmetries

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

open scoped Matrix.Norms.Elementwise

/-- The usual matrix action on the Euclidean plane. -/
def matrixAction (M : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (x : EuclideanSpace ℝ (Fin 2)) : EuclideanSpace ℝ (Fin 2) :=
  WithLp.toLp 2 (fun i => ∑ j, M i j * x j)

/-- Conjecture 1.8; the symmetry family has no regularity or group assumption. -/
theorem special_linear_symmetries :
  ∀ E : Set (EuclideanSpace ℝ (Fin 2)), IsCompact E →
    ∀ R : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ),
      (∀ M ∈ R, matrixAction M '' E = E) →
      (3 / 2 : ENNReal) * dimH E <
        dimH ((fun M : Matrix.SpecialLinearGroup (Fin 2) ℝ =>
          (M : Matrix (Fin 2) (Fin 2) ℝ)) '' R) →
      ∃ a b : EuclideanSpace ℝ (Fin 2), a ≠ b ∧
        E ⊆ (line[ℝ, a, b] : Set (EuclideanSpace ℝ (Fin 2))) := by
  sorry
end Problem

end MathDB.SpecialLinearSymmetries
