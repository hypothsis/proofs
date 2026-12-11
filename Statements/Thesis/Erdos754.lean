/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos754.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos754. -/
import Mathlib

namespace Thesis.Erdos754

/-!
# Erdős problem 754

*Source:* https://www.erdosproblems.com/754

Stated on the Thesis board for state unit 2495 and accepted after review.
-/

namespace Erdos754

/-- $q_A(x)=\max_{r\ge 0}\#\{y\in A\setminus\{x\}:\|x-y\|=r\}$, the largest number of other points of $A$ at one common distance from $x$. A radius that no point of $A\setminus\{x\}$ attains counts zero points, so the maximum runs over the radii $\|x-y\|$ with $y\in A\setminus\{x\}$ (and is $0$ when $A\setminus\{x\}$ is empty). -/
noncomputable def q (A : Finset (EuclideanSpace ℝ (Fin 4))) (x : EuclideanSpace ℝ (Fin 4)) : ℕ :=
  (A.erase x).sup fun y => ((A.erase x).filter fun z => ‖x - z‖ = ‖x - y‖).card

/-- $f_4(n)=\max_{A\subset\mathbb{R}^4,\ |A|=n}\ \min_{x\in A}q_A(x)$, written as the largest $k$ such that some $n$-point set $A\subset\mathbb{R}^4$ has $q_A(x)\ge k$ at every $x\in A$. For $n\ge 1$ this set of $k$ contains $0$ and is bounded by $n-1$, so its `sSup` is that maximum. -/
noncomputable def f4 (n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset (EuclideanSpace ℝ (Fin 4)), A.card = n ∧ ∀ x ∈ A, k ≤ q A x}

/-- For a finite $A\subset\mathbb{R}^4$ and $x\in A$ let $q_A(x)=\max_{r\ge 0}\#\{y\in A\setminus\{x\}:\|x-y\|=r\}$, and let $f_4(n)=\max_{|A|=n}\min_{x\in A}q_A(x)$. There is an absolute constant $C$ such that $|f_4(n)-n/2|\le C$ for all sufficiently large $n$, that is, $f_4(n)=n/2+O(1)$. -/
theorem erdos_754 :
    ∃ C : ℝ, ∃ N : ℕ, ∀ n : ℕ, N ≤ n → |(f4 n : ℝ) - (n : ℝ) / 2| ≤ C := by
  sorry

end Erdos754

end Thesis.Erdos754
