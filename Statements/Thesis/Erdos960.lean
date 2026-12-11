/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos960.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos960. -/
import Mathlib

namespace Thesis.Erdos960

/-!
# Erdős problem 960

*Source:* https://www.erdosproblems.com/960

Stated on the Thesis board for state unit 2534 and accepted after review.
-/

open Asymptotics Filter

namespace Erdos960

/-- The Euclidean plane `ℝ²`. -/
abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- No `k` points of `A` lie on a line. -/
def NoKOnALine (k : ℕ) (A : Finset E2) : Prop :=
  ∀ S ⊆ A, S.card = k → ¬ Collinear ℝ (S : Set E2)

/-- The line through the two points of `S` (a 2-element subset of `A`) is ordinary for `A`: it
contains no point of `A` other than those two. -/
def IsOrdinary (A S : Finset E2) : Prop :=
  ∀ c ∈ A, Collinear ℝ (insert c (S : Set E2)) → c ∈ S

open Classical in
/-- The number of ordinary lines of `A`: each ordinary line is determined by the unique pair of
points of `A` on it, so this counts the pairs `{a, b} ⊆ A` whose line is ordinary. -/
noncomputable def ordinaryLines (A : Finset E2) : ℕ :=
  ((A.powersetCard 2).filter fun S => IsOrdinary A S).card

/-- `A` contains `r` points all of whose `r choose 2` determined lines are ordinary (for `A`). -/
def HasOrdinaryClique (r : ℕ) (A : Finset E2) : Prop :=
  ∃ A' ⊆ A, A'.card = r ∧ ∀ S ∈ A'.powersetCard 2, IsOrdinary A S

/-- `f_{r,k}(n)`: the least `m` such that every set `A` of `n` points in the plane with no `k` on a
line and at least `m` ordinary lines contains `r` points all of whose determined lines are
ordinary. (Every `m` above the number of pairs works, so the set is nonempty.) -/
noncomputable def f (r k n : ℕ) : ℕ :=
  sInf {m | ∀ A : Finset E2, A.card = n → NoKOnALine k A → m ≤ ordinaryLines A →
    HasOrdinaryClique r A}

/-- Erdős Problem 960. Let `r, k ≥ 2` be fixed and let `A ⊆ ℝ²` be a set of `n` points with no `k`
points on a line. Let `f_{r,k}(n)` be the threshold such that if `A` has at least `f_{r,k}(n)`
ordinary lines (lines containing exactly two points of `A`) then there is `A' ⊆ A` of `r` points
such that all `r choose 2` lines determined by `A'` are ordinary. Is it true that
`f_{r,k}(n) = o(n²)`?

(The problem asks further whether perhaps even `f_{r,k}(n) ≪ n`; this states the first question.) -/
theorem erdos_960 :
    ∀ r k : ℕ, 2 ≤ r → 2 ≤ k →
      (fun n : ℕ => (f r k n : ℝ)) =o[atTop] (fun n : ℕ => (n : ℝ) ^ 2) := by
  sorry

end Erdos960

end Thesis.Erdos960
