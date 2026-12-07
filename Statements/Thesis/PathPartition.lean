/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), PathPartition.lean, under the MIT License. Vendored by Thesis as Thesis.PathPartition. -/
import Mathlib

namespace Thesis.PathPartition

/-!
# The Path Partition Conjecture

*References:*
- [LPX83] Laborde, J.-M., Payan, C. and Xuong, N. H., *Independent sets and longest directed paths in digraphs*. Graphs and Other Combinatorial Topics (Prague, 1982), Teubner-Texte zur Mathematik 59, Teubner, Leipzig (1983), 173–177.
- [Fr13] Frick, M., *A survey of the Path Partition Conjecture*. Discussiones Mathematicae Graph Theory 33 (2013).
-/

namespace PathPartition

/-- Every path of `H` has at most `a` vertices; that is, $\tau(H) \le a$, where $\tau(H)$ is the number of vertices of a longest path of `H`. A path of length `p.length` has `p.length + 1` vertices. -/
def PathsAtMost {W : Type*} (H : SimpleGraph W) (a : ℕ) : Prop :=
  ∀ (u v : W) (p : H.Walk u v), p.IsPath → p.length + 1 ≤ a

/--
Let $G$ be a finite graph and let $a, b$ be natural numbers with $\tau(G) \le a + b$, where $\tau(G)$ is the number of vertices of a longest path in $G$. Then the vertex set of $G$ can be split into two parts $A$ and $B$ such that $\tau(G[A]) \le a$ and $\tau(G[B]) \le b$. This is the Path Partition Conjecture, attributed to Lovász and Mihók (1981); it appears in print in the 1982 paper of Laborde, Payan and Xuong.

It is known for small $a$ and for several graph classes (see Frick's survey); a stronger form has been proved for $a \le 9$ (de Wet and Frick, 2026). A 2014 arXiv preprint claims a proof, which has not been accepted; the conjecture is open in general. Its directed analogue was reported false in a 2026 preprint, which does not bear on the undirected statement here. The parts are `A` and its complement, and $\tau(G[A]) \le a$ is `PathsAtMost (G.induce A) a`.
-/
theorem path_partition (V : Type) [Fintype V] (G : SimpleGraph V) (a b : ℕ)
    (h : PathsAtMost G (a + b)) :
    ∃ A : Set V, PathsAtMost (G.induce A) a ∧ PathsAtMost (G.induce Aᶜ) b := by
  sorry

end PathPartition

end Thesis.PathPartition
