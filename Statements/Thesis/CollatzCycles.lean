/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), CollatzCycles.lean, under the MIT License. Vendored by Thesis as Thesis.CollatzCycles. -/
import Mathlib

namespace Thesis.CollatzCycles

/-!
# The Collatz map has no cycle but the trivial one

*References:*
- [La10] Lagarias, J. C. (ed.), *The Ultimate Challenge: The 3x + 1 Problem*. American Mathematical Society (2010).
- [Si05] Simons, J. and de Weger, B., *Theoretical and computational bounds for m-cycles of the 3n + 1 problem*. Acta Arithmetica 117 (2005), 51–70.
- [Wikipedia](https://en.wikipedia.org/wiki/Collatz_conjecture)
-/

namespace CollatzCycles

/-- One step of the Collatz map: $n / 2$ for even $n$, and $3n + 1$ for odd $n$. -/
def collatz (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else 3 * n + 1

/--
The only cycle of the Collatz map on the positive integers is $1 \to 4 \to 2 \to 1$: if some positive number of steps brings a positive integer $n$ back to itself, then $n$ is $1$, $2$, or $4$.

This is the part of the Collatz conjecture that excludes nontrivial cycles; it does not exclude orbits that grow without bound. Any other cycle is known to be very long (Simons and de Weger excluded cycles with fewer than 76 increasing runs), but its absence is open.
-/
theorem collatz_cycles (n k : ℕ) (hn : 0 < n) (hk : 0 < k) (h : collatz^[k] n = n) : n = 1 ∨ n = 2 ∨ n = 4 := by
  sorry

end CollatzCycles

end Thesis.CollatzCycles
