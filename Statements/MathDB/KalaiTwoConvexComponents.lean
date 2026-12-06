/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/383538/AKalaiTwoConvexComponents.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.KalaiTwoConvexComponents: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Basic
import Mathlib.Data.Finset.Card

namespace MathDB.KalaiTwoConvexComponents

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




namespace Problem

/-- Exactly two disjoint nonempty closed convex pieces. -/
def TwoConvexComponents {d : ℕ} (S : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  ∃ A B : Set (EuclideanSpace ℝ (Fin d)),
    A.Nonempty ∧ B.Nonempty ∧ IsClosed A ∧ IsClosed B ∧
      Convex ℝ A ∧ Convex ℝ B ∧ Disjoint A B ∧ S = A ∪ B

/-- The two-component intersection condition for the specified subfamily sizes. -/
theorem kalai_two_convex_components :
  ∀ d n : ℕ, 2 ≤ d → d + 2 ≤ n →
    ∀ F : Fin n → Set (EuclideanSpace ℝ (Fin d)),
      (∀ I : Finset (Fin n),
        I.card = 1 ∨ I.card = 2 ∨ I.card = 3 ∨ I.card = d + 1 →
          TwoConvexComponents (⋂ i ∈ I, F i)) →
        TwoConvexComponents (⋂ i, F i) := by
  sorry
end Problem

end MathDB.KalaiTwoConvexComponents
