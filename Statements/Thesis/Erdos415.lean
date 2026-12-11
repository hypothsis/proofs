/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos415.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos415. -/
import Mathlib

namespace Thesis.Erdos415

/-!
# Erdős problem 415

*Source:* https://www.erdosproblems.com/415

Stated on the Thesis board for state unit 2433 and accepted after review.
-/

namespace Erdos415

open Filter Topology

/-- Every one of the $k!$ strict ordering patterns occurs in some window $\phi(m+1), \ldots, \phi(m+k)$ with $m + k \le n$. A pattern is a permutation $\sigma$ of $\{0, \ldots, k-1\}$, and it occurs at $m$ when $\phi(m+1+\sigma(0)) < \phi(m+1+\sigma(1)) < \cdots < \phi(m+1+\sigma(k-1))$; permutations correspond one to one with the $k!$ strict orderings of the window. -/
def AllPatternsOccur (n k : ℕ) : Prop :=
  ∀ σ : Equiv.Perm (Fin k), ∃ m : ℕ, m + k ≤ n ∧
    StrictMono (fun i : Fin k => Nat.totient (m + 1 + (σ i : ℕ)))

/-- $F(n)$: the largest $k$ such that every ordering pattern of length $k$ occurs among the windows $\phi(m+1), \ldots, \phi(m+k)$ with $m + k \le n$. The set contains $k = 0$ and every member satisfies $k \le n$ (no window fits otherwise), so the supremum is a maximum. -/
noncomputable def F (n : ℕ) : ℕ :=
  sSup {k : ℕ | AllPatternsOccur n k}

/-- For any $n$ let $F(n)$ be the largest $k$ such that every one of the $k!$ strict ordering patterns appears in some window $\phi(m+1), \ldots, \phi(m+k)$ with $m + k \le n$. Then $F(n) = (c + o(1)) \log\log\log n$ for some constant $c$, that is, $F(n) / \log\log\log n \to c$ as $n \to \infty$. Stated as the answer being yes. This is only the first of the problem's three questions, and settling it settles neither of the other two, which are not stated. The second ("is the first pattern which fails to appear always $\phi(m+1) > \cdots > \phi(m+k)$?"), read literally, is false by direct computation: $\phi(823) > \phi(824) > \phi(825) > \phi(826)$ ($822 > 408 > 400 > 348$), while $F(1000) = 3$ (all six patterns of length 3 occur by $n = 315$, but only 18 of the 24 patterns of length 4 occur up to $n = 2 \cdot 10^6$), so the decreasing pattern of length $F(1000) + 1 = 4$ has already appeared at $n = 1000$ and is not the first to fail; it must not be added as a yes statement or treated as open. Its large-$k$ form (for all sufficiently large $k$ the decreasing pattern of length $k$ is the last of the $k!$ patterns to appear) would be a separate unit. The third ("the natural ordering is the most likely to appear") is not precise enough to state. Positivity of $c$ is not required: Erdős proved $F(n) \asymp \log\log\log n$, which forces $c > 0$, so the two versions are equivalent. -/
theorem erdos_415 :
    ∃ c : ℝ, Tendsto (fun n : ℕ => (F n : ℝ) / Real.log (Real.log (Real.log n))) atTop (𝓝 c) := by
  sorry

end Erdos415

end Thesis.Erdos415
