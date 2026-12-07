/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), StrongColorability.lean, under the MIT License. Vendored by Thesis as Thesis.StrongColorability. -/
import Mathlib

namespace Thesis.StrongColorability

/-!
# Strong colorability with twice the maximum degree

*References:*
- [Al88] Alon, N., *The linear arboricity of graphs*. Israel Journal of Mathematics 62 (1988), 311–325.
- [Fe90] Fellows, M. R., *Transversals of vertex partitions in graphs*. SIAM Journal on Discrete Mathematics 3 (1990), 206–215.
- [Ha04] Haxell, P. E., *On the strong chromatic number*. Combinatorics, Probability and Computing 13 (2004), 857–865.
- [Open Problem Garden](https://www.openproblemgarden.org/op/strong_colorability)

A graph on a vertex set divisible into blocks of size $k$ is strongly $k$-colorable when, for every partition of the vertices into blocks of size $k$, there is a proper $k$-coloring in which every block gets $k$ distinct colors. Graphs whose order is not a multiple of $k$ are padded with isolated vertices, which do not change the maximum degree, so the statement below covers them.
-/

namespace StrongColorability

/--
Every finite graph of maximum degree at most $\Delta$ is strongly $2\Delta$-colorable: for every partition of its vertices into blocks of exactly $2\Delta$ vertices there is a proper coloring with $2\Delta$ colors that is injective on each block. The Open Problem Garden lists this conjecture under Aharoni, Alon and Haxell. Haxell proved that $3\Delta - 1$ colors suffice; $2\Delta$ is open.

Blocks are the fibers of `P : V → ι`. Each vertex's block has exactly `2 * Δ` vertices.
-/
theorem strong_colorability (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (Δ : ℕ) (hΔ : G.maxDegree ≤ Δ) (ι : Type) [DecidableEq ι] (P : V → ι)
    (hP : ∀ v, (Finset.univ.filter (fun w => P w = P v)).card = 2 * Δ) :
    ∃ c : V → Fin (2 * Δ), (∀ u v, G.Adj u v → c u ≠ c v) ∧
      ∀ u v, P u = P v → u ≠ v → c u ≠ c v := by
  sorry

end StrongColorability

end Thesis.StrongColorability
