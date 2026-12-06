/- From Thesis (https://git.thsis.org/thsis/checker, commit 303cd7586254619bf7d67ccbcd69bda271c11d0e), Zaremba.lean, under the MIT License. Vendored by Thesis as Thesis.Zaremba. -/
import Mathlib

namespace Thesis.Zaremba

/-!
# Zaremba's conjecture

*References:*
- [Za72] Zaremba, S. K., *La méthode des « bons treillis » pour le calcul des intégrales multiples*. Applications of Number Theory to Numerical Analysis (Montreal, 1971), Academic Press, New York (1972), 39–119.
- [BK14] Bourgain, J. and Kontorovich, A., *On Zaremba's conjecture*. Annals of Mathematics 180 (2014), 137–196.
- [Hu15] Huang, S., *An improvement to Zaremba's conjecture*. Geometric and Functional Analysis 25 (2015), 860–914.
- [Wikipedia](https://en.wikipedia.org/wiki/Zaremba%27s_conjecture)
-/

namespace Zaremba

/-- The partial quotients $a_1, \ldots, a_r$ of the continued fraction $a/q = [0; a_1, \ldots, a_r]$, computed by the Euclidean algorithm: the first is $\lfloor q/a \rfloor$, and the rest are those of $(q \bmod a)/a$. For $a = 0$ the list is empty. -/
def partialQuotients : ℕ → ℕ → List ℕ
  | 0, _ => []
  | a + 1, q => (q / (a + 1)) :: partialQuotients (q % (a + 1)) (a + 1)
termination_by a _ => a
decreasing_by exact Nat.mod_lt _ (Nat.succ_pos a)

/--
For every integer $q \ge 1$ there is an integer $a$ with $1 \le a \le q$ and $\gcd(a, q) = 1$ such that all partial quotients of the continued fraction of $a/q$ are at most 5. Zaremba conjectured this in 1972, motivated by good lattice points for numerical integration.

Bourgain and Kontorovich proved that the set of $q$ for which the statement holds with 50 in place of 5 has density one, and Huang brought 50 down to 5. A 2026 preprint (Zhang) claims the statement for every $q$ with some large absolute constant in place of 5; with the constant 5 it is open.
-/
theorem zaremba (q : ℕ) (hq : 0 < q) :
    ∃ a, 0 < a ∧ a ≤ q ∧ Nat.Coprime a q ∧ ∀ x ∈ partialQuotients a q, x ≤ 5 := by
  sorry

end Zaremba

end Thesis.Zaremba
