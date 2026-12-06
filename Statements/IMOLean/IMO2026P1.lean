/- From IMOLean (https://github.com/jsm28/IMOLean, commit e65931e473848e54c077b17fcd6e0a526aa5cd45), IMO/IMO2026P1.lean, under the Apache License 2.0 (Copyright Joseph Myers). Vendored by Thesis as IMOLean.IMO2026P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace IMOLean.IMO2026P1

namespace IMO2026P1

def ValidMove (p₁ p₂ : Fin 2026 → ℕ) : Prop :=
  ∃ i j, i ≠ j ∧ 1 < p₁ i ∧ 1 < p₁ j ∧ (∀ k, k ≠ i → k ≠ j → p₂ k = p₁ k) ∧
    p₂ i = Nat.gcd (p₁ i) (p₁ j) ∧
      p₂ j = Nat.lcm (p₁ i) (p₁ j) / Nat.gcd (p₁ i) (p₁ j)

def ValidOrNoMove (p₁ p₂ : Fin 2026 → ℕ) : Prop :=
  ValidMove p₁ p₂ ∨ p₁ = p₂ ∧ ¬∃ i j, i ≠ j ∧ 1 < p₁ i ∧ 1 < p₁ j

def ValidSeq (p₀ : Fin 2026 → ℕ) (p : ℕ → Fin 2026 → ℕ) : Prop :=
  p 0 = p₀ ∧ ∀ i, ValidOrNoMove (p i) (p (i + 1))

theorem result {p₀ : Fin 2026 → ℕ} (h0 : ∀ i, 1 < p₀ i) :
    (∀ p, ValidSeq p₀ p → ∃ j, ∃! k, 1 < p j k) ∧
      ∃ M, ∀ p, ValidSeq p₀ p → ∀ j, (∃! k, 1 < p j k) → ∀ k, 1 < p j k → p j k = M := by
  sorry

end IMO2026P1

end IMOLean.IMO2026P1
