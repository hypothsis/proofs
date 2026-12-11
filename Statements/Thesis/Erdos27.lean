/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos27.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos27. -/
import Mathlib

namespace Thesis.Erdos27

/-!
# Erdős problem 27

*Source:* https://www.erdosproblems.com/27

Stated on the Thesis board for state unit 2413 and accepted after review.
-/

namespace Erdos27

open Filter Topology

/-- The integers $n \ge 0$ satisfying none of the congruences $n \equiv a_m \pmod m$ for the moduli $t \le m \le ct$, one residue class $a_m$ per modulus. -/
def uncovered (c : ℝ) (t : ℕ) (a : ℕ → ℤ) : Set ℕ :=
  {n | ∀ m : ℕ, t ≤ m → (m : ℝ) ≤ c * t → ¬ ((n : ℤ) ≡ a m [ZMOD (m : ℤ)])}

/-- There is a constant $c > 1$ such that for every $\varepsilon > 0$ there are arbitrarily large $t$ with $\alpha_1(c,t) > 1 - \varepsilon$, that is, with residue classes $a_m \pmod m$, one for each integer $t \le m \le ct$, such that the integers satisfying none of these congruences have density less than $\varepsilon$. -/
theorem erdos_27 :
    ∃ c : ℝ, 1 < c ∧ ∀ ε : ℝ, 0 < ε → ∀ T : ℕ, ∃ t : ℕ, T ≤ t ∧ ∃ a : ℕ → ℤ, ∃ d : ℝ, d < ε ∧
      Tendsto (fun N : ℕ => ((uncovered c t a ∩ Set.Iio N).ncard : ℝ) / N) atTop (𝓝 d) := by
  sorry

end Erdos27

end Thesis.Erdos27
