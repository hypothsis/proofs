/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos37.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos37. -/
import Mathlib

namespace Thesis.Erdos37

/-!
# Erdős problem 37

*Source:* https://www.erdosproblems.com/37

Stated on the Thesis board for state unit 2426 and accepted after review.
-/

namespace Erdos37

open scoped Pointwise Classical

/-- Khintchin's essential component: $A \subseteq \mathbb{N}$ is an essential component if $d_s(A + B) > d_s(B)$ for every $B$ with $0 < d_s(B) < 1$, where $d_s$ is the Schnirelmann density $\inf_{n \ge 1} |B \cap \{1, \dots, n\}| / n$ and, as usual in Schnirelmann's theory, the sumset is $(A \cup \{0\}) + (B \cup \{0\})$. -/
def IsEssentialComponent (A : Set ℕ) : Prop :=
  ∀ B : Set ℕ, 0 < schnirelmannDensity B → schnirelmannDensity B < 1 →
    schnirelmannDensity B < schnirelmannDensity (insert 0 A + insert 0 B)

/-- Let $n_1 < n_2 < \cdots$ be an infinite sequence of positive integers with $n_{k+1} / n_k > c > 1$ for every $k$. Then $A = \{n_1, n_2, \dots\}$ is not an essential component: there is a set $B$ with $0 < d_s(B) < 1$ and $d_s(A + B) \le d_s(B)$. -/
theorem erdos_37 :
    ∀ c : ℝ, 1 < c → ∀ n : ℕ → ℕ, 0 < n 0 → (∀ k, c * (n k : ℝ) < n (k + 1)) →
      ¬ IsEssentialComponent (Set.range n) := by
  sorry

end Erdos37

end Thesis.Erdos37
