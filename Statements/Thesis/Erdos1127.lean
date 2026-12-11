/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1127.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1127. -/
import Mathlib

namespace Thesis.Erdos1127

/-!
# Erdős problem 1127

*Source:* https://www.erdosproblems.com/1127

Stated on the Thesis board for state unit 2371 and accepted after review.
-/

namespace Erdos1127

/-- A family `A₀, A₁, …` of subsets of `ℝ^d` is a partition of `ℝ^d` into countably many sets with no repeated distances: every point lies in exactly one `A k`, and within each `A k` two pairs of distinct points at the same distance are the same unordered pair. -/
def IsNoRepeatedDistancePartition (d : ℕ) (A : ℕ → Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  (∀ x, ∃! k, x ∈ A k) ∧
    ∀ k, ∀ x ∈ A k, ∀ y ∈ A k, ∀ u ∈ A k, ∀ v ∈ A k,
      x ≠ y → u ≠ v → ‖x - y‖ = ‖u - v‖ → ({x, y} : Set (EuclideanSpace ℝ (Fin d))) = {u, v}

/-- For each positive integer $d$, $\mathbb{R}^d$ admits a partition into countably many sets $A_0, A_1, \ldots$ such that, for every $k$ and all $x, y, u, v \in A_k$ with $x \ne y$ and $u \ne v$, $\|x - y\|_2 = \|u - v\|_2$ implies $\{x, y\} = \{u, v\}$, if and only if the continuum hypothesis $2^{\aleph_0} = \aleph_1$ holds (Davies 1972, Kunen). -/
theorem erdos_1127 :
    ∀ d : ℕ, 1 ≤ d →
      ((∃ A : ℕ → Set (EuclideanSpace ℝ (Fin d)), IsNoRepeatedDistancePartition d A) ↔
        Cardinal.continuum.{0} = Cardinal.aleph.{0} 1) := by
  sorry

end Erdos1127

end Thesis.Erdos1127
