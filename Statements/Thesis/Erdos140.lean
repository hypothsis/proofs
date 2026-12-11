/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos140.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos140. -/
import Mathlib

namespace Thesis.Erdos140

/-!
# Erdős problem 140

*Source:* https://www.erdosproblems.com/140

Stated on the Thesis board for state unit 2393 and accepted after review.
-/

namespace Erdos140

/-- For every real $C > 0$ there is a constant $K_C > 0$ such that, for all sufficiently large integers $N$, $r_3(N) \le K_C \frac{N}{(\log N)^C}$, where $r_3(N)$ is the largest size of a subset of $[N] = \{1, \ldots, N\}$ containing no nonconstant three-term arithmetic progression $(a, a+d, a+2d)$, $d \ne 0$, and $\log$ is the natural logarithm. Here $r_3(N)$ is Mathlib's `rothNumberNat N`, the largest size of a `ThreeAPFree` subset of $\{0, \ldots, N-1\}$, which is the translate of $[N]$ by $-1$. -/
theorem erdos_140 :
    ∀ C : ℝ, 0 < C → ∃ K : ℝ, 0 < K ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (rothNumberNat N : ℝ) ≤ K * ((N : ℝ) / Real.log (N : ℝ) ^ C) := by
  sorry

end Erdos140

end Thesis.Erdos140
