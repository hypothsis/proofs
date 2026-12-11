/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos1016.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1016. -/
import Mathlib

namespace Thesis.Erdos1016

/-!
# Erdős problem 1016

*Source:* https://www.erdosproblems.com/1016

Stated on the Thesis board for state unit 2352 and accepted after review.
-/

open Filter

namespace Erdos1016

/-- A graph on `Fin n` is pancyclic: it contains a cycle of length `k` for every `3 ≤ k ≤ n`. -/
def IsPancyclic {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ k, 3 ≤ k → k ≤ n → ∃ (v : Fin n) (w : G.Walk v v), w.IsCycle ∧ w.length = k

/-- The least number of edges of a pancyclic graph on `n` vertices (the complete graph is one, so the set is nonempty). -/
noncomputable def minPancyclicEdges (n : ℕ) : ℕ :=
  sInf {e : ℕ | ∃ G : SimpleGraph (Fin n), IsPancyclic G ∧ G.edgeSet.ncard = e}

/-- `h(n)`: the least `h` such that some graph on `n` vertices with `n + h` edges is pancyclic. -/
noncomputable def h (n : ℕ) : ℤ := (minPancyclicEdges n : ℤ) - n

/-- The iterated logarithm `log_* x`: the number of times `log₂` must be applied to `x` to reach a value `≤ 1`. -/
noncomputable def logStar (x : ℝ) : ℕ := sInf {k : ℕ | (Real.logb 2)^[k] x ≤ 1}

/-- Erdős Problem 1016 (a problem of Bondy). Let `h(n)` be minimal such that there is a graph on `n` vertices with `n + h(n)` edges which contains a cycle on `k` vertices for all `3 ≤ k ≤ n`. Estimate `h(n)`; in particular, is it true that `h(n) ≥ log₂ n + log_* n - O(1)`, where `log_*` is the iterated logarithm? Stated as the answer being yes: there is a constant `C` with `h(n) ≥ log₂ n + log_* n - C` for all sufficiently large `n`. -/
theorem erdos_1016 :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop,
      Real.logb 2 n + logStar n - C ≤ (h n : ℝ) := by
  sorry

end Erdos1016

end Thesis.Erdos1016
