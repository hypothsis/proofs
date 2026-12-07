/- From Thesis (https://git.thsis.org/thsis/checker, commit d2e20bd39290ceabd071db80b00c41c4ffcac4dd), Antimagic.lean, under the MIT License. Vendored by Thesis as Thesis.Antimagic. -/
import Mathlib

namespace Thesis.Antimagic

/-!
# The antimagic graph conjecture of Hartsfield and Ringel

*References:*
- [HR90] Hartsfield, N. and Ringel, G., *Pearls in Graph Theory: A Comprehensive Introduction*. Academic Press, Boston (1990).
- [AKLRY04] Alon, N., Kaplan, G., Lev, A., Roditty, Y. and Yuster, R., *Dense graphs are antimagic*. Journal of Graph Theory 47 (2004), 297–309.
- [BBV15] Bérczi, K., Bernáth, A. and Vizer, M., *Regular graphs are antimagic*. Electronic Journal of Combinatorics 22 (2015), P3.34.
- [Wikipedia](https://en.wikipedia.org/wiki/Antimagic_graph)
-/

namespace Antimagic

/-- `G` is antimagic: there is a bijection from its `m` edges to the labels `1, …, m` such that the sums of the labels at the vertices are pairwise distinct. Edge labels are stored as `f e + 1` for a bijection `f` onto `Fin m`. -/
def IsAntimagic {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] :
    Prop :=
  ∃ f : G.edgeSet ≃ Fin (Fintype.card G.edgeSet),
    Function.Injective fun v : V =>
      ∑ e ∈ Finset.univ.filter (fun e : G.edgeSet => v ∈ (e : Sym2 V)), ((f e : ℕ) + 1)

/--
Every finite connected graph other than $K_2$ is antimagic: its $m$ edges can be labeled with $1, 2, \ldots, m$, each label used once, so that no two vertices have the same sum of labels on their incident edges. Hartsfield and Ringel conjectured this in 1990.

$K_2$ is the only connected graph that fails, since both of its vertices get the single label. The conjecture is known for dense graphs (Alon, Kaplan, Lev, Roditty and Yuster), regular graphs (Bérczi, Bernáth and Vizer, and Chang, Liang, Pan and Zhu), and some families of trees; it is open in general, including for trees. A connected graph on two vertices is $K_2$, so excluding $K_2$ is `Fintype.card V ≠ 2`.
-/
theorem antimagic (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (hconn : G.Connected) (hK2 : Fintype.card V ≠ 2) : IsAntimagic G := by
  sorry

end Antimagic

end Thesis.Antimagic
