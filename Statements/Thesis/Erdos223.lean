/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos223.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos223. -/
import Mathlib

namespace Thesis.Erdos223

/-!
# Erdős problem 223

*Source:* https://www.erdosproblems.com/223

Stated on the Thesis board for state unit 2406 and accepted after review.
-/

namespace Erdos223

open Filter Topology

open Classical in
/-- The number of unordered pairs of points of `A` at distance exactly $1$ (ordered pairs at
distance $1$, of which there are twice as many, halved). -/
noncomputable def unitPairs {d : ℕ} (A : Finset (EuclideanSpace ℝ (Fin d))) : ℕ :=
  ((A ×ˢ A).filter fun p => dist p.1 p.2 = 1).card / 2

/-- $f_d(n)$: the maximum number of pairs at distance $1$ in a set of $n$ points of
$\mathbb{R}^d$ of diameter $1$. The counts are at most $n^2$, so `sSup` is the maximum (and it is
$0$ when no such set exists, which happens only for $n \le 1$). -/
noncomputable def f (d n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset (EuclideanSpace ℝ (Fin d)), A.card = n ∧
    Metric.diam (A : Set (EuclideanSpace ℝ (Fin d))) = 1 ∧ unitPairs A = k}

/-- Erdős problem 223 (a conjecture of Vázsonyi). Let $d\ge 2$ and $n\ge 2$, and let $f_d(n)$ be
maximal such that some set of $n$ points $A\subseteq\mathbb{R}^d$ of diameter $1$ has $f_d(n)$
pairs of points at distance $1$. Estimate $f_d(n)$. The estimate is known, and it is stated: in the
plane $f_2(n) = n$ for $n \ge 3$ (Hopf and Pannwitz); in space $f_3(n) = 2n - 2$ for $n \ge 4$
(Grünbaum, Heppes, Strasziewicz); and for $d \ge 4$,
$f_d(n) = \left(\frac{p-1}{2p}+o(1)\right)n^2$ with $p = \lfloor d/2 \rfloor$ (Erdős). The ranges
$n \ge 3$ and $n \ge 4$ are where the exact formulas hold ($f_2(2) = 1$, $f_3(3) = 3$). -/
theorem erdos_223 :
    (∀ n : ℕ, 3 ≤ n → f 2 n = n) ∧
    (∀ n : ℕ, 4 ≤ n → f 3 n = 2 * n - 2) ∧
    (∀ d : ℕ, 4 ≤ d →
      Tendsto (fun n : ℕ => (f d n : ℝ) / (n : ℝ) ^ 2) atTop
        (𝓝 (((d / 2 : ℕ) - 1 : ℝ) / (2 * (d / 2 : ℕ))))) := by
  sorry

end Erdos223

end Thesis.Erdos223
