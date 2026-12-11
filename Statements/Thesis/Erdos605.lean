/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos605.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos605. -/
import Mathlib

namespace Thesis.Erdos605

/-!
# Erdős problem 605

*Source:* https://www.erdosproblems.com/605

Stated on the Thesis board for state unit 2470 and accepted after review.
-/

namespace Erdos605

/-- The number of ordered pairs $(p, q)$ of distinct points of $P \subset \mathbb{R}^3$ with $\|p - q\| = d$. Each unordered pair $\{p, q\}$ is counted twice, so $m_d(P)$ is half of this number. -/
noncomputable def orderedPairsAt (P : Finset (EuclideanSpace ℝ (Fin 3))) (d : ℝ) : ℕ := by
  classical
  exact (P.offDiag.filter (fun pq => dist pq.1 pq.2 = d)).card

/-- There exist a function $f : \mathbb{N} \to (0, \infty)$ with $f(n) \to \infty$ and an integer $n_0$ such that, for every $n \ge n_0$, there are a radius $R > 0$, a set $P \subset S_R^2 = \{x \in \mathbb{R}^3 : \|x\| = R\}$ of $n$ distinct points, and a distance $d > 0$ with $m_d(P) = \#\{\{p, q\} \subset P : p \ne q,\ \|p - q\| = d\} \ge f(n)\, n$. -/
theorem erdos_605 :
    ∃ f : ℕ → ℝ, (∀ n, 0 < f n) ∧ Filter.Tendsto f Filter.atTop Filter.atTop ∧
      ∃ n₀ : ℕ, ∀ n ≥ n₀, ∃ R : ℝ, 0 < R ∧
        ∃ P : Finset (EuclideanSpace ℝ (Fin 3)), P.card = n ∧
          (↑P : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 R ∧
          ∃ d : ℝ, 0 < d ∧ f n * n ≤ (orderedPairsAt P d : ℝ) / 2 := by
  sorry

end Erdos605

end Thesis.Erdos605
