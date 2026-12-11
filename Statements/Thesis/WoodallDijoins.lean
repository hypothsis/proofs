/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), WoodallDijoins.lean, under the MIT License. Vendored by Thesis as Thesis.WoodallDijoins. -/
import Mathlib

namespace Thesis.WoodallDijoins

/-!
# Woodall's conjecture on disjoint dijoins

*References:*
- [Wo78] Woodall, D. R., *Menger and König systems*. In *Theory and Applications of Graphs*, Lecture Notes in Mathematics 642, Springer (1978).
- [LY78] Lucchesi, C. L. and Younger, D. H., *A minimax theorem for directed graphs*. Journal of the London Mathematical Society (2) 17 (1978), 369–374.
- [ACZ22] Abdi, A., Cornuéjols, G. and Zlatin, M., *On packing dijoins in digraphs and weighted digraphs*. [arXiv:2202.00392](https://arxiv.org/abs/2202.00392)
- [Wikipedia](https://en.wikipedia.org/wiki/Woodall%27s_conjecture)
- [Open Problem Garden](https://www.openproblemgarden.org/op/woodalls_conjecture)

A finite directed multigraph is given by finite types `V` and `E` and maps `src tgt : E → V`, the tail and head of each arc. Loops and parallel arcs are allowed.
-/

namespace WoodallDijoins

variable {V E : Type*}

/-- `S` is the source side of a directed cut: it is neither empty nor everything, and no arc enters it. -/
def IsDicutSide (src tgt : E → V) (S : Set V) : Prop :=
  S.Nonempty ∧ Sᶜ.Nonempty ∧ ∀ e, ¬ (src e ∉ S ∧ tgt e ∈ S)

/-- The arcs leaving `S`. When `S` is a dicut side, these form a directed cut. -/
def dicut (src tgt : E → V) (S : Set V) : Set E :=
  {e | src e ∈ S ∧ tgt e ∉ S}

/-- A dijoin is a set of arcs meeting every directed cut. -/
def IsDijoin (src tgt : E → V) (J : Set E) : Prop :=
  ∀ S, IsDicutSide src tgt S → (J ∩ dicut src tgt S).Nonempty

/--
In every finite digraph, the minimum size of a directed cut equals the maximum number of pairwise disjoint dijoins. Woodall conjectured this in 1978. The maximum can never exceed the minimum, so the content is: if every directed cut has at least $k$ arcs, there are $k$ pairwise disjoint dijoins. The Lucchesi–Younger theorem is the dual min-max statement. Woodall's conjecture is open; it is known in special classes of digraphs.

If the underlying graph is disconnected, a component gives an empty directed cut, so the hypothesis forces $k = 0$.
-/
theorem woodall (V E : Type) [Finite V] [Finite E] (src tgt : E → V) (k : ℕ)
    (h : ∀ S, IsDicutSide src tgt S → k ≤ (dicut src tgt S).ncard) :
    ∃ J : Fin k → Set E, (∀ i, IsDijoin src tgt (J i)) ∧
      Pairwise (fun i j => Disjoint (J i) (J j)) := by
  sorry

end WoodallDijoins

end Thesis.WoodallDijoins
