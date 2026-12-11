/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos106.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos106. -/
import Mathlib

namespace Thesis.Erdos106

/-!
# Erdős problem 106

*Source:* https://www.erdosproblems.com/106

Stated on the Thesis board for state unit 2359 and accepted after review.
-/

namespace Erdos106

/-- The closed unit square $[0,1]^2$. -/
def unitSquare : Set (ℝ × ℝ) :=
  Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1

/-- The closed solid square with corner `p`, side length `s`, and edges along the directions $(\cos\theta, \sin\theta)$ and $(-\sin\theta, \cos\theta)$. Every square in the plane, in any orientation, is of this form. -/
def square (p : ℝ × ℝ) (s θ : ℝ) : Set (ℝ × ℝ) :=
  {q | ∃ a ∈ Set.Icc (0 : ℝ) 1, ∃ b ∈ Set.Icc (0 : ℝ) 1,
    q = (p.1 + s * (a * Real.cos θ - b * Real.sin θ),
         p.2 + s * (a * Real.sin θ + b * Real.cos θ))}

/-- The possible sums of side lengths of `n` squares (of positive side, in any orientation) drawn inside the unit square with pairwise disjoint interiors. Its greatest element is $f(n)$. -/
def sideSums (n : ℕ) : Set ℝ :=
  {t | ∃ (p : Fin n → ℝ × ℝ) (s θ : Fin n → ℝ),
    (∀ i, 0 < s i) ∧
    (∀ i, square (p i) (s i) (θ i) ⊆ unitSquare) ∧
    Pairwise (fun i j => Disjoint (interior (square (p i) (s i) (θ i)))
      (interior (square (p j) (s j) (θ j)))) ∧
    t = ∑ i, s i}

/-- Draw $n$ squares inside the unit square with pairwise disjoint interiors, and let $f(n)$ be the maximum possible sum of their side lengths. Then $f(k^2+1) = k$ for every positive integer $k$. -/
theorem erdos_106 : ∀ k : ℕ, 1 ≤ k → IsGreatest (sideSums (k ^ 2 + 1)) (k : ℝ) := by
  sorry

end Erdos106

end Thesis.Erdos106
