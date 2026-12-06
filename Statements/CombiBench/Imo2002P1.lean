/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2002_p1.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2002P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2002P1

open Finset

def S (n : ℕ) : Finset (Fin n × Fin n) :=
  { (h, k) | h + k < n }

structure Coloring (n : ℕ) where
  is_red: S n → Bool
  coloring_condition: ∀ hk hk' : S n,
    match hk.val, hk'.val with
    | (h, k), (h', k') => is_red hk ∧ h' ≤ h ∧ k' ≤ k → is_red hk'

def is_type_1 {n : ℕ} (c : Coloring n) (subset: Finset (S n)) : Bool :=
  let blueElements := subset.filter (λ x => ¬ c.is_red x)
  let firstMembersOfBlueElements : Finset (Fin n) := blueElements.image (λ x : S n => x.val.1)
  firstMembersOfBlueElements.card = n

def is_type_2 {n : ℕ} (c : Coloring n) (subset: Finset (S n)) : Bool :=
  let blueElements := subset.filter (λ x => ¬ c.is_red x)
  let secondMembersOfBlueElements : Finset (Fin n) := blueElements.image (λ x : S n => x.val.2)
  secondMembersOfBlueElements.card = n

theorem imo_2002_p1 (n : ℕ) (c : Coloring n):
    #{ s | is_type_1 c s }.toFinset = #{ s | is_type_2 c s }.toFinset := by sorry

end CombiBench.Imo2002P1
