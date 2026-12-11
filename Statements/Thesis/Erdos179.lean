/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos179.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos179. -/
import Mathlib

namespace Thesis.Erdos179

/-!
# Erdős problem 179

*Source:* https://www.erdosproblems.com/179

Stated on the Thesis board for state unit 2400 and accepted after review.
-/

namespace Erdos179

open Filter Asymptotics Topology

/-- $P_j(A)$: the number of distinct $j$-term arithmetic progressions $a, a+d, \ldots, a+(j-1)d$ with common difference $d > 0$ contained in the finite set $A \subset \mathbb{N}$. A progression with $j \geq 2$ is determined by its first two terms $a < b$ (so $d = b - a > 0$), so it is counted as the pair $(a, b) \in A \times A$ with $a < b$ and $a + i(b - a) \in A$ for every $i < j$. -/
def P (j : ℕ) (A : Finset ℕ) : ℕ :=
  ((A ×ˢ A).filter fun p => p.1 < p.2 ∧ ∀ i < j, p.1 + i * (p.2 - p.1) ∈ A).card

/-- $F_k(N, \ell)$: the least $m$ such that every $A \subset \mathbb{N}$ with $|A| = N$ and $P_k(A) \geq m$ contains an $\ell$-term arithmetic progression, that is, $P_\ell(A) \neq 0$. The set of such $m$ is nonempty for $k \geq 2$, since $P_k(A) \leq \binom{N}{2}$ makes $m = N^2 + 1$ qualify vacuously, so the infimum is its least element and equals $1 + \max\{P_k(A) : |A| = N,\ P_\ell(A) = 0\}$. For $k = 3$ and $\ell \geq 3$ the maximum is taken over a nonempty family (an $N$-element set of powers of $2$ has no $3$-term progression), so $F_3(N, \ell) \geq 1$ and $\log F_3(N, \ell)$ is a genuine logarithm. -/
noncomputable def F (k N ℓ : ℕ) : ℕ :=
  sInf {m : ℕ | ∀ A : Finset ℕ, A.card = N → m ≤ P k A → P ℓ A ≠ 0}

/-- For every fixed integer $\ell > 3$: first, $F_3(N, \ell) = o(N^2)$ as $N \to \infty$, which is the question of the wording and contains the case $\ell = 4$ (since $F_3(N, \ell) \geq F_3(N, 4)$ for $\ell \geq 4$); second, $\log F_3(N, \ell) / \log N \to 2$, that is, $F_3(N, \ell) = N^{2 - o(1)}$, which is Erdős's exponent question for general $\ell$, answered by Fox and Pohoata (arXiv 1908.09905). Neither part implies the other: the first is an upper bound only, and the second allows growth of order $N^2$. At $N = 0$ and $N = 1$ the quotient is $0$ by Lean's division by $\log N = 0$, which does not affect the limit. -/
theorem erdos_179 :
    ∀ ℓ : ℕ, 4 ≤ ℓ →
      ((fun N : ℕ => (F 3 N ℓ : ℝ)) =o[atTop] (fun N : ℕ => (N : ℝ) ^ 2)) ∧
      Tendsto (fun N : ℕ => Real.log (F 3 N ℓ : ℝ) / Real.log (N : ℝ)) atTop (𝓝 2) := by
  sorry

end Erdos179

end Thesis.Erdos179
