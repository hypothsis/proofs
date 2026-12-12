/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/414215/AKrooHomogeneousApproximation.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.KrooHomogeneousApproximation: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Algebra.MvPolynomial.Eval

namespace MathDB.KrooHomogeneousApproximation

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

/-- Uniform approximation on the boundary by two consecutive homogeneous degrees. -/
theorem kroo_homogeneous_approximation :
  ∀ d : ℕ, 0 < d → ∀ K : Set (EuclideanSpace ℝ (Fin d)),
    IsCompact K → Convex ℝ K → (interior K).Nonempty →
    (∀ x, x ∈ K ↔ -x ∈ K) → ∀ f : C(↥(frontier K), ℝ),
      ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
        ∃ P Q : MvPolynomial (Fin d) ℝ,
          P.IsHomogeneous n ∧ Q.IsHomogeneous (n + 1) ∧
            ∀ x : ↥(frontier K),
              |MvPolynomial.eval (fun i => x.val i) P +
                MvPolynomial.eval (fun i => x.val i) Q - f x| < ε := by
  sorry
end Problem

end MathDB.KrooHomogeneousApproximation
