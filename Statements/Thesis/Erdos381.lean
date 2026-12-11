/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos381.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos381. -/
import Mathlib

namespace Thesis.Erdos381

/-!
# Erdős problem 381

*Source:* https://www.erdosproblems.com/381

Stated on the Thesis board for state unit 2430 and accepted after review.
-/

namespace Erdos381

/-- `n` is highly composite: `n ≥ 1` and every integer `m` with `1 ≤ m < n` has strictly fewer positive divisors than `n`. -/
def IsHighlyComposite (n : ℕ) : Prop :=
  1 ≤ n ∧ ∀ m ∈ Finset.Ico 1 n, m.divisors.card < n.divisors.card

instance : DecidablePred IsHighlyComposite := fun n => by
  unfold IsHighlyComposite; infer_instance

/-- `Q x` counts the highly composite positive integers `n ≤ x`. -/
noncomputable def Q (x : ℝ) : ℕ :=
  ((Finset.Icc 1 ⌊x⌋₊).filter IsHighlyComposite).card

/-- Let $Q(x)=\#\{n\in\mathbb Z_{\ge 1}: n\le x,\ d(m)<d(n)\text{ for every integer }1\le m<n\}$ count the highly composite numbers up to $x$. For every fixed real $k\ge 1$ there is $x_0(k)$ such that $Q(x)>(\log x)^k$ for every real $x\ge x_0(k)$. -/
theorem erdos_381 :
    ∀ k : ℝ, 1 ≤ k → ∃ x₀ : ℝ, ∀ x : ℝ, x₀ ≤ x → Real.log x ^ k < (Q x : ℝ) := by
  sorry

end Erdos381

end Thesis.Erdos381
