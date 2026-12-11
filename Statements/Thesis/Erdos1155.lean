/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1155.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1155. -/
import Mathlib

namespace Thesis.Erdos1155

/-!
# Erdős problem 1155

*Source:* https://www.erdosproblems.com/1155

Stated on the Thesis board for state unit 2377 and accepted after review.
-/

namespace Erdos1155

open Filter Topology

open Classical in
/-- One step of the triangle removal process on `Fin n`: if `G` contains a triangle, choose one uniformly from all its triangles (the 3-cliques of `G`) and delete its three edges; a triangle-free graph is left unchanged, so it is absorbing. -/
noncomputable def step {n : ℕ} (G : SimpleGraph (Fin n)) : PMF (SimpleGraph (Fin n)) :=
  if h : (G.cliqueFinset 3).Nonempty then
    (PMF.uniformOfFinset (G.cliqueFinset 3) h).map
      fun t => G.deleteEdges (t.sym2 : Set (Sym2 (Fin n)))
  else
    PMF.pure G

/-- The law of the final triangle-free graph `G_τ`, starting from `G_0 = K_n`. Each nontrivial step deletes exactly three edges, so `τ ≤ \binom n2 / 3 < n^2`; since triangle-free graphs are fixed by `step`, running `n^2` steps gives the law of `G_τ`. -/
noncomputable def finalGraph (n : ℕ) : PMF (SimpleGraph (Fin n)) :=
  (fun μ : PMF (SimpleGraph (Fin n)) => μ.bind step)^[n ^ 2] (PMF.pure ⊤)

/-- The law of `f(n) = |E(G_τ)|`. -/
noncomputable def finalEdges (n : ℕ) : PMF ℕ :=
  (finalGraph n).map fun G => G.edgeSet.ncard

/-- The expectation `\mathbb E f(n)`. -/
noncomputable def expectedFinalEdges (n : ℕ) : ℝ :=
  ∑' k : ℕ, ((finalEdges n) k).toReal * (k : ℝ)

/-- Start with $G_0 = K_n$ and repeatedly delete the three edges of a triangle chosen uniformly from all triangles of the current graph, stopping at the first triangle-free graph $G_\tau$; let $f(n) = |E(G_\tau)|$. Then for every fixed $\varepsilon > 0$, $\mathbb P\left(n^{3/2-\varepsilon} < f(n) < n^{3/2+\varepsilon}\right) \to 1$ as $n \to \infty$, and, separately, there are positive constants $c, C$ such that $c n^{3/2} \le \mathbb E f(n) \le C n^{3/2}$ for all sufficiently large $n$. -/
theorem erdos_1155 :
    (∀ ε : ℝ, 0 < ε →
      Tendsto
        (fun n : ℕ => (finalEdges n).toOuterMeasure
          {k : ℕ | (n : ℝ) ^ ((3 : ℝ) / 2 - ε) < (k : ℝ) ∧ (k : ℝ) < (n : ℝ) ^ ((3 : ℝ) / 2 + ε)})
        atTop (𝓝 1)) ∧
    (∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ᶠ n : ℕ in atTop,
      c * (n : ℝ) ^ ((3 : ℝ) / 2) ≤ expectedFinalEdges n ∧
        expectedFinalEdges n ≤ C * (n : ℝ) ^ ((3 : ℝ) / 2)) := by
  sorry

end Erdos1155

end Thesis.Erdos1155
