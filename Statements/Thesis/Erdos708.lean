/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos708.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos708. -/
import Mathlib

namespace Thesis.Erdos708

/-!
# Erdős problem 708

*Source:* https://www.erdosproblems.com/708

Stated on the Thesis board for state unit 2487 and accepted after review.
-/

namespace Erdos708

/-- Let $g(n)$ be minimal such that for any $A \subseteq [2,\infty) \cap \mathbb{N}$ with $\lvert A \rvert = n$ and any set $I$ of $\max(A)$ consecutive integers there exists some $B \subseteq I$ with $\lvert B \rvert \le g(n)$ such that $\prod_{a \in A} a \mid \prod_{b \in B} b$. Then $g(n) \le (2 + o(1)) n$: for every $\varepsilon > 0$ and all sufficiently large $n$, $g(n) \le (2 + \varepsilon) n$. -/
theorem erdos_708 :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N,
      ∀ A : Finset ℕ, A.card = n → (∀ a ∈ A, 2 ≤ a) →
        ∀ x : ℤ, ∃ B ⊆ Finset.Ico x (x + ((A.sup id : ℕ) : ℤ)),
          (B.card : ℝ) ≤ (2 + ε) * n ∧ (∏ a ∈ A, (a : ℤ)) ∣ ∏ b ∈ B, b := by
  sorry

end Erdos708

end Thesis.Erdos708
