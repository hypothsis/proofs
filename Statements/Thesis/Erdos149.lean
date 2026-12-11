/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos149.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos149. -/
import Mathlib

namespace Thesis.Erdos149

/-!
# Erdős problem 149

*Source:* https://www.erdosproblems.com/149

Stated on the Thesis board for state unit 2395 and accepted after review.
-/

namespace Erdos149

universe u

/-- The square of the line graph of `G`, on the edge set of `G`: two distinct edges are adjacent when they share an endpoint or an edge of `G` joins an endpoint of one to an endpoint of the other. A proper coloring of this graph is exactly a partition of `E(G)` into induced matchings (its color classes). -/
def lineGraphSq {V : Type u} (G : SimpleGraph V) : SimpleGraph G.edgeSet where
  Adj e f := e ≠ f ∧ ∃ x ∈ (e : Sym2 V), ∃ y ∈ (f : Sym2 V), x = y ∨ G.Adj x y
  symm := ⟨by
    rintro e f ⟨hne, x, hx, y, hy, h⟩
    exact ⟨hne.symm, y, hy, x, hx, h.elim (fun h => Or.inl h.symm) (fun h => Or.inr h.symm)⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Erdős Problem 149 (Erdős and Nešetřil, 1985). Every finite graph $G$ of maximum degree $\Delta$ has strong chromatic index $\mathrm{sq}(G) \le \frac{5}{4}\Delta^2$: the edge set $E(G)$ can be partitioned into at most $\frac{5}{4}\Delta^2$ induced matchings, equivalently $\chi(L(G)^2) \le \frac{5}{4}\Delta^2$. -/
theorem erdos_149 :
    ∀ (V : Type u) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
      ∃ m : ℕ, 4 * m ≤ 5 * G.maxDegree ^ 2 ∧ (lineGraphSq G).Colorable m := by
  sorry

end Erdos149

end Thesis.Erdos149
