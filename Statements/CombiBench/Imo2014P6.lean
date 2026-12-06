/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2014_p6.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2014P6; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2014P6

def General_position (L : Finset (ℝ × ℝ × ℝ)) : Prop :=
  (∀ l ∈ L, l.1 ≠ 0 ∨ l.2.1 ≠ 0) ∧
  (∀ l1 ∈ L, ∀ l2 ∈ L, l1 ≠ l2 → l1.1 * l2.2.1 ≠ l1.2.1 * l2.1) ∧
  (∀ l1 ∈ L, ∀ l2 ∈ L, ∀ l3 ∈ L, l1 ≠ l2 → l1 ≠ l3 → l2 ≠ l3 →
    (¬ ∃ (p : ℝ × ℝ), l1.1 * p.1 + l1.2.1 * p.2 + l1.2.2 = 0 ∧
      l2.1 * p.1 + l2.2.1 * p.2 + l2.2.2 = 0 ∧ l3.1 * p.1 + l3.2.1 * p.2 + l3.2.2 = 0))

def finite_regions (S : Set (ℝ × ℝ)) (L : Finset (ℝ × ℝ × ℝ)) : Prop :=
  S ≠ ∅ ∧ (∃ a b : ℝ, ∀ p ∈ S, |p.1| ≤ a ∧ |p.2| ≤ b) ∧ (∀ p ∈ S, ∀ q ∈ S, p ≠ q → ∀ l ∈ L,
    Real.sign (l.1 * p.1 + l.2.1 * p.2 + l.2.2) = Real.sign (l.1 * q.1 + l.2.1 * q.2 + l.2.2))

theorem imo_2014_p6 : ∀ᶠ n in Filter.atTop,
    ∀ (L : Finset (ℝ × ℝ × ℝ)), General_position L ∧ L.card = n →
    ∃ B ≤ L, B.card ≥ Nat.sqrt n ∧ ∀ S ≤ B, ∀ (R : Set (ℝ × ℝ)), ¬finite_regions R S := by sorry

end CombiBench.Imo2014P6
