/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/402982/ASmoothFourDimensionalPoincare.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.SmoothFourDimensionalPoincare: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.SmoothFourDimensionalPoincare

/-
Copyright 2026 The Formal Conjectures Authors.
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


open scoped Manifold ContDiff ContinuousMap

namespace Problem

/-- The unit sphere in `ℝ⁵`, a smooth four-manifold. -/
abbrev S4 := Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1

/-- The smooth Poincaré conjecture in dimension four: every compact Hausdorff smooth
4-manifold that is homotopy equivalent to the 4-sphere is diffeomorphic to it. -/
theorem smooth_four_dimensional_poincare :
  ∀ (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M],
    M ≃ₕ S4 → Nonempty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ S4) := by
  sorry
end Problem

end MathDB.SmoothFourDimensionalPoincare
