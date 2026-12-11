/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos752.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos752. -/
import Mathlib

namespace Thesis.Erdos752

/-!
# Erdős problem 752

*Source:* https://www.erdosproblems.com/752

Stated on the Thesis board for state unit 2494 and accepted after review.
-/

namespace Erdos752

/-- The cycle-length set $\mathcal{C}(G)$: the lengths $\ell$ of the cycles of $G$. -/
def cycleLengths {V : Type*} (G : SimpleGraph V) : Set ℕ :=
  {ℓ | ∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ w.length = ℓ}

/-- For every integer $s \ge 2$ there is a constant $c_s > 0$ such that, for every integer $k \ge 2$ and every finite graph $G$ with $\delta(G) \ge k$ and $\operatorname{girth}(G) > 2s$, the cycle-length set $\mathcal{C}(G) = \{\ell \in \mathbb{Z}_{>0} : G \text{ contains a cycle of length } \ell\}$ satisfies $|\mathcal{C}(G)| > c_s k^s$. -/
theorem erdos_752 :
    ∀ s : ℕ, 2 ≤ s → ∃ c : ℝ, 0 < c ∧
      ∀ k : ℕ, 2 ≤ k →
        ∀ (V : Type) [Fintype V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj],
          (∀ v : V, k ≤ G.degree v) →
          ((2 * s : ℕ) : ℕ∞) < G.egirth →
          c * (k : ℝ) ^ s < ((cycleLengths G).ncard : ℝ) := by
  sorry

end Erdos752

end Thesis.Erdos752
