/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos1120.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1120. -/
import Mathlib

namespace Thesis.Erdos1120

/-!
# Erdős problem 1120

*Source:* https://www.erdosproblems.com/1120

Stated on the Thesis board for state unit 2368 and accepted after review.
-/

namespace Erdos1120

open Polynomial Filter Topology ENNReal

/-- The class $\mathcal P_n$ of monic complex polynomials of degree $n$ whose roots, counted with multiplicity, all lie in the closed unit disk $\overline{\mathbb D}$. -/
def P (n : ℕ) : Set ℂ[X] :=
  {f | f.Monic ∧ f.natDegree = n ∧ ∀ z ∈ f.roots, ‖z‖ ≤ 1}

/-- The sublevel set $E(f) = \{z \in \mathbb C : |f(z)| \le 1\}$. -/
def E (f : ℂ[X]) : Set ℂ :=
  {z | ‖f.eval z‖ ≤ 1}

/-- $d(f)$, the infimum of the lengths $\ell(\gamma)$ of paths $\gamma : [0,1] \to E(f)$ with $\gamma(0) = 0$ and $|\gamma(1)| = 1$, where the length of a continuous path is its total variation on $[0,1]$; paths of infinite length contribute $+\infty$, and the infimum over no path is $+\infty$. -/
noncomputable def d (f : ℂ[X]) : ℝ≥0∞ :=
  ⨅ (γ : ℝ → ℂ) (_ : ContinuousOn γ (Set.Icc 0 1) ∧ Set.MapsTo γ (Set.Icc 0 1) (E f) ∧
      γ 0 = 0 ∧ ‖γ 1‖ = 1),
    eVariationOn γ (Set.Icc 0 1)

/-- The worst case at degree $n$, $S(n) = \sup_{f \in \mathcal P_n} d(f)$. -/
noncomputable def S (n : ℕ) : ℝ≥0∞ :=
  ⨆ f ∈ P n, d f

/-- Erdős (Hayman's Problem 4.22): for a monic polynomial $f$ of degree $n$ with all roots in $\overline{\mathbb D}$, how long must a shortest path in $\{z : |f(z)| \le 1\}$ from $0$ to the unit circle be? Erdős expected that the worst case $S(n) = \sup_{f \in \mathcal P_n} d(f)$ tends to infinity with $n$: for every $C$ there is $N$ such that $S(n) > C$ for all $n \ge N$. -/
theorem erdos_1120 : Tendsto S atTop (𝓝 ∞) := by
  sorry

end Erdos1120

end Thesis.Erdos1120
