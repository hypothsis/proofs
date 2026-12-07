/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), ThomassePath.lean, under the MIT License. Vendored by Thesis as Thesis.ThomassePath. -/
import Mathlib

namespace Thesis.ThomassePath

/-!
# Thomassé's directed path conjecture

*References:*
- [Su06] Sullivan, B. D., *A summary of problems and results related to the Caccetta–Häggkvist conjecture*. [arXiv:math/0605646](https://arxiv.org/abs/math/0605646)
- [CK24] Cheng, Y. and Keevash, P., *On the length of directed paths in digraphs*. [arXiv:2402.16776](https://arxiv.org/abs/2402.16776)

An oriented graph is modeled by its arc relation `adj` on a finite vertex type, with no loops and no pair of opposite arcs. A directed path with `m` arcs is an injective map `p : Fin (m + 1) → V` with an arc from each vertex to the next.
-/

namespace ThomassePath

/-- `p` is a directed path with `m` arcs: its vertices are distinct and each has an arc to the next. -/
def IsDiPath {V : Type*} (adj : V → V → Prop) {m : ℕ} (p : Fin (m + 1) → V) : Prop :=
  Function.Injective p ∧ ∀ i : Fin m, adj (p i.castSucc) (p i.succ)

/--
Every finite nonempty oriented graph in which every vertex has out-degree at least $k$ contains a directed path with $2k$ arcs. Thomassé conjectured this (it is recorded in Sullivan's 2006 survey). Regular tournaments on $2k + 1$ vertices show that $2k$ cannot be increased.

Jackson proved it when the in-degrees are also at least $k$. Without that assumption the best bound for every $k$ is $3k/2$ (Thomassé; Cheng and Keevash), and a 2026 preprint gives $2k - o(k)$ for large $k$; the exact statement is open. Nonemptiness is needed because the empty digraph satisfies the degree condition vacuously.
-/
theorem thomasse_path (V : Type) [Fintype V] [Nonempty V] (adj : V → V → Prop) [DecidableRel adj]
    (hloop : ∀ v, ¬ adj v v) (horient : ∀ u v, adj u v → ¬ adj v u) (k : ℕ)
    (hdeg : ∀ v, k ≤ (Finset.univ.filter (adj v)).card) :
    ∃ p : Fin (2 * k + 1) → V, IsDiPath adj p := by
  sorry

end ThomassePath

end Thesis.ThomassePath
