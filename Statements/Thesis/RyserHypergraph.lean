/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), RyserHypergraph.lean, under the MIT License. Vendored by Thesis as Thesis.RyserHypergraph. -/
import Mathlib

namespace Thesis.RyserHypergraph

/-!
# Ryser's conjecture on covers of multipartite hypergraphs

*References:*
- [He71] Henderson, J. R., *Permutation decompositions of (0,1)-matrices and decomposition transversals*. PhD thesis, California Institute of Technology (1971), where the conjecture is attributed to Ryser.
- [Ah01] Aharoni, R., *Ryser's conjecture for tripartite 3-graphs*. Combinatorica 21 (2001), 1–4.
- [Open Problem Garden](https://www.openproblemgarden.org/op/rysers_conjecture)

An $r$-partite $r$-uniform hypergraph has its vertices in $r$ parts, part `i` being the type `V i`, and each edge takes exactly one vertex from each part, so an edge is a function `e : (i : Fin r) → V i`. Two edges are disjoint exactly when they differ in every part. A cover is a set of vertices, a vertex being a part `i` with an element of `V i`, that meets every edge.
-/

namespace RyserHypergraph

/--
In every $r$-partite $r$-uniform hypergraph with $r \ge 2$, the smallest cover has at most $(r - 1)$ times as many vertices as the largest matching: if no $k + 1$ edges are pairwise disjoint, the edges can be covered by $(r - 1) k$ vertices. The conjecture is attributed to Ryser (published by his student Henderson, 1971).

The case $r = 2$ is König's theorem, and Aharoni proved $r = 3$ (2001); it is open for every $r \ge 4$. The bound would be sharp when a projective plane of order $r - 1$ exists.
-/
theorem ryser (r : ℕ) (hr : 2 ≤ r) (V : Fin r → Type) [∀ i, Fintype (V i)] [∀ i, DecidableEq (V i)]
    (H : Finset ((i : Fin r) → V i)) (k : ℕ)
    (hν : ∀ M ⊆ H, (∀ e ∈ M, ∀ f ∈ M, e ≠ f → ∀ i, e i ≠ f i) → M.card ≤ k) :
    ∃ C : Finset (Σ i, V i), C.card ≤ (r - 1) * k ∧ ∀ e ∈ H, ∃ i, (⟨i, e i⟩ : Σ i, V i) ∈ C := by
  sorry

end RyserHypergraph

end Thesis.RyserHypergraph
