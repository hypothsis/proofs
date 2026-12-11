/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos84.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos84. -/
import Mathlib

namespace Thesis.Erdos84

/-!
# Erdős problem 84

*Source:* https://www.erdosproblems.com/84

Stated on the Thesis board for state unit 2513 and accepted after review.
-/

namespace Erdos84

/-- The cycle set $\mathcal{S}(G)$ of a graph $G$: the set of lengths $\ell$ such that $G$ contains a cycle of length $\ell$. For a graph on $n$ vertices it is a subset of $\{3, \ldots, n\}$, since a cycle in a simple graph has length at least $3$ and at most the number of vertices. -/
def cycleSet {V : Type*} (G : SimpleGraph V) : Set ℕ :=
  {ℓ | ∃ (v : V) (p : G.Walk v v), p.IsCycle ∧ p.length = ℓ}

/-- $f(n)$: the number of distinct cycle sets $\mathcal{S}(G)$ attained by graphs $G$ on $n$ vertices (the vertex set `Fin n`; the range is finite because there are finitely many such graphs). -/
noncomputable def f (n : ℕ) : ℕ :=
  Set.ncard (Set.range (fun G : SimpleGraph (Fin n) => cycleSet G))

/-- For a graph $G$ on $n$ vertices let $\mathcal{S}(G) = \{\ell \in \{3, \ldots, n\} : G \text{ contains a cycle of length } \ell\}$, and let $f(n)$ be the number of distinct sets $\mathcal{S}(G)$ attained by graphs on $n$ vertices. Then, as $n \to \infty$, both $f(n) = o(2^n)$ and $f(n) / 2^{n/2} \to \infty$. -/
theorem erdos_84 :
    (fun n : ℕ => (f n : ℝ)) =o[Filter.atTop] (fun n : ℕ => (2 : ℝ) ^ n) ∧
      Filter.Tendsto (fun n : ℕ => (f n : ℝ) / (2 : ℝ) ^ ((n : ℝ) / 2))
        Filter.atTop Filter.atTop := by
  sorry

end Erdos84

end Thesis.Erdos84
