/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), lean4/src/putnam_2023_a6.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/a635813f5edf297d928f9bd5ef8324a26bdde09c/lean4/src/putnam_2023_a6.lean. -/
import Mathlib

open Finset

namespace PutnamBench

noncomputable abbrev putnam_2023_a6_solution : Set ℕ :=
  {n : ℕ | 0 < n}

theorem putnam_2023_a6 (IsValidGame : List ℕ → Prop)
    (IsValidGame_def : ∀ g, IsValidGame g ↔ g.Nodup ∧ (∀ i ∈ g, i ∈ Icc 1 g.length))
    (parityOf : List ℕ → ZMod 2)
    (parityOf_def : ∀ g, parityOf g = ((range g.length).filter fun i ↦ g[i]! = i + 1).card)
    (ConformsToStrategy : List ℕ → (List ℕ → ℕ) → Prop)
    (ConformsToStrategy_def : ∀ g s, ConformsToStrategy g s ↔
      ∀ (i) (h : i < g.length), Odd i → g[i] = s (g.take i))
    (IsValidStrategy : (List ℕ → ℕ) → Prop)
    (IsValidStrategy_def : ∀ s, IsValidStrategy s ↔
      ∀ (g : List ℕ), g.length > 0 → s g ∈ g)
    (IsWinningFor : ℕ → (List ℕ → ℕ) → Prop)
    (IsWinningFor_def : ∀ n s, IsWinningFor n s ↔
      IsValidStrategy s ∧ ∃ p, ∀ g, g.length = n → IsValidGame g → ConformsToStrategy g s → parityOf g = p) :
    {n : ℕ | 0 < n ∧ ∃ s, IsWinningFor n s} = putnam_2023_a6_solution :=
  sorry

end PutnamBench
