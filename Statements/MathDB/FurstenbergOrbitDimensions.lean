/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/349088/AFurstenbergOrbitDimensions.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.FurstenbergOrbitDimensions: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.MetricSpace.HausdorffDimension
import FormalConjecturesForMathlib.NumberTheory.MultiplicativelyIndependent

namespace MathDB.FurstenbergOrbitDimensions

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

/-- Closure in the circle of the forward multiplication orbit, including iterate zero. -/
def orbitClosure (q : ℕ) (x : ℝ) : Set UnitAddCircle :=
  closure (Set.range (fun k : ℕ => (q ^ k) • (x : UnitAddCircle)))

/-- Conjecture A.1; the two bases must be multiplicatively independent. -/
theorem furstenberg_orbit_dimensions :
  ∀ p q : ℕ, 2 ≤ p → 2 ≤ q → Nat.MultiplicativelyIndependent p q →
    ∀ x ∈ Set.Ico (0 : ℝ) 1, Irrational x →
      1 ≤ dimH (orbitClosure p x) + dimH (orbitClosure q x) := by
  sorry
end Problem

end MathDB.FurstenbergOrbitDimensions
