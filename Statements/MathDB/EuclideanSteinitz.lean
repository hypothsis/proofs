/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/368422/AEuclideanSteinitz.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.EuclideanSteinitz: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Logic.Equiv.Defs

namespace MathDB.EuclideanSteinitz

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

/-- Bergström’s uniform square-root bound, expressed without an infimum over constants. -/
theorem euclidean_steinitz :
  ∃ C : ℝ, 0 < C ∧ ∀ d : ℕ, 1 ≤ d →
    ∀ N : ℕ, ∀ v : Fin N → EuclideanSpace ℝ (Fin d),
      (∀ i, ‖v i‖ ≤ 1) → (∑ i, v i) = 0 →
        ∃ σ : Equiv.Perm (Fin N), ∀ k : ℕ, k ≤ N →
          ‖∑ i ∈ Finset.univ.filter (fun i : Fin N => i.val < k), v (σ i)‖ ≤
            C * Real.sqrt (d : ℝ) := by
  sorry
end Problem

end MathDB.EuclideanSteinitz
