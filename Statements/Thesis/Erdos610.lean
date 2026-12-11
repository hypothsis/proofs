/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos610.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos610. -/
import Mathlib

namespace Thesis.Erdos610

/-!
# Erdős problem 610

*Source:* https://www.erdosproblems.com/610

Stated on the Thesis board for state unit 2474 and accepted after review.
-/

namespace Erdos610

/-- `T` meets every maximal clique of `G` on at least two vertices. Maximal cliques on one vertex (isolated vertices) are left out, as in the Erdős–Gallai–Tuza notion of clique transversal: otherwise the edgeless graph on $n$ vertices has $\tau = n$ and every bound of the form $n - f(n)$ with $f(n) > 0$ fails trivially. -/
def IsCliqueTransversal {V : Type*} (G : SimpleGraph V) (T : Finset V) : Prop :=
  ∀ s : Set V, Maximal G.IsClique s → s.Nontrivial → ∃ v ∈ T, v ∈ s

/-- The clique transversal number $\tau(G)$: the least number of vertices that include at least one vertex from each maximal clique of `G` on at least two vertices. -/
noncomputable def cliqueTransversalNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k | ∃ T : Finset V, IsCliqueTransversal G T ∧ T.card = k}

/-- For a graph $G$ let $\tau(G)$ be the minimal number of vertices that include at least one from each maximal clique of $G$ on at least two vertices (the clique transversal number). Is it true that if $G$ has $n$ vertices then $\tau(G) \leq n - \omega(n)\sqrt{n}$ for some $\omega(n) \to \infty$? Stating the bound for every $n$ loses nothing: $\tau(G) \leq n$ always holds, so $\omega$ may be set to $0$ below any threshold. The stronger form $\tau(G) \leq n - c\sqrt{n \log n}$ with an absolute constant $c > 0$, asked as "or even" in the wording, is a separate target and is not stated here. -/
theorem erdos_610 :
    ∃ ω : ℕ → ℝ, Filter.Tendsto ω Filter.atTop Filter.atTop ∧
      ∀ n : ℕ, ∀ G : SimpleGraph (Fin n),
        (cliqueTransversalNumber G : ℝ) ≤ (n : ℝ) - ω n * Real.sqrt (n : ℝ) := by
  sorry

end Erdos610

end Thesis.Erdos610
