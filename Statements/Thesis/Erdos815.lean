/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos815.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos815. -/
import Mathlib

namespace Thesis.Erdos815

/-!
# Erdős problem 815

*Source:* https://www.erdosproblems.com/815

Stated on the Thesis board for state unit 2512 and accepted after review.
-/

namespace Erdos815

open Classical in
/-- A finite simple graph $G=(V,E)$ is degree $3$-critical when $|E|=2|V|-2$ and every nonempty proper induced subgraph has minimum degree at most $2$: $\delta(G[W])\le 2$ for every $\varnothing\ne W\subsetneq V$. -/
def IsDegreeThreeCritical {V : Type*} [Fintype V] (G : SimpleGraph V) : Prop :=
  G.edgeFinset.card = 2 * Fintype.card V - 2 ∧
    ∀ W : Set V, W.Nonempty → W ≠ Set.univ → (G.induce W).minDegree ≤ 2

/-- For every integer $\ell\ge 3$ there is a threshold $N_\ell$ such that for every $n\ge N_\ell$, every degree $3$-critical graph on $n$ vertices (that is, $|E|=2n-2$ and $\delta(G[W])\le 2$ for every $\varnothing\ne W\subsetneq V$) contains a cycle of length exactly $\ell$. -/
theorem erdos_815 :
    ∀ ℓ : ℕ, 3 ≤ ℓ → ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ G : SimpleGraph (Fin n),
      IsDegreeThreeCritical G → ∃ (v : Fin n) (c : G.Walk v v), c.IsCycle ∧ c.length = ℓ := by
  sorry

end Erdos815

end Thesis.Erdos815
