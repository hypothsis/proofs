/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/364497/ATverbergVrecica.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.TverbergVrecica: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Finset.Card

namespace MathDB.TverbergVrecica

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

/-- The real Tverberg-Vrecica conjecture, with partitions encoded by labels. -/
theorem tverberg_vrecica :
  ∀ d k : ℕ, k < d → ∀ r : Fin (k + 1) → ℕ, (∀ i, 0 < r i) →
    ∀ P : Fin (k + 1) → Finset (EuclideanSpace ℝ (Fin d)),
      (∀ i, (P i).card = (r i - 1) * (d - k + 1) + 1) →
        ∃ V : AffineSubspace ℝ (EuclideanSpace ℝ (Fin d)),
          (V : Set (EuclideanSpace ℝ (Fin d))).Nonempty ∧
          Module.finrank ℝ V.direction = k ∧
          ∃ c : ∀ i : Fin (k + 1), EuclideanSpace ℝ (Fin d) → Fin (r i),
            ∀ i j, (convexHull ℝ {x | x ∈ P i ∧ c i x = j} ∩
              (V : Set (EuclideanSpace ℝ (Fin d)))).Nonempty := by
  sorry
end Problem

end MathDB.TverbergVrecica
