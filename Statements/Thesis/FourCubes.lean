/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), FourCubes.lean, under the MIT License. Vendored by Thesis as Thesis.FourCubes. -/
import Mathlib

namespace Thesis.FourCubes

/-!
# Every large integer is a sum of four cubes ($G(3) = 4$)

*References:*
- [Da39] Davenport, H., *On Waring's problem for cubes*. Acta Mathematica 71 (1939), 123–143.
- [Li43] Linnik, Yu. V., *On the representation of large numbers as sums of seven cubes*. Matematicheskii Sbornik 12 (1943).
- [DHL00] Deshouillers, J.-M., Hennecart, F. and Landreau, B., *7 373 170 279 850*. Mathematics of Computation 69 (2000), 421–439.
- [VW02] Vaughan, R. C. and Wooley, T. D., *Waring's problem: a survey*. Number Theory for the Millennium III, A K Peters (2002).
- [Wikipedia](https://en.wikipedia.org/wiki/Waring%27s_problem)
-/

namespace FourCubes

/--
Every sufficiently large natural number is a sum of four cubes of natural numbers. In the notation of Waring's problem this is $G(3) \le 4$; since congruences modulo 9 show $G(3) \ge 4$, it is the conjecture $G(3) = 4$.

Linnik proved $G(3) \le 7$, and Davenport proved that almost all natural numbers are sums of four cubes. Deshouillers, Hennecart and Landreau gave numerical evidence that 7373170279850 is the largest integer that is not a sum of four cubes. Whether $G(3) \le 6$ is already open.
-/
theorem four_cubes :
    ∃ N : ℕ, ∀ n ≥ N, ∃ a b c d : ℕ, n = a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 := by
  sorry

end FourCubes

end Thesis.FourCubes
