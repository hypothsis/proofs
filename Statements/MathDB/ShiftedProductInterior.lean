/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/375707/AShiftedProductInterior.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.ShiftedProductInterior: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace MathDB.ShiftedProductInterior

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

/-- Products with one independently chosen point of `A` in each shifted factor. -/
def shiftedProduct {n : ℕ} (A : Set ℝ) (t : Fin n → ℝ) : Set ℝ :=
  {y | ∃ x : Fin n → ℝ, (∀ i, x i ∈ A) ∧ y = ∏ i, (t i + x i)}

/-- Conjecture 1.7, with an improvement uniform over all Borel sets `A`. -/
theorem shifted_product_interior :
  ∀ n : ℕ, 3 ≤ n → ∃ ε : ℝ, 0 < ε ∧
    ∀ A : Set ℝ, MeasurableSet A →
      2 / (n : ℝ) - ε < (dimH A).toReal →
        ∃ t : Fin n → ℝ, ∃ a b : ℝ,
          a < b ∧ Set.Ioo a b ⊆ shiftedProduct A t := by
  sorry
end Problem

end MathDB.ShiftedProductInterior
