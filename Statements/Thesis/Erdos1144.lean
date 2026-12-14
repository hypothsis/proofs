/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1144.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1144. -/
import Mathlib

namespace Thesis.Erdos1144

/-!
# Erdős problem 1144

*Source:* https://www.erdosproblems.com/1144

Stated on the Thesis board for state unit 2374 and accepted after review.
-/

namespace Erdos1144

open MeasureTheory Filter

/-- The sign `+1` for `true` and `-1` for `false`. -/
def sign (b : Bool) : ℤ := if b then 1 else -1

/-- The completely multiplicative function with `f p = sign (ω p)` at every prime `p`: `f n = ∏_p (sign (ω p)) ^ v_p(n)` for `n ≥ 1`. Only the coordinates of `ω` at primes matter. -/
def randomF (ω : ℕ → Bool) (n : ℕ) : ℤ :=
  ∏ p ∈ n.primeFactors, sign (ω p) ^ n.factorization p

/-- The product of the uniform measures on `{-1, 1}` (`true`, `false`), one independent coordinate per natural number, so one for each prime; the coordinates at non-primes are not used by `randomF`. -/
noncomputable def coinMeasure : Measure (ℕ → Bool) :=
  Measure.infinitePi (fun _ : ℕ => (PMF.uniformOfFintype Bool).toMeasure)

/-- Erdős problem 1144: for a random completely multiplicative function `f` with `f(p) ∈ {-1, 1}` independent and uniform over the primes, with probability `1` we have `limsup_{N → ∞} N^{-1/2} ∑_{m ≤ N} f(m) = ∞`. -/
theorem erdos_1144 :
    ∀ᵐ ω ∂coinMeasure,
      limsup (fun N : ℕ =>
        (((∑ m ∈ Finset.Icc 1 N, (randomF ω m : ℝ)) / Real.sqrt N : ℝ) : EReal)) atTop = ⊤ := by
  sorry

end Erdos1144

end Thesis.Erdos1144
