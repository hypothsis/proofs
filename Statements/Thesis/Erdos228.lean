/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos228.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos228. -/
import Mathlib

namespace Thesis.Erdos228

/-!
# Erdős problem 228

*Source:* https://www.erdosproblems.com/228

Stated on the Thesis board for state unit 2408 and accepted after review.
-/

namespace Erdos228

/-- `p` is a Littlewood polynomial of degree `n`: $p(z)=\sum_{i=0}^{n}\varepsilon_i z^i$ with every $\varepsilon_i\in\{-1,1\}$. -/
def IsLittlewood (n : ℕ) (p : Polynomial ℤ) : Prop :=
  p.natDegree = n ∧ ∀ i ≤ n, p.coeff i = 1 ∨ p.coeff i = -1

/-- There are real constants $c_1,c_2$ and an integer $N$ such that for every $n\ge N$ some Littlewood polynomial $p$ of degree $n$ satisfies $\sqrt n<c_1|p(z)|$ and $|p(z)|<c_2\sqrt n$ for every $z\in\mathbb C$ with $|z|=1$. -/
theorem erdos_228 :
    ∃ c₁ c₂ : ℝ, ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∃ p : Polynomial ℤ, IsLittlewood n p ∧
        ∀ z : ℂ, ‖z‖ = 1 →
          Real.sqrt n < c₁ * ‖Polynomial.aeval z p‖ ∧
            ‖Polynomial.aeval z p‖ < c₂ * Real.sqrt n := by
  sorry

end Erdos228

end Thesis.Erdos228
