/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos271.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos271. -/
import Mathlib

namespace Thesis.Erdos271

/-!
# Erdős problem 271

*Source:* https://www.erdosproblems.com/271

Stated on the Thesis board for state unit 2414 and accepted after review.
-/

namespace Erdos271

/-- `IsStanley n a` says that `a : ℕ → ℕ` is the greedy sequence `A(n)`: `a 0 = 0`, `a 1 = n`, and for every `k ≥ 1`, `a (k+1)` is the least integer `m > a k` such that `{a 0, …, a k, m}` contains no three-term arithmetic progression. Since a valid `m` always exists, there is exactly one such sequence for each `n`. -/
def IsStanley (n : ℕ) (a : ℕ → ℕ) : Prop :=
  a 0 = 0 ∧ a 1 = n ∧ ∀ k : ℕ, 1 ≤ k →
    IsLeast {m : ℕ | a k < m ∧ ThreeAPFree (insert m (a '' Set.Iic k))} (a (k + 1))

/-- Erdős problem 271, in the form of the Odlyzko–Stanley growth conjecture for the sequences `A(n)`: for every `n ≥ 1`, the terms satisfy either `a_k ≍ k^(log₂ 3)` or `a_k ≍ k² / log k`, where `f ≍ g` means `c₁ g ≤ f ≤ c₂ g` for some constants `c₁, c₂ > 0` and all `k ≥ 2`. -/
theorem erdos_271 : ∀ n : ℕ, 1 ≤ n → ∀ a : ℕ → ℕ, IsStanley n a →
    (∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∀ k : ℕ, 2 ≤ k →
      c₁ * (k : ℝ) ^ Real.logb 2 3 ≤ a k ∧ (a k : ℝ) ≤ c₂ * (k : ℝ) ^ Real.logb 2 3) ∨
    (∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∀ k : ℕ, 2 ≤ k →
      c₁ * ((k : ℝ) ^ 2 / Real.log k) ≤ a k ∧ (a k : ℝ) ≤ c₂ * ((k : ℝ) ^ 2 / Real.log k)) := by
  sorry

end Erdos271

end Thesis.Erdos271
