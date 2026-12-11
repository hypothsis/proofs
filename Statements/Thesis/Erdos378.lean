/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos378.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos378. -/
import Mathlib

namespace Thesis.Erdos378

/-!
# Erdős problem 378

*Source:* https://www.erdosproblems.com/378

Stated on the Thesis board for state unit 2428 and accepted after review.
-/

namespace Erdos378

open Filter Topology

/-- The number of indices $1 \le k < n$ for which $\binom{n}{k}$ is squarefree. -/
def squarefreeCount (n : ℕ) : ℕ :=
  ((Finset.Ico 1 n).filter fun k => Squarefree (n.choose k)).card

/-- The set of $n$ for which $\binom{n}{k}$ is squarefree for at least $r$ indices $1 \le k < n$. -/
def rowsWithAtLeast (r : ℕ) : Set ℕ :=
  {n | r ≤ squarefreeCount n}

open scoped Classical in
/-- A set $S \subseteq \mathbb{N}$ has natural density $d$ when $\#(S \cap [0, N)) / N \to d$ as $N \to \infty$. -/
def HasNatDensity (S : Set ℕ) (d : ℝ) : Prop :=
  Tendsto (fun N : ℕ => (((Finset.range N).filter (· ∈ S)).card : ℝ) / N) atTop (𝓝 d)

/-- For every fixed $r \ge 0$, the set of integers $n$ for which $\binom{n}{k}$ is squarefree for at least $r$ indices $1 \le k < n$ has a natural density, and that density is positive. -/
theorem erdos_378 : ∀ r : ℕ, ∃ d : ℝ, 0 < d ∧ HasNatDensity (rowsWithAtLeast r) d := by
  sorry

end Erdos378

end Thesis.Erdos378
