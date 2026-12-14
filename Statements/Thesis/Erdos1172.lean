/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1172.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1172. -/
import Mathlib

namespace Thesis.Erdos1172

/-!
# Erdős problem 1172

*Source:* https://www.erdosproblems.com/1172

Stated on the Thesis board for state unit 2382 and accepted after review.
-/

namespace Erdos1172

open Ordinal

/-- The generalized continuum hypothesis: `2 ^ κ = κ⁺` for every infinite cardinal `κ`. -/
def GCH : Prop := ∀ κ : Cardinal.{0}, Cardinal.aleph0 ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ

/-- `Arrow κ α β` is the ordinal partition relation `κ → (α, β)²`: for every 2-coloring `c` of the pairs `x < y` of ordinals below `κ` (colors `false` for the first, `true` for the second), there is a set of ordinals below `κ` of order type `α` all of whose pairs have color `false`, or a set of order type `β` all of whose pairs have color `true`. (Order types of subsets of `Ordinal.{0}` live one universe up, hence `Ordinal.lift`.) -/
def Arrow (κ α β : Ordinal.{0}) : Prop :=
  ∀ c : Ordinal.{0} → Ordinal.{0} → Bool,
    (∃ H : Set Ordinal.{0}, H ⊆ Set.Iio κ ∧ Ordinal.type (· < · : H → H → Prop) = Ordinal.lift.{1} α ∧
      ∀ x ∈ H, ∀ y ∈ H, x < y → c x y = false) ∨
    (∃ H : Set Ordinal.{0}, H ⊆ Set.Iio κ ∧ Ordinal.type (· < · : H → H → Prop) = Ordinal.lift.{1} β ∧
      ∀ x ∈ H, ∀ y ∈ H, x < y → c x y = true)

/-- Erdős problem 1172, first question: under the generalized continuum hypothesis, `ω₃ → (ω₂, ω₁ + 2)²`. -/
theorem erdos_1172 : GCH → Arrow (ω_ 3) (ω_ 2) (ω_ 1 + 2) := by
  sorry

end Erdos1172

end Thesis.Erdos1172
