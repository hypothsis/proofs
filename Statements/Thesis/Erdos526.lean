/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos526.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos526. -/
import Mathlib

namespace Thesis.Erdos526

/-!
# Erdős problem 526

*Source:* https://www.erdosproblems.com/526

Stated on the Thesis board for state unit 2452 and accepted after review.
-/

namespace Erdos526

open MeasureTheory ProbabilityTheory Filter

/-- The arc of `𝕋 = ℝ/ℤ` starting at `x` of length `ℓ`: the image of the open interval
$(x, x + \ell)$, that is $x + J$ with $J$ the image of $(0, \ell)$. For $\ell \le 0$ it is empty and
for $\ell > 1$ it is the whole circle. -/
def arc (x : AddCircle (1 : ℝ)) (ℓ : ℝ) : Set (AddCircle (1 : ℝ)) :=
  (fun t : ℝ => x + (t : AddCircle (1 : ℝ))) '' Set.Ioo 0 ℓ

/-- The sum of the `n` largest terms of `a`, $a_1^\downarrow + \dots + a_n^\downarrow$, taken as the
supremum of $\sum_{i \in s} a_i$ over the `n`-element sets of indices `s`. For `a ≥ 0` with
`a → 0` the family is bounded and the supremum is attained by the `n` largest terms, so this is the
`n`-th partial sum of the nonincreasing rearrangement (of the positive terms, when infinitely many
terms vanish). -/
noncomputable def topSum (a : ℕ → ℝ) (n : ℕ) : ℝ :=
  ⨆ s : {s : Finset ℕ // s.card = n}, ∑ i ∈ s.1, a i

/-- Erdős Problem 526 (Dvoretzky's covering problem). Let $\mathbb T = \mathbb R/\mathbb Z$ with
normalized length measure, and let $a_n \ge 0$, $a_n \to 0$, $\sum_n a_n = \infty$. Let $X_n$ be
independent uniform random points of $\mathbb T$ and $U_n = X_n + J_n$ with $J_n$ an arc of length
$a_n$. What condition on $(a_n)$ is necessary and sufficient for
$\limsup_n U_n = \bigcap_N \bigcup_{n \ge N} U_n = \mathbb T$ almost surely? The answer stated here
is Shepp's (1972): with $a_1^\downarrow \ge a_2^\downarrow \ge \cdots$ the nonincreasing
rearrangement, this holds almost surely if and only if
$$\sum_{n=1}^{\infty} \frac{\exp\left(a_1^\downarrow + \dots + a_n^\downarrow\right)}{n^2} = \infty.$$ -/
theorem erdos_526 :
    ∀ (a : ℕ → ℝ), (∀ n, 0 ≤ a n) → Tendsto a atTop (nhds 0) → ¬ Summable a →
    ∀ {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
      (X : ℕ → Ω → AddCircle (1 : ℝ)),
      (∀ n, Measurable (X n)) → iIndepFun X P → (∀ n, P.map (X n) = volume) →
      ((∀ᵐ ω ∂P, limsup (fun n => arc (X n ω) (a n)) atTop = Set.univ) ↔
        ¬ Summable (fun n : ℕ => Real.exp (topSum a (n + 1)) / ((n : ℝ) + 1) ^ 2)) := by
  sorry

end Erdos526

end Thesis.Erdos526
