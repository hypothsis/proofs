/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos511.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos511. -/
import Mathlib

namespace Thesis.Erdos511

/-!
# Erdős problem 511

*Source:* https://www.erdosproblems.com/511

Stated on the Thesis board for state unit 2446 and accepted after review.
-/

namespace Erdos511

/-- The strict sublevel set $U_f = \{z \in \mathbb{C} : |f(z)| < 1\}$ of a polynomial $f$. -/
def sublevel (f : Polynomial ℂ) : Set ℂ :=
  {z | ‖f.eval z‖ < 1}

/-- The connected components of a set $S \subseteq \mathbb{C}$ (with the subspace topology). -/
def components (S : Set ℂ) : Set (Set ℂ) :=
  {C | ∃ z ∈ S, connectedComponentIn S z = C}

/-- For every real $c > 1$ there is a finite constant $A(c)$, independent of $n$ and of the coefficients of $f$, such that for every monic polynomial $f \in \mathbb{C}[z]$ of degree $n \geq 1$ the set $U_f = \{z \in \mathbb{C} : |f(z)| < 1\}$ has at most $A(c)$ connected components $C$ with $\operatorname{diam}(C) > c$. -/
theorem erdos_511 :
    ∀ c : ℝ, 1 < c → ∃ A : ℕ, ∀ f : Polynomial ℂ, f.Monic → 1 ≤ f.natDegree →
      {C ∈ components (sublevel f) | c < Metric.diam C}.encard ≤ A := by
  sorry

end Erdos511

end Thesis.Erdos511
