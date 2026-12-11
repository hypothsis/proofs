/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos992.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos992. -/
import Mathlib

namespace Thesis.Erdos992

/-!
# Erdős problem 992

*Source:* https://www.erdosproblems.com/992

Stated on the Thesis board for state unit 2539 and accepted after review.
-/

open MeasureTheory Filter Topology

namespace Erdos992

open Classical in
/-- The number of indices `n < N` (the first `N` terms `x₀, …, x_{N-1}`) with `{α xₙ} ∈ I`. -/
noncomputable def count (x : ℕ → ℤ) (α : ℝ) (I : Set ℝ) (N : ℕ) : ℕ :=
  ((Finset.range N).filter fun n => Int.fract (α * x n) ∈ I).card

/-- Erdős Problem 992. Let `(xₙ)` be any strictly increasing sequence of integers, and let
`D(N) = sup_I |#{n ≤ N : {α xₙ} ∈ I} - |I| N|`, the supremum over intervals `I ⊆ [0,1]`.
Is it true that for almost every `α ∈ [0,1]`, `D(N) ≪ N^{1/2} (log N)^{o(1)}` as `N → ∞`?

(The problem asks, more strongly, whether even `D(N) ≪ N^{1/2} (log log N)^{O(1)}`; this states the
first question.) `D(N) ≤ B` is written as `|count - |I| N| ≤ B` for every interval `I ⊆ [0,1]`, an
interval being an order-connected set and `|I|` its Lebesgue measure. The `o(1)` exponent is a
function `ε(N) → 0`, and the implied constant `C` may depend on the sequence and on `α`. -/
theorem erdos_992 :
    ∀ x : ℕ → ℤ, StrictMono x →
      ∀ᵐ α ∂(volume.restrict (Set.Icc (0 : ℝ) 1)),
        ∃ ε : ℕ → ℝ, Tendsto ε atTop (𝓝 0) ∧ ∃ C : ℝ, ∀ᶠ N in atTop,
          ∀ I : Set ℝ, I.OrdConnected → I ⊆ Set.Icc 0 1 →
            |(count x α I N : ℝ) - (volume I).toReal * N| ≤
              C * Real.sqrt N * Real.log N ^ ε N := by
  sorry

end Erdos992

end Thesis.Erdos992
