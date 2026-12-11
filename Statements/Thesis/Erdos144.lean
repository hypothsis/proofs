/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos144.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos144. -/
import Mathlib

namespace Thesis.Erdos144

/-!
# Erdős problem 144

*Source:* https://www.erdosproblems.com/144

Stated on the Thesis board for state unit 2394 and accepted after review.
-/

namespace Erdos144

open Filter Topology

/-- A positive integer $n$ has two divisors $d_1 < d_2 < 2 d_1$. -/
def HasCloseDivisors (n : ℕ) : Prop :=
  ∃ d₁ d₂ : ℕ, d₁ ∣ n ∧ d₂ ∣ n ∧ d₁ < d₂ ∧ d₂ < 2 * d₁

open Classical in
/-- Almost every positive integer $n$ has two divisors $d_1 < d_2 < 2 d_1$: the set of such $n$ has natural density $1$, that is, $\#\{1 \le n \le N : \exists\, d_1, d_2 \mid n,\ d_1 < d_2 < 2 d_1\} / N \to 1$ as $N \to \infty$. -/
theorem erdos_144 :
    Tendsto (fun N : ℕ =>
      ((Finset.Icc 1 N).filter HasCloseDivisors).card / (N : ℝ)) atTop (𝓝 1) := by
  sorry

end Erdos144

end Thesis.Erdos144
