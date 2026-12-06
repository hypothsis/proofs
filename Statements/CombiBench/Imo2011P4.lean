/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2011_p4.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2011P4; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2011P4

def weight_of_left_pan {n : ℕ} (σ : Equiv.Perm (Fin n)) (place_left : Fin n → Bool) (step : ℕ) : ℕ :=
  ∑ j with place_left j = true ∧ σ j ≤ step, 2 ^ j.1

def weight_of_right_pan {n : ℕ} (σ : Equiv.Perm (Fin n)) (place_left : Fin n → Bool) (step : ℕ) : ℕ :=
  ∑ j with place_left j = false ∧ σ j ≤ step, 2 ^ j.1

def is_valid_placement {n : ℕ} (σ : Equiv.Perm (Fin n)) (place_left : Fin n → Bool) : Prop :=
  ∀ step : Fin n, weight_of_right_pan σ place_left step ≤ weight_of_left_pan σ place_left step

instance {n : ℕ} (σ : Equiv.Perm (Fin n)) (place_left : Fin n → Bool) :
  Decidable (is_valid_placement σ place_left) := by
  simp [is_valid_placement]; infer_instance

abbrev all_placements (n : ℕ) :=
  Finset.product (@Finset.univ (Equiv.Perm (Fin n)) _) (@Finset.univ (Fin n → Bool) _)

abbrev valid_placements (n : ℕ) :=
  all_placements n |>.filter (fun (σ, f) => is_valid_placement σ f)

abbrev imo_2011_p4_solution : ℕ → ℕ :=
  fun n => Nat.doubleFactorial (2 * n - 1)

theorem imo_2011_p4 (n : ℕ) (hn : n > 0) :
    (valid_placements n).card = imo_2011_p4_solution n := by sorry

end CombiBench.Imo2011P4
