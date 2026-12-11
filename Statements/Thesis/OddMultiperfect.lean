/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), OddMultiperfect.lean, under the MIT License. Vendored by Thesis as Thesis.OddMultiperfect. -/
import Mathlib

namespace Thesis.OddMultiperfect

/-!
# Odd multiperfect numbers

*References:*
- [Gu04] Guy, R. K., *Unsolved Problems in Number Theory*, 3rd ed., Springer (2004), problem B2.
- [Wikipedia](https://en.wikipedia.org/wiki/Multiply_perfect_number)
-/

namespace OddMultiperfect

/--
No odd number $n > 1$ is multiperfect: $n$ never divides the sum $\sigma(n)$ of its divisors. Since $\sigma(n) > n$ for $n > 1$, such an $n$ would satisfy $\sigma(n) = kn$ with $k \ge 2$; the case $k = 2$ is the odd perfect number problem.

Every known multiperfect number is even, and whether an odd one exists is open.
-/
theorem odd_multiperfect (n : ℕ) (hodd : Odd n) (hn : 1 < n) : ¬ n ∣ ∑ d ∈ n.divisors, d := by
  sorry

end OddMultiperfect

end Thesis.OddMultiperfect
