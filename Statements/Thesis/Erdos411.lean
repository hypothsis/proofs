/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos411.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos411. -/
import Mathlib

namespace Thesis.Erdos411

/-!
# Erdős problem 411

*Source:* https://www.erdosproblems.com/411

Stated on the Thesis board for state unit 2432 and accepted after review.
-/

namespace Erdos411

/-- $g(n) = n + \phi(n)$, with $\phi$ Euler's totient function. The iterate $g_k$ of the problem ($g_1 = g$, $g_{k+1} = g \circ g_k$) is `g^[k]`. -/
def g (n : ℕ) : ℕ := n + Nat.totient n

/-- Let $g(n) = n + \phi(n)$, $g_1(n) = g(n)$ and $g_{k+1}(n) = g(g_k(n))$. Determine all positive integers $n$ and $r$ for which there is an integer $K \ge 1$ such that $g_{k+r}(n) = 2 g_k(n)$ for every $k \ge K$ (Erdős and Graham).

The answer is not known, so the statement is the conjectured answer (Cambie, on the problem page): the solutions are exactly the pairs with $r = 2$ whose orbit reaches a number $2^\ell p$ with $\ell \ge 1$ and $p \in \{2, 3, 5, 7, 35, 47\}$. Each such $m = 2^\ell p$ satisfies $\phi(m) + \phi(m + \phi(m)) = m$, that is $g_2(m) = 2m$, and since $g(2x) = 2g(x)$ for even $x$ the identity then holds for every later iterate, so the direction from right to left is elementary; the open content is the direction from left to right. The orbit is allowed to reach the family at any step $k \ge 0$, because the problem asks for the identity only eventually ($k \ge K$). Note that $m = 2$ is not a solution ($\phi(2) + \phi(3) = 3$), so the family $2^\ell \cdot 1$ needs $\ell \ge 2$, which the list $p \in \{2, 3, 5, 7, 35, 47\}$ with $\ell \ge 1$ expresses. -/
theorem erdos_411 :
    ∀ n r : ℕ, 0 < n → 0 < r →
      ((∃ K : ℕ, 1 ≤ K ∧ ∀ k : ℕ, K ≤ k → g^[k + r] n = 2 * g^[k] n) ↔
        (r = 2 ∧ ∃ k ℓ p : ℕ, 1 ≤ ℓ ∧ p ∈ ({2, 3, 5, 7, 35, 47} : Finset ℕ) ∧
          g^[k] n = 2 ^ ℓ * p)) := by
  sorry

end Erdos411

end Thesis.Erdos411
