/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/405793/AOneWayPermutations_prove.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.OneWayPermutations: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.OneWayPermutations

/-
Copyright 2026 The mathdb-lean Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/


open ComplexityTheory Finset

namespace Problem

/-- Bitstrings of length `n`, as a finite type. -/
abbrev Bits (n : ℕ) := Fin n → Bool

/-- `successCount f A n m`: the number of pairs `(x, r)` of an `n`-bit input `x` and `m`
random bits `r` for which the inverter `A`, given `f x` and `r`, returns some preimage of
`f x`. Dividing by `2 ^ (n + m)` gives the success probability of the inverter. -/
def successCount (f : List Bool → List Bool) (A : List Bool × List Bool → List Bool)
    (n m : ℕ) : ℕ :=
  (((univ : Finset (Bits n)) ×ˢ (univ : Finset (Bits m))).filter
    (fun xr => f (A (f (List.ofFn xr.1), List.ofFn xr.2)) = f (List.ofFn xr.1))).card

/-- `f` is a one-way function; see `authored/OneWayFunctions.lean` for the reading of each
clause. -/
def IsOneWayFunction (f : List Bool → List Bool) : Prop :=
  IsPolyTime f ∧
  ∀ A : List Bool × List Bool → List Bool, IsPolyTime A →
    ∀ m p : Polynomial ℕ, ∃ N : ℕ, ∀ n ≥ N,
      successCount f A n (n + m.eval n) * p.eval n < 2 ^ (n + (n + m.eval n))

/-- `f` is a one-way permutation: one-way, and for every `n` a bijection from the `n`-bit
strings onto the `n`-bit strings (so in particular length-preserving). -/
def IsOneWayPermutation (f : List Bool → List Bool) : Prop :=
  IsOneWayFunction f ∧
  ∀ n : ℕ, Set.BijOn f {x | x.length = n} {x | x.length = n}

/-- One-way permutations exist. -/
theorem one_way_permutations :
  ∃ f : List Bool → List Bool, IsOneWayPermutation f := by
  sorry
end Problem

end MathDB.OneWayPermutations
