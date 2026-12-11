/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), BrocardProblem.lean, under the MIT License. Vendored by Thesis as Thesis.BrocardProblem. -/
import Mathlib

namespace Thesis.BrocardProblem

/-!
# Brocard's problem

*References:*
- [Br1876] Brocard, H., *Question 166*. Nouvelle Correspondance Mathématique 2 (1876), 287.
- [Ra1913] Ramanujan, S., *Question 469*. Journal of the Indian Mathematical Society 5 (1913), 59.
- [BG00] Berndt, B. C. and Galway, W. F., *On the Brocard–Ramanujan Diophantine equation n! + 1 = m²*. The Ramanujan Journal 4 (2000), 41–42.
- [Wikipedia](https://en.wikipedia.org/wiki/Brocard%27s_problem)
-/

namespace BrocardProblem

/--
The only natural numbers $n$ for which $n! + 1$ is a perfect square are $n = 4$, $5$, and $7$ (where $n! + 1 = 5^2$, $11^2$, and $71^2$).

Brocard asked in 1876, and Ramanujan again in 1913, whether $n! + 1 = m^2$ has other solutions. Berndt and Galway found none with $n \le 10^9$, and Overholt showed that the weak form of the abc conjecture implies there are finitely many. Whether there are others is open.
-/
theorem brocard_problem (n m : ℕ) (h : n.factorial + 1 = m ^ 2) : n = 4 ∨ n = 5 ∨ n = 7 := by
  sorry

end BrocardProblem

end Thesis.BrocardProblem
