/- From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), lean4/src/putnam_2025_a3.lean, under the Apache License 2.0. The problem's wording is the MAA's and is left out here; read it at https://github.com/trishullab/PutnamBench/blob/5fb50bbcdc24954889e571005dee91c199384360/lean4/src/putnam_2025_a3.lean. -/
import Mathlib

open Finset Function

namespace PutnamBench

noncomputable abbrev putnam_2025_a3_solution : ℕ → Prop :=
  fun _ => False
def GameString (n : ℕ) := Fin n → Fin 3
def initialState (n : ℕ) : GameString n := fun _ => 0
def isValidMove {n : ℕ} (s1 s2 : GameString n) : Prop :=
  (∃! i : Fin n, s1 i ≠ s2 i) ∧
  ∀ i : Fin n, s1 i ≠ s2 i →
    ((s1 i).val + 1 = (s2 i).val ∨ (s2 i).val + 1 = (s1 i).val)
def IsValidGamePlay {n : ℕ} (play : List (GameString n)) : Prop :=
  play.Chain isValidMove (initialState n) ∧
  (initialState n :: play).Nodup
inductive HasWinningStrategy (n : ℕ) : List (GameString n) → Prop where
  | win (play : List (GameString n)) (s : GameString n) :
      IsValidGamePlay (play ++ [s]) →
      (∀ s', IsValidGamePlay (play ++ [s, s']) → HasWinningStrategy n (play ++ [s, s'])) →
      HasWinningStrategy n play
def AliceHasWinningStrategy (n : ℕ) : Prop := HasWinningStrategy n []

theorem putnam_2025_a3 (n : ℕ) (hn : 1 ≤ n) :
    putnam_2025_a3_solution n ↔ AliceHasWinningStrategy n :=
  sorry

end PutnamBench
