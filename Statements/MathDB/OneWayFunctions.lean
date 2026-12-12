/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/405776/AOneWayFunctions_prove.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.OneWayFunctions: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.OneWayFunctions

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

/-- `f` is a one-way function (Goldreich, Foundations of Cryptography I, Definition 2.2.1):
it is computable in polynomial time, and for every polynomial-time inverter `A`, every
polynomial bound `m` on its random bits and every polynomial `p`, for all sufficiently
large `n` the probability over a uniform `n`-bit `x` and `n + m(n)` uniform random bits
that `A (f x, r)` is a preimage of `f x` is smaller than `1 / p(n)`.

A probabilistic polynomial-time algorithm is modelled as a deterministic polynomial-time
function of the pair (input, random bits). The inverter receives `n + m(n)` random bits
rather than `m(n)`, so that its input has length at least `n` whatever the length of
`f x`; this plays the role of the auxiliary input `1^n` in the textbook definition. -/
def IsOneWayFunction (f : List Bool → List Bool) : Prop :=
  IsPolyTime f ∧
  ∀ A : List Bool × List Bool → List Bool, IsPolyTime A →
    ∀ m p : Polynomial ℕ, ∃ N : ℕ, ∀ n ≥ N,
      successCount f A n (n + m.eval n) * p.eval n < 2 ^ (n + (n + m.eval n))

/-- One-way functions exist. -/
theorem one_way_functions :
  ∃ f : List Bool → List Bool, IsOneWayFunction f := by
  sorry
end Problem

end MathDB.OneWayFunctions
