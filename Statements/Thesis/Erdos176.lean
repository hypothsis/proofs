/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos176.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos176. -/
import Mathlib

namespace Thesis.Erdos176

/-!
# Erdős problem 176

*Source:* https://www.erdosproblems.com/176

Stated on the Thesis board for state unit 2398 and accepted after review.
-/

namespace Erdos176

/-- `Forces N k ℓ`: every $f : \{1, \ldots, N\} \to \{-1, 1\}$ has a $k$-term arithmetic progression $P = \{a, a + d, \ldots, a + (k - 1) d\} \subseteq \{1, \ldots, N\}$ with $a, d \ge 1$ and $\left| \sum_{n \in P} f(n) \right| \ge \ell$. A map on $\{1, \ldots, N\}$ is given as the restriction of a map `ℕ → ℤ`. The property is monotone in $N$, so $N(k, \ell)$ of the problem, the least $N$ with this property, satisfies $N(k, \ell) \le M$ exactly when `Forces M k ℓ` holds for some $M$ that is at most the bound. -/
def Forces (N k : ℕ) (ℓ : ℝ) : Prop :=
  ∀ f : ℕ → ℤ, (∀ n ∈ Finset.Icc 1 N, f n = 1 ∨ f n = -1) →
    ∃ a d : ℕ, 1 ≤ a ∧ 1 ≤ d ∧ a + (k - 1) * d ≤ N ∧
      ℓ ≤ |((∑ i ∈ Finset.range k, f (a + i * d) : ℤ) : ℝ)|

/-- Let $N(k, \ell)$ be the minimal $N$ such that for any $f : \{1, \ldots, N\} \to \{-1, 1\}$ there is a $k$-term arithmetic progression $P$ with $\left| \sum_{n \in P} f(n) \right| \ge \ell$. Then for every $c$ with $0 < c < 1$ there is some $C > 1$ such that $N(k, ck) \le C^k$ for every $k \ge 1$. -/
theorem erdos_176 :
    ∀ c : ℝ, 0 < c → c < 1 → ∃ C : ℝ, 1 < C ∧
      ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ, (N : ℝ) ≤ C ^ k ∧ Forces N k (c * k) := by
  sorry

end Erdos176

end Thesis.Erdos176
