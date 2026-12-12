/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit a112aa3920fb2ca51721c59b0fb85732c340fe72), problems/315850/ABirchSwinnertonDyer.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.BirchSwinnertonDyer: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.BirchSwinnertonDyer

/-
Copyright 2026 The Formal Conjectures Authors.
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


namespace Problem

/-- The L-series of `E` has the meromorphic continuation `L`: `L` is meromorphic on `ℂ` and
agrees with `E.LSeries` on `Re s > 3/2`, where the series converges absolutely. -/
def HasMeromorphicContinuation {K : Type*} [Field K] [NumberField K] (E : WeierstrassCurve K)
    (L : ℂ → ℂ) : Prop :=
  Meromorphic L ∧ ∀ s : ℂ, 3 / 2 < s.re → L s = E.LSeries s

/-- The weak Birch and Swinnerton-Dyer conjecture for a number field `K`: for every elliptic
curve `E` over `K`, a meromorphic continuation of its L-series has order `rank E(K)` at `s = 1`.
The rank is `AddCommGroup.freeRank`, which needs `E(K)` finitely generated; that is the
Mordell–Weil theorem, which Mathlib does not have, so it appears as a hypothesis. -/
def Weak (K : Type*) [Field K] [NumberField K] [DecidableEq K] : Prop :=
  ∀ (E : WeierstrassCurve K) [E.IsElliptic] [AddGroup.FG E.toAffine.Point] (L : ℂ → ℂ),
    HasMeromorphicContinuation E L →
      meromorphicOrderAt L 1 = AddCommGroup.freeRank E.toAffine.Point

/-- The weak Birch and Swinnerton-Dyer conjecture over `ℚ`, a Clay Millennium Prize problem. -/
theorem birch_swinnerton_dyer :
  Weak ℚ := by
  sorry
end Problem

end MathDB.BirchSwinnertonDyer
