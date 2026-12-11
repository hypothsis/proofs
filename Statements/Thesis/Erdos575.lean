/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos575.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos575. -/
import Mathlib

namespace Thesis.Erdos575

/-!
# Erdős problem 575

*Source:* https://www.erdosproblems.com/575

Stated on the Thesis board for state unit 2464 and accepted after review.
-/

namespace Erdos575

open Filter

/-- A finite graph, given by its number of vertices `k` and a simple graph on `Fin k`. A finite family of finite graphs is a `Finset` of these. -/
abbrev FinGraph : Type := Σ k : ℕ, SimpleGraph (Fin k)

/-- $\operatorname{ex}(n, \mathcal F)$: the maximum number of edges of a simple graph on $n$ vertices that contains no member of $\mathcal F$ as a (not necessarily induced) subgraph. The set of such edge counts is bounded by $\binom{n}{2}$; when it is empty (a member of $\mathcal F$ is contained in every graph on $n$ vertices, for example an edgeless graph on at most $n$ vertices) the value is `0`. For a single graph, $\operatorname{ex}(n, G) = \operatorname{ex}(n, \{G\})$. -/
noncomputable def ex (n : ℕ) (F : Finset FinGraph) : ℕ :=
  sSup {m : ℕ | ∃ G : SimpleGraph (Fin n), (∀ H ∈ F, ¬ H.2.IsContained G) ∧ G.edgeSet.ncard = m}

/-- Let $\mathcal F$ be a finite family of finite graphs, and let $\operatorname{ex}(n,\mathcal F)$ be the maximum number of edges of an $n$-vertex graph containing no member of $\mathcal F$ as a subgraph (not necessarily induced), with $\operatorname{ex}(n,G)=\operatorname{ex}(n,\{G\})$. If $\mathcal F$ contains at least one bipartite graph, must there be a bipartite $G\in\mathcal F$ and a constant $C_{\mathcal F}>0$ such that $\operatorname{ex}(n,G)\le C_{\mathcal F}\operatorname{ex}(n,\mathcal F)$ for all sufficiently large $n$? Stated as the answer being yes. A graph is bipartite when it is `Colorable 2`. -/
theorem erdos_575 :
    ∀ F : Finset FinGraph, (∃ H ∈ F, H.2.Colorable 2) →
      ∃ G ∈ F, G.2.Colorable 2 ∧ ∃ C : ℝ, 0 < C ∧
        ∀ᶠ n : ℕ in atTop, (ex n {G} : ℝ) ≤ C * (ex n F : ℝ) := by
  sorry

end Erdos575

end Thesis.Erdos575
