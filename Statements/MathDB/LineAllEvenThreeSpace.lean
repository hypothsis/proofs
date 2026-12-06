/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/414217/ALineAllEvenThreeSpace.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.LineAllEvenThreeSpace: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
import Mathlib.Data.Finset.Card

namespace MathDB.LineAllEvenThreeSpace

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

/-- Distinct lines parallel to `v` that meet the finite point set. -/
noncomputable def parallelLines (S : Finset (EuclideanSpace ℝ (Fin 3)))
    (v : EuclideanSpace ℝ (Fin 3)) :
    Finset (AffineSubspace ℝ (EuclideanSpace ℝ (Fin 3))) := by
  classical
  exact S.image (fun p => line[ℝ, p, p + v])

/-- The line-all-even conjecture; directions are represented by nonzero vectors. -/
theorem line_all_even_three_space :
  ∀ S : Finset (EuclideanSpace ℝ (Fin 3)), S.Nonempty →
    (∀ v : EuclideanSpace ℝ (Fin 3), v ≠ 0 → Even (parallelLines S v).card) →
      affineSpan ℝ (S : Set (EuclideanSpace ℝ (Fin 3))) ≠ ⊤ := by
  sorry
end Problem

end MathDB.LineAllEvenThreeSpace
