/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos523.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos523. -/
import Mathlib

namespace Thesis.Erdos523

/-!
# Erdős problem 523

*Source:* https://www.erdosproblems.com/523

Stated on the Thesis board for state unit 2450 and accepted after review.
-/

namespace Erdos523

open MeasureTheory ProbabilityTheory Filter Topology

/-- Let $(\varepsilon_k)_{k\ge 0}$ be independent random variables, each equal to $-1$ or $1$ with probability $1/2$, and let $P_n(z)=\sum_{k=0}^{n}\varepsilon_k z^k$. There is a deterministic constant $C>0$ such that, with probability one, $\max_{|z|=1}|P_n(z)|=(C+o(1))\sqrt{n\log n}$ as $n\to\infty$. -/
theorem erdos_523 :
    ∃ C : ℝ, 0 < C ∧
      ∀ (Ω : Type) [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
        (ε : ℕ → Ω → ℝ),
        (∀ k, Measurable (ε k)) →
        iIndepFun ε ℙ →
        (∀ k, ℙ {ω | ε k ω = 1} = 1 / 2 ∧ ℙ {ω | ε k ω = -1} = 1 / 2) →
        ∀ᵐ ω ∂ℙ,
          Tendsto
            (fun n : ℕ =>
              (⨆ z : Metric.sphere (0 : ℂ) 1,
                  ‖∑ k ∈ Finset.range (n + 1), (ε k ω : ℂ) * (z : ℂ) ^ k‖) /
                Real.sqrt (n * Real.log n))
            atTop (𝓝 C) := by
  sorry

end Erdos523

end Thesis.Erdos523
