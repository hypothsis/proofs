/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), JaegerNowhereZero.lean, under the MIT License. Vendored by Thesis as Thesis.JaegerNowhereZero. -/
import Mathlib

namespace Thesis.JaegerNowhereZero

/-!
# Jaeger's nowhere-zero point conjecture for linear maps

*References:*
- [AT89] Alon, N. and Tarsi, M., *A nowhere-zero point in linear mappings*. Combinatorica 9 (1989), 393–395.
- [DeV00] DeVos, M., *Matrix choosability*. Journal of Combinatorial Theory, Series A 90 (2000), 197–209.
- [NP22] Nagy, J. P. and Pach, P. P., *The Alon–Jaeger–Tarsi conjecture via group ring identities*. Journal of the European Mathematical Society. [arXiv:2107.03956](https://arxiv.org/abs/2107.03956)
- [Open Problem Garden](https://www.openproblemgarden.org/op/a_nowhere_zero_point_in_a_linear_mapping)
-/

namespace JaegerNowhereZero

/--
Let $p \ge 5$ be a prime and let $A$ be an invertible $n \times n$ matrix over $\mathbb{Z}/p\mathbb{Z}$. Then there is a vector $x$ such that neither $x$ nor $Ax$ has a zero coordinate. Jaeger conjectured this for every finite field with at least 4 elements, as a matrix analogue of nowhere-zero flows.

Alon and Tarsi proved the conjecture for every field whose order is not a prime, using the polynomial method, so the open case is the prime fields stated here. Nagy and Pach proved it for every prime $p > 61$ with $p \ne 79$, and Yu verified it over $\mathbb{Z}/p\mathbb{Z}$ for $n < 2^{p-2}$; the remaining primes are open. The field with 3 elements is excluded because the matrix with rows $(1, 1)$ and $(1, -1)$ has no such $x$.
-/
theorem jaeger_nowhere_zero (p : ℕ) [Fact p.Prime] (hp : 5 ≤ p) (n : ℕ)
    (A : Matrix (Fin n) (Fin n) (ZMod p)) (hA : IsUnit A.det) :
    ∃ x : Fin n → ZMod p, (∀ i, x i ≠ 0) ∧ ∀ i, Matrix.mulVec A x i ≠ 0 := by
  sorry

end JaegerNowhereZero

end Thesis.JaegerNowhereZero
