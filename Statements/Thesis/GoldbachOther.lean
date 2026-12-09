/- From Thesis (https://git.thsis.org/thsis/checker, commit 9b7792c02d0e82c8ad77090156729ef9452b0583), GoldbachOther.lean, under the MIT License. Vendored by Thesis as Thesis.GoldbachOther. -/
import Mathlib

namespace Thesis.GoldbachOther

/-!
# Goldbach's other conjecture has only two counterexamples

*References:*
- [Go1752] Goldbach, C., letter to L. Euler, 18 November 1752.
- [HS93] Hodges, L., *A lesser-known Goldbach conjecture*. Mathematics Magazine 66 (1993), 45–47.
- [Wikipedia](https://en.wikipedia.org/wiki/Goldbach%27s_other_conjecture)
-/

namespace GoldbachOther

/--
Every odd number $n \ge 3$ other than $5777$ and $5993$ is $p + 2a^2$ for a prime $p$ and a natural number $a$ (with $a = 0$, every odd prime is of this form).

Goldbach conjectured in 1752 that every odd number is of this form; Stern found that $5777$ and $5993$ are not, in 1856. That they are the only exceptions has been checked far beyond them by computer and is open.
-/
theorem goldbach_other (n : ℕ) (hodd : Odd n) (h3 : 3 ≤ n) (h1 : n ≠ 5777) (h2 : n ≠ 5993) :
    ∃ p a : ℕ, p.Prime ∧ n = p + 2 * a ^ 2 := by
  sorry

end GoldbachOther

end Thesis.GoldbachOther
