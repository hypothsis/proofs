/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos553.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos553. -/
import Mathlib

namespace Thesis.Erdos553

/-!
# Erdős problem 553

*Source:* https://www.erdosproblems.com/553

Stated on the Thesis board for state unit 2460 and accepted after review.
-/

namespace Erdos553

/-- The multicolor Ramsey number $R(s_0, \dots, s_{k-1})$: the least $N$ such that every coloring of the edges of $K_N$ (the pairs $\{x, y\}$ with $x \ne y$ in `Fin N`) with colors `Fin k` has, for some color $i$, a set of $s_i$ vertices all of whose edges have color $i$. The diagonal values `c s(x, x)` are ignored. -/
noncomputable def ramsey {k : ℕ} (s : Fin k → ℕ) : ℕ :=
  sInf {N : ℕ | ∀ c : Sym2 (Fin N) → Fin k, ∃ i : Fin k, ∃ S : Finset (Fin N),
    S.card = s i ∧ ∀ x ∈ S, ∀ y ∈ S, x ≠ y → c s(x, y) = i}

/-- Erdős and Sós: with $R(3,3,n)$ the least $N$ such that every $3$-coloring of $E(K_N)$ has a triangle in color $1$, a triangle in color $2$, or a $K_n$ in color $3$, and $R(3,n)$ the corresponding two-color Ramsey number, is it true that $\lim_{n\to\infty} R(3,3,n)/R(3,n) = \infty$? -/
theorem erdos_553 :
    Filter.Tendsto (fun n : ℕ => (ramsey ![3, 3, n] : ℝ) / (ramsey ![3, n] : ℝ))
      Filter.atTop Filter.atTop := by
  sorry

end Erdos553

end Thesis.Erdos553
