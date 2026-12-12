/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/315900/AInvariantSubspaceProblem.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.InvariantSubspaceProblem: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.InvariantSubspaceProblem

/-
Copyright 2025 The Formal Conjectures Authors.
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

/-- `ClosedInvariantSubspace T` is the type of non-trivial (different from `H` and `{0}`) closed
subspaces of a complex vector space `H` that are invariant under the action of the linear map
`T`. -/
structure ClosedInvariantSubspace {H : Type} [NormedAddCommGroup H] [Module ℂ H]
    (T : H →L[ℂ] H) where
  toSubspace : Submodule ℂ H
  ne_bot : toSubspace ≠ ⊥
  ne_top : toSubspace ≠ ⊤
  is_closed : IsClosed (toSubspace : Set H)
  is_fixed : toSubspace.map T.toLinearMap ≤ toSubspace

/-- Every bounded linear operator `T : H → H` on a separable complex Hilbert space `H` of
dimension at least 2 has a non-trivial closed `T`-invariant subspace. Dimension at least 2 is
needed because otherwise every subspace is `H` or `{0}`. -/
theorem invariant_subspace_problem :
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [TopologicalSpace.SeparableSpace H] [CompleteSpace H],
    2 ≤ Module.rank ℂ H → ∀ T : H →L[ℂ] H, Nonempty (ClosedInvariantSubspace T) := by
  sorry
end Problem

end MathDB.InvariantSubspaceProblem
