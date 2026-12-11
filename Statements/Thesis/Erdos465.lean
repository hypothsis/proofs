/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos465.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos465. -/
import Mathlib

namespace Thesis.Erdos465

/-!
# Erdős problem 465

*Source:* https://www.erdosproblems.com/465

Stated on the Thesis board for state unit 2439 and accepted after review.
-/

namespace Erdos465

/-- Every pair of distinct points of `S` has Euclidean distance at least `δ` from every integer, that is $\bigl\|\,|P-Q|\,\bigr\| \ge \delta$ for all distinct $P, Q \in S$, where $\|t\| = \min_{m \in \mathbb{Z}} |t - m|$. -/
def DistancesAvoidIntegers (δ : ℝ) (S : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ P ∈ S, ∀ Q ∈ S, P ≠ Q → ∀ m : ℤ, δ ≤ |dist P Q - (m : ℝ)|

/-- For $X > 0$ and $\delta > 0$ let $N(X,\delta)$ be the largest cardinality of a finite set of points in a disk of radius $X$ in the Euclidean plane such that $\bigl\|\,|P_i - P_j|\,\bigr\| \ge \delta$ for all $i < j$. Then for every fixed $\delta > 0$, $N(X,\delta) < X^{1/2 + o(1)}$ as $X \to \infty$: for every $\varepsilon > 0$, $N(X,\delta) < X^{1/2+\varepsilon}$ for all sufficiently large $X$ (depending on $\delta$ and $\varepsilon$). This is the stronger of the two questions and implies $N(X,\delta) = o(X)$ for $0 < \delta < 1/2$. -/
theorem erdos_465 :
    ∀ δ : ℝ, 0 < δ → ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, ∀ X : ℝ, X₀ ≤ X →
      ∀ (c : EuclideanSpace ℝ (Fin 2)) (S : Finset (EuclideanSpace ℝ (Fin 2))),
        (↑S : Set (EuclideanSpace ℝ (Fin 2))) ⊆ Metric.closedBall c X →
        DistancesAvoidIntegers δ S →
        (S.card : ℝ) < X ^ ((1 : ℝ) / 2 + ε) := by
  sorry

end Erdos465

end Thesis.Erdos465
