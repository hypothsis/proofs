/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1103.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1103. -/
import Mathlib

namespace Thesis.Erdos1103

/-!
# Erdős problem 1103

*Source:* https://www.erdosproblems.com/1103

Stated on the Thesis board for state unit 2363 and accepted after review.
-/

namespace Erdos1103

/-- Erdős problem 1103 asks how slowly an infinite strictly increasing sequence $a_1 < a_2 < \cdots$ of positive integers can grow when every element of $A + A = \{a_i + a_j : i, j \ge 1\}$ (a term may be added to itself) is squarefree. Erdős observed that a greedy construction gives such a sequence with exponential growth and doubted that polynomial growth is possible. This states the yes-or-no question behind that doubt, with answer yes: polynomial growth is possible, that is, there is such a sequence and constants $C$ and $k$ with $a_j \le C j^k$ for every $j \ge 1$. Here the sequence is indexed from $0$, so `a j` is $a_{j+1}$ and the bound reads $a_{j+1} \le C (j+1)^k$. -/
theorem erdos_1103 :
    ∃ a : ℕ → ℕ, StrictMono a ∧ (∀ j, 0 < a j) ∧ (∀ i j, Squarefree (a i + a j)) ∧
      ∃ C k : ℕ, ∀ j, a j ≤ C * (j + 1) ^ k := by
  sorry

end Erdos1103

end Thesis.Erdos1103
