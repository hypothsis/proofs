/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1200.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1200. -/
import Mathlib

namespace Thesis.Erdos1200

/-!
# Erdős problem 1200

*Source:* https://www.erdosproblems.com/1200

Stated on the Thesis board for state unit 2384 and accepted after review.
-/

namespace Erdos1200

/-- There is an absolute constant $C > 0$ such that, for every sufficiently large real $X$, there are a positive integer $k$, distinct primes $p_1 < \cdots < p_k < X$, and integers $a_1, \ldots, a_k$ with $\sum_{i=1}^k 1/p_i < C$ such that every integer $n$ with $1 \le n < X$ satisfies $n \equiv a_i \pmod{p_i}$ for at least one $i$. The primes, residues, and $k$ may depend on $X$, but $C$ does not. -/
theorem erdos_1200 :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ X : ℝ in Filter.atTop,
      ∃ P : Finset ℕ, P.Nonempty ∧ (∀ p ∈ P, p.Prime ∧ (p : ℝ) < X) ∧
        ∃ a : ℕ → ℤ, (∑ p ∈ P, (1 : ℝ) / p) < C ∧
          ∀ n : ℤ, 1 ≤ n → (n : ℝ) < X → ∃ p ∈ P, n ≡ a p [ZMOD (p : ℤ)] := by
  sorry

end Erdos1200

end Thesis.Erdos1200
