/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos928.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos928. -/
import Mathlib

namespace Thesis.Erdos928

/-!
# Erdős problem 928

*Source:* https://www.erdosproblems.com/928

Stated on the Thesis board for state unit 2530 and accepted after review.
-/

namespace Erdos928

/-- The largest prime divisor $P(m)$ of $m$; for $m \ge 2$ this is the maximum of the (nonempty) set of prime factors of $m$. -/
def largestPrimeFactor (m : ℕ) : ℕ := m.primeFactors.sup id

/-- The set $A_{\alpha,\beta} = \{n \in \mathbb{N} : n \ge 2,\ P(n) < n^{\alpha},\ P(n+1) < (n+1)^{\beta}\}$. -/
def smoothPairSet (α β : ℝ) : Set ℕ :=
  {n | 2 ≤ n ∧ (largestPrimeFactor n : ℝ) < (n : ℝ) ^ α ∧
    (largestPrimeFactor (n + 1) : ℝ) < ((n + 1 : ℕ) : ℝ) ^ β}

/-- For every fixed pair $\alpha, \beta \in (0,1)$, the set $A_{\alpha,\beta} = \{n \ge 2 : P(n) < n^{\alpha},\ P(n+1) < (n+1)^{\beta}\}$, where $P(m)$ is the largest prime divisor of $m$, has a natural density: the limit $\lim_{X\to\infty} \frac{1}{\lfloor X\rfloor}\#\{n \in A_{\alpha,\beta} : n \le X\}$ exists. -/
theorem erdos_928 :
    ∀ α β : ℝ, 0 < α → α < 1 → 0 < β → β < 1 →
      ∃ d : ℝ, Filter.Tendsto
        (fun X : ℕ => ((smoothPairSet α β ∩ Set.Iic X).ncard : ℝ) / (X : ℝ))
        Filter.atTop (nhds d) := by
  sorry

end Erdos928

end Thesis.Erdos928
