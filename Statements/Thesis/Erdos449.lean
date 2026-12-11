/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos449.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos449. -/
import Mathlib

namespace Thesis.Erdos449

/-!
# Erdős problem 449

*Source:* https://www.erdosproblems.com/449

Stated on the Thesis board for state unit 2436 and accepted after review.
-/

namespace Erdos449

/-- $r(n)$: the number of ordered pairs $(d_1, d_2)$ of positive divisors of $n$ with $d_1 < d_2 < 2 d_1$. -/
def r (n : ℕ) : ℕ :=
  ((n.divisors ×ˢ n.divisors).filter (fun p => p.1 < p.2 ∧ p.2 < 2 * p.1)).card

/-- For $n \ge 1$ let $\tau(n)$ be the number of divisors of $n$ and $r(n) = \#\{(d_1,d_2) : d_1 \mid n,\ d_2 \mid n,\ d_1 < d_2 < 2d_1\}$. For every real $\epsilon > 0$, the set of $n$ with $r(n) \ge \epsilon\,\tau(n)$ has natural density zero: $\lim_{X\to\infty} \frac{1}{X}\#\{1 \le n \le X : r(n) \ge \epsilon\,\tau(n)\} = 0$. -/
theorem erdos_449 :
    ∀ ε : ℝ, 0 < ε →
      Filter.Tendsto
        (fun X : ℕ =>
          (((Finset.Icc 1 X).filter
              (fun n => ε * (n.divisors.card : ℝ) ≤ (r n : ℝ))).card : ℝ) / (X : ℝ))
        Filter.atTop (nhds 0) := by
  sorry

end Erdos449

end Thesis.Erdos449
