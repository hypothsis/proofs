/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/364138/ATotallySeparableSausage.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.TotallySeparableSausage: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.Convex.Hull

namespace MathDB.TotallySeparableSausage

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

/-- Every pair is separated by a hyperplane avoiding every open unit ball. -/
def TotallySeparable {d N : ℕ} (c : Fin N → EuclideanSpace ℝ (Fin d)) : Prop :=
  ∀ i j, i ≠ j → ∃ u : EuclideanSpace ℝ (Fin d), ∃ a : ℝ,
    ‖u‖ = 1 ∧ inner ℝ u (c i) + 1 ≤ a ∧ a ≤ inner ℝ u (c j) - 1 ∧
      ∀ k, 1 ≤ |inner ℝ u (c k) - a|

/-- The convex hull of the union of the closed unit balls. -/
def packingHull {d N : ℕ} (c : Fin N → EuclideanSpace ℝ (Fin d)) :
    Set (EuclideanSpace ℝ (Fin d)) :=
  convexHull ℝ (⋃ i, Metric.closedBall (c i) 1)

/-- The conjecture in precisely the remaining dimension range stated in MathDB. -/
theorem totally_separable_sausage :
  ∀ d N : ℕ, 3 ≤ d → d ≤ 41 → 1 < N →
    ∀ c : Fin N → EuclideanSpace ℝ (Fin d), TotallySeparable c →
      ∀ u : EuclideanSpace ℝ (Fin d), ‖u‖ = 1 →
        volume (packingHull (fun i : Fin N => (2 * (i.val : ℝ)) • u)) ≤
          volume (packingHull c) := by
  sorry
end Problem

end MathDB.TotallySeparableSausage
