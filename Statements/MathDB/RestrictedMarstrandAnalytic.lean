/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/371029/ARestrictedMarstrandAnalytic.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.RestrictedMarstrandAnalytic: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.SpecificCodomains.WithLp
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

namespace MathDB.RestrictedMarstrandAnalytic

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

/-- Every linear subspace has maximal possible image dimension outside a finite set of parameters. -/
def MaximalSubspaceRanks {n m : ℕ}
    (P : ℝ → EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin m)) : Prop :=
  ∀ V : Submodule ℝ (EuclideanSpace ℝ (Fin n)),
    {t : ℝ | t ∈ Set.Icc 0 1 ∧
      Module.finrank ℝ (V.map (P t).toLinearMap) ≠ min (Module.finrank ℝ V) m}.Finite

/-- Conjecture 1.5, with Lebesgue almost-everywhere quantification on `[0,1]`. -/
theorem restricted_marstrand_analytic :
  ∀ n m : ℕ, m ≤ n →
    ∀ P : ℝ → EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin m),
      AnalyticOnNhd ℝ P (Set.Icc 0 1) → MaximalSubspaceRanks P →
        ∀ A : Set (EuclideanSpace ℝ (Fin n)), @MeasurableSet _ (borel _) A →
          ∀ᵐ t ∂(volume.restrict (Set.Icc (0 : ℝ) 1)),
            dimH ((P t) '' A) = min (dimH A) (m : ENNReal) := by
  sorry
end Problem

end MathDB.RestrictedMarstrandAnalytic
