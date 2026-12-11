/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos169.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos169. -/
import Mathlib

namespace Thesis.Erdos169

/-!
# Erdős problem 169

*Source:* https://www.erdosproblems.com/169

Stated on the Thesis board for state unit 2397 and accepted after review.
-/

namespace Erdos169

open Filter

/-- `A` contains no `k`-term arithmetic progression `a, a + d, …, a + (k - 1) d` with positive integers `a` and `d`. -/
def APFree (k : ℕ) (A : Set ℕ) : Prop :=
  ¬ ∃ a d : ℕ, 0 < a ∧ 0 < d ∧ ∀ i < k, a + i * d ∈ A

/-- $f(k) = \sup \sum_{n \in A} 1/n$ over sets $A$ of positive integers with no $k$-term arithmetic progression, valued in $[0, \infty]$ so that the value $+\infty$ is allowed. -/
noncomputable def f (k : ℕ) : ENNReal :=
  ⨆ (A : Set ℕ) (_ : ∀ n ∈ A, 0 < n) (_ : APFree k A), ∑' n : A, ((n : ℕ) : ENNReal)⁻¹

/-- The two-colour van der Waerden number $W(k)$: the least $N$ such that every two-colouring of $\{1, \ldots, N\}$ has a monochromatic $k$-term arithmetic progression inside $\{1, \ldots, N\}$. A colouring of $\{1, \ldots, N\}$ is given as the restriction of a map `ℕ → Bool`; the set is nonempty by van der Waerden's theorem. -/
noncomputable def W (k : ℕ) : ℕ :=
  sInf {N : ℕ | ∀ c : ℕ → Bool, ∃ a d : ℕ, 0 < a ∧ 0 < d ∧ a + (k - 1) * d ≤ N ∧
    ∀ i < k, c (a + i * d) = c a}

/-- For $k \ge 3$ let $f(k) = \sup_A \sum_{n \in A} \frac{1}{n}$, the supremum (allowing $+\infty$) over sets $A$ of positive integers containing no $k$-term arithmetic progression, and let $W(k)$ be the two-colour van der Waerden number. Then $\lim_{k \to \infty} \frac{f(k)}{\log W(k)} = \infty$. -/
theorem erdos_169 :
    Tendsto (fun k : ℕ => f k / ENNReal.ofReal (Real.log (W k))) atTop (nhds ⊤) := by
  sorry

end Erdos169

end Thesis.Erdos169
