/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), StrongEdgeColoring.lean, under the MIT License. Vendored by Thesis as Thesis.StrongEdgeColoring. -/
import Mathlib

namespace Thesis.StrongEdgeColoring

/-!
# The strong edge coloring conjecture of Erdős and Nešetřil

*References:*
- [Er88] Erdős, P., *Problems and results in combinatorial analysis and graph theory*. Discrete Mathematics 72 (1988), 81–92.
- [FSGT90] Faudree, R. J., Schelp, R. H., Gyárfás, A. and Tuza, Zs., *The strong chromatic index of graphs*. Ars Combinatoria 29B (1990), 205–211.
- [An92] Andersen, L. D., *The strong chromatic index of a cubic graph is at most 10*. Discrete Mathematics 108 (1992), 231–252.
- [MR97] Molloy, M. and Reed, B., *A bound on the strong chromatic index of a graph*. Journal of Combinatorial Theory, Series B 69 (1997), 103–109.
- [HdJK22] Hurley, E., de Joannis de Verclos, R. and Kang, R. J., *An improved procedure for colouring graphs of bounded local density*. Advances in Combinatorics (2022). [arXiv:2007.07874](https://arxiv.org/abs/2007.07874)
- [Open Problem Garden](https://www.openproblemgarden.org/op/strong_edge_colouring_conjecture)
-/

namespace StrongEdgeColoring

/-- A strong edge coloring of `G`: any two distinct edges of the same color are at distance at least two, meaning that they share no vertex and that no edge of `G` joins an end of one to an end of the other. Each color class is then an induced matching. -/
def IsStrongEdgeColoring {V α : Type*} (G : SimpleGraph V) (c : G.edgeSet → α) : Prop :=
  ∀ e f : G.edgeSet, e ≠ f → c e = c f →
    ∀ u ∈ (e : Sym2 V), ∀ w ∈ (f : Sym2 V), u ≠ w ∧ ¬ G.Adj u w

/-- The number of colors in the conjecture for maximum degree `Δ`: $5\Delta^2/4$ when $\Delta$ is even and $(5\Delta^2 - 2\Delta + 1)/4$ when $\Delta$ is odd. Both are integers. -/
def bound (Δ : ℕ) : ℕ :=
  if Even Δ then 5 * Δ ^ 2 / 4 else (5 * Δ ^ 2 - 2 * Δ + 1) / 4

/--
Every finite graph of maximum degree $\Delta$ has a strong edge coloring with $5\Delta^2/4$ colors if $\Delta$ is even and $(5\Delta^2 - 2\Delta + 1)/4$ colors if $\Delta$ is odd. Erdős and Nešetřil posed this in 1985 (reported by Erdős in 1988). Blowing up each vertex of a 5-cycle into an independent set shows the bound would be best possible.

Andersen and, independently, Horák, Qing and Trotter proved the case $\Delta = 3$ (10 colors). Molloy and Reed proved a bound of $(2 - \varepsilon)\Delta^2$, improved to about $1.772\Delta^2$ by Hurley, de Joannis de Verclos and Kang. The conjecture is open for every $\Delta \ge 4$.
-/
theorem strong_edge_coloring (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∃ c : G.edgeSet → Fin (bound G.maxDegree), IsStrongEdgeColoring G c := by
  sorry

end StrongEdgeColoring

end Thesis.StrongEdgeColoring
