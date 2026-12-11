/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos635.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos635. -/
import Mathlib

namespace Thesis.Erdos635

/-!
# Erdős problem 635

*Source:* https://www.erdosproblems.com/635

Stated on the Thesis board for state unit 2482 and accepted after review.
-/

namespace Erdos635

/-- Let $t \geq 1$ and let $A \subseteq \{1, \ldots, N\}$ be such that for all $a, b \in A$ with $a < b$ and $b - a \geq t$ we have $(b - a) \nmid b$. Then $|A| \leq \left(\frac{1}{2} + o_t(1)\right) N$: for every $t \geq 1$ and every $\varepsilon > 0$ there is $N_0$ such that every such $A \subseteq \{1, \ldots, N\}$ with $N \geq N_0$ has $|A| \leq \left(\frac{1}{2} + \varepsilon\right) N$. -/
theorem erdos_635 :
    ∀ t : ℕ, 1 ≤ t → ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∀ A : Finset ℕ, A ⊆ Finset.Icc 1 N →
        (∀ a ∈ A, ∀ b ∈ A, a < b → t ≤ b - a → ¬ (b - a ∣ b)) →
        (A.card : ℝ) ≤ (1 / 2 + ε) * N := by
  sorry

end Erdos635

end Thesis.Erdos635
