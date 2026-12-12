/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_1972_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_1972_a3.lean. -/
import Mathlib

open EuclideanGeometry Filter Topology Set

namespace PutnamBench

-- Note: uses (ℝ → ℝ) instead of (Set.Icc 0 1 → ℝ)
noncomputable abbrev putnam_1972_a3_solution : Set (ℝ → ℝ) :=
  {f | ∃ A B : ℝ, ∀ x ∈ Set.Icc 0 1, f x = A * x + B}

theorem putnam_1972_a3 (climit_exists : (ℕ → ℝ) → Prop)
    (supercontinuous : (ℝ → ℝ) → Prop)
    (hclimit_exists : ∀ x, climit_exists x ↔ ∃ C : ℝ, Tendsto (fun n => (∑ i ∈ Finset.range n, (x i))/(n : ℝ)) atTop (𝓝 C))
    (hsupercontinuous : ∀ f, supercontinuous f ↔ ∀ (x : ℕ → ℝ), (∀ i : ℕ, x i ∈ Icc 0 1) → climit_exists x → climit_exists (fun i => f (x i))) :
    {f | supercontinuous f} = putnam_1972_a3_solution :=
  sorry

end PutnamBench
