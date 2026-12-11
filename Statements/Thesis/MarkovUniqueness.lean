/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), MarkovUniqueness.lean, under the MIT License. Vendored by Thesis as Thesis.MarkovUniqueness. -/
import Mathlib

namespace Thesis.MarkovUniqueness

/-!
# Markov's uniqueness conjecture

*References:*
- [Fr1913] Frobenius, G., *Über die Markoffschen Zahlen*. Sitzungsberichte der Königlich Preussischen Akademie der Wissenschaften zu Berlin (1913), 458–487.
- [Ai13] Aigner, M., *Markov's Theorem and 100 Years of the Uniqueness Conjecture*. Springer (2013).
- [Wikipedia](https://en.wikipedia.org/wiki/Markov_number)
-/

namespace MarkovUniqueness

/-- A Markov triple: positive integers $x, y, z$ with $x^2 + y^2 + z^2 = 3xyz$. -/
def IsMarkovTriple (x y z : ℕ) : Prop :=
  0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 2 + y ^ 2 + z ^ 2 = 3 * x * y * z

/--
Every Markov number is the largest element of exactly one Markov triple, up to order: if $x \le y \le z$ and $x' \le y' \le z'$ are Markov triples with $z = z'$, then $x = x'$ and $y = y'$.

Frobenius posed the conjecture in 1913. It is known for Markov numbers that are prime powers, or twice a prime power (Baragar, Button, Schmutz), and has been checked by computer for every Markov number below $10^{15000}$ or so; in general it is open.
-/
theorem markov_uniqueness (x y z x' y' z' : ℕ) (h : IsMarkovTriple x y z) (h' : IsMarkovTriple x' y' z')
    (hxy : x ≤ y) (hyz : y ≤ z) (hxy' : x' ≤ y') (hyz' : y' ≤ z') (hz : z = z') : x = x' ∧ y = y' := by
  sorry

end MarkovUniqueness

end Thesis.MarkovUniqueness
