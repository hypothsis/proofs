/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos638.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos638. -/
import Mathlib

namespace Thesis.Erdos638

/-!
# Erdős problem 638

*Source:* https://www.erdosproblems.com/638

Stated on the Thesis board for state unit 2484 and accepted after review.
-/

namespace Erdos638

open SimpleGraph

/-- Every coloring of the edges of $G$ with colors from `α` has a monochromatic triangle: three pairwise adjacent vertices $x, y, z$ whose edges $xy$, $yz$, $xz$ get the same color. -/
def ArrowsTriangle {V : Type*} (G : SimpleGraph V) (α : Type*) : Prop :=
  ∀ c : G.edgeSet → α, ∃ x y z : V, ∃ (hxy : G.Adj x y) (hyz : G.Adj y z) (hxz : G.Adj x z),
    c ⟨s(x, y), hxy⟩ = c ⟨s(y, z), hyz⟩ ∧ c ⟨s(x, y), hxy⟩ = c ⟨s(x, z), hxz⟩

/-- Let $S$ be a family of finite graphs such that for every $n$ there is some $G_n \in S$ such that if the edges of $G_n$ are colored with $n$ colors then there is a monochromatic triangle. Is it true that for every infinite cardinal $\aleph$ there is a graph $G$ of which every finite subgraph is in $S$ and such that if the edges of $G$ are colored with $\aleph$ many colors then there is a monochromatic triangle? The answer is no, already for $\aleph = \aleph_0$, and the statement is this answer: some family $S$, closed under subgraphs and meeting the hypothesis, admits no such $G$ for countably many colors.

The witness is the family of finite graphs with no $K_{5,5}$ subgraph. By Rödl and Ruciński (Threshold functions for Ramsey properties, J. Amer. Math. Soc. 8 (1995)), the random graph $G(n, C_k n^{-1/2})$ arrows $K_3$ in $k$ colors asymptotically almost surely, while its expected number of copies of $K_{5,5}$ is at most $n^{10} (C_k n^{-1/2})^{25} = C_k^{25} n^{-5/2}$, so the family meets the hypothesis. A graph whose finite subgraphs all lie in it contains no $K_{5,5}$; by Erdős and Hajnal (On chromatic number of graphs and set-systems, Acta Math. Acad. Sci. Hungar. 17 (1966)), every graph of uncountable chromatic number contains $K_{n,\aleph_1}$ for every finite $n$, so such a graph has a proper vertex coloring $f$ with countably many colors, and coloring each edge $uv$ by the unordered pair $\{f(u), f(v)\}$ leaves no monochromatic triangle. A countable color set embeds into every infinite one, so the same $S$ admits no such $G$ for any infinite cardinal $\aleph$.

The family $S$ is given by its members on each vertex set $\{0, \dots, n-1\}$; a finite graph is in $S$ when it is isomorphic to such a member, and $H \sqsubseteq F$ says that $H$ is isomorphic to a (not necessarily induced) subgraph of $F$. The witness family is monotone, so the answer is the same when $S$ is only required to be closed under induced subgraphs; with no closure at all the literal wording fails trivially, since a family that omits the one-vertex graph admits no nonempty $G$. -/
theorem erdos_638 :
    ∃ S : (n : ℕ) → SimpleGraph (Fin n) → Prop,
      (∀ (m n : ℕ) (F : SimpleGraph (Fin m)) (H : SimpleGraph (Fin n)), H ⊑ F → S m F → S n H) ∧
      (∀ k : ℕ, ∃ (m : ℕ) (F : SimpleGraph (Fin m)), S m F ∧ ArrowsTriangle F (Fin k)) ∧
      ∀ (V : Type) (G : SimpleGraph V),
        (∀ (n : ℕ) (H : SimpleGraph (Fin n)), H ⊑ G → S n H) → ¬ ArrowsTriangle G ℕ := by
  sorry

end Erdos638

end Thesis.Erdos638
