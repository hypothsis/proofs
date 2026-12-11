/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos527.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos527. -/
import Mathlib

namespace Thesis.Erdos527

/-!
# Erdős problem 527

*Source:* https://www.erdosproblems.com/527

Stated on the Thesis board for state unit 2453 and accepted after review.
-/

namespace Erdos527

open MeasureTheory ProbabilityTheory Filter Topology

/-- Let $(a_n)_{n \ge 1}$ be real numbers with $\sum_{n \ge 1} |a_n|^2 = \infty$ and $\lim_{n \to \infty} \sqrt{n}\,|a_n| = 0$, and let $(\varepsilon_n)_{n \ge 1}$ be independent random signs, each uniform on $\{-1, 1\}$. Then with probability one there is a point $z$ with $|z| = 1$, depending on the signs, at which the series $\sum_{n=1}^{\infty} \varepsilon_n a_n z^n$ converges, that is, its partial sums $\sum_{n=1}^{N} \varepsilon_n a_n z^n$ converge as $N \to \infty$. -/
theorem erdos_527 (a : ℕ → ℝ)
    (h_sq : ¬ Summable (fun n : ℕ => |a n| ^ 2))
    (h_small : Tendsto (fun n : ℕ => Real.sqrt n * |a n|) atTop (𝓝 0))
    {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (ε : ℕ → Ω → ℝ) (h_meas : ∀ n, Measurable (ε n))
    (h_indep : iIndepFun ε P)
    (h_sign : ∀ n, P {ω | ε n ω = 1} = 1 / 2 ∧ P {ω | ε n ω = -1} = 1 / 2) :
    ∀ᵐ ω ∂P, ∃ z : ℂ, ‖z‖ = 1 ∧ ∃ L : ℂ,
      Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N, (ε n ω : ℂ) * (a n : ℂ) * z ^ n)
        atTop (𝓝 L) := by
  sorry

end Erdos527

end Thesis.Erdos527
