/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1012.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1012. -/
import Mathlib

namespace Thesis.Erdos1012

/-!
# Erdős problem 1012

*Source:* https://www.erdosproblems.com/1012

Stated on the Thesis board for state unit 2350 and accepted after review.
-/

namespace Erdos1012

open SimpleGraph

/-- `Reaches k N` says that every graph on `n ≥ N` vertices with at least `C(n-k-1, 2) + C(k+2, 2) + 1` edges contains a cycle on exactly `n - k` vertices. -/
def Reaches (k N : ℕ) : Prop :=
  ∀ n : ℕ, N ≤ n → ∀ G : SimpleGraph (Fin n),
    (n - k - 1).choose 2 + (k + 2).choose 2 + 1 ≤ G.edgeSet.ncard →
      ∃ (v : Fin n) (c : G.Walk v v), c.IsCycle ∧ c.length = n - k

/-- `f k` is the least `N` such that `Reaches k N` (the least element of the set of such `N`). -/
noncomputable def f (k : ℕ) : ℕ := sInf {N | Reaches k N}

/-- Erdős problem 1012 (Woodall's bound, which the source records as settling the question): for every `k ≥ 0` the set of admissible thresholds is nonempty and `f k ≤ 2k + 3`, i.e. every graph on `n ≥ 2k+3` vertices with at least `C(n-k-1, 2) + C(k+2, 2) + 1` edges contains a cycle on exactly `n - k` vertices. -/
theorem erdos_1012 : ∀ k : ℕ, {N | Reaches k N}.Nonempty ∧ f k ≤ 2 * k + 3 := by
  sorry

end Erdos1012

end Thesis.Erdos1012
