/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2015_p1.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2015P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2015P1

def balanced (S : Set (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ A ∈ S, ∀ B ∈ S, A ≠ B → (∃ C ∈ S, dist A C = dist B C)

def centre_free (S : Set (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ A ∈ S, ∀ B ∈ S, ∀ C ∈ S, A ≠ B → B ≠ C → A ≠ C →
    ¬ (∃ P ∈ S, dist A P = dist B P ∧ dist B P = dist C P)

abbrev imo_2015_p1_solution : Set ℕ :=
  {n | n ≥ 3 ∧ Odd n}

theorem imo_2015_p1 : (∀ n ≥ 3, ∃ (S : Finset (EuclideanSpace ℝ (Fin 2))), balanced S ∧ S.card = n) ∧
    {n | n ≥ 3 ∧ (∃ (S : Finset (EuclideanSpace ℝ (Fin 2))), balanced S ∧ centre_free S ∧ S.card = n)} =
    imo_2015_p1_solution := by sorry

end CombiBench.Imo2015P1
