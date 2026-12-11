/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Polignac.lean, under the MIT License. Vendored by Thesis as Thesis.Polignac. -/
import Mathlib

namespace Thesis.Polignac

/-!
# Polignac's conjecture

*References:*
- [Po49] de Polignac, A., *Recherches nouvelles sur les nombres premiers*. Comptes Rendus de l'Académie des Sciences 29 (1849), 397–401.
- [Zh14] Zhang, Y., *Bounded gaps between primes*. Annals of Mathematics 179 (2014), 1121–1174.
- [Ma15] Maynard, J., *Small gaps between primes*. Annals of Mathematics 181 (2015), 383–413.
- [Wikipedia](https://en.wikipedia.org/wiki/Polignac%27s_conjecture)
- [Open Problem Garden](https://www.openproblemgarden.org/op/twin_primes_and_polignacs_conjecture)
-/

namespace Polignac

/-- For every positive even number $2n$, there are infinitely many pairs of consecutive primes that differ by exactly $2n$: infinitely many primes $p$ such that $p + 2n$ is prime and no number strictly between them is prime. De Polignac stated this in 1849. The case $n = 1$ is the twin prime conjecture. By the work of Zhang and Maynard some even gap at most 246 occurs infinitely often, but no single even gap is known to occur infinitely often. Open. -/
theorem polignac (n : ℕ) (hn : 0 < n) :
    {p : ℕ | p.Prime ∧ (p + 2 * n).Prime ∧ ∀ q, p < q → q < p + 2 * n → ¬ q.Prime}.Infinite := by
  sorry

end Polignac

end Thesis.Polignac
