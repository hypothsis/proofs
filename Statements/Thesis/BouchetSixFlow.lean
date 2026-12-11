/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), BouchetSixFlow.lean, under the MIT License. Vendored by Thesis as Thesis.BouchetSixFlow. -/
import Mathlib

namespace Thesis.BouchetSixFlow

/-!
# Bouchet's 6-flow conjecture for signed graphs

*References:*
- [Bo83] Bouchet, A., *Nowhere-zero integral flows on a bidirected graph*. Journal of Combinatorial Theory, Series B 34 (1983), 279–292.
- [Zy87] Zýka, O., *Nowhere-zero 30-flow on bidirected graphs*. Thesis, Charles University, Prague (1987).
- [DeV13] DeVos, M., *Flows on bidirected graphs*. [arXiv:1310.8406](https://arxiv.org/abs/1310.8406)
- [Open Problem Garden](https://www.openproblemgarden.org/op/bouchets_6_flow_conjecture)

A finite signed multigraph is given by a finite vertex type `V`, a finite edge type `E`, two maps `src tgt : E → V`, and a sign `neg : E → Bool` that is `true` on negative edges. Loops and parallel edges are allowed. Each edge carries a fixed bidirection: a positive edge points out of `src e` and into `tgt e`, and a negative edge points out of both of its ends. Reversing one end of an edge and negating its value preserves a flow, so the existence of a nowhere-zero flow does not depend on this choice.
-/

namespace BouchetSixFlow

/-- The net outflow of `f` at `v`: a positive edge contributes `f e` at `src e` and `-f e` at `tgt e`; a negative edge contributes `f e` at both ends (so `2 * f e` at a negative loop). -/
def outflow {V E : Type*} [Fintype E] [DecidableEq V] (src tgt : E → V) (neg : E → Bool)
    (f : E → ℤ) (v : V) : ℤ :=
  ∑ e ∈ Finset.univ.filter (fun e => src e = v), f e +
    ∑ e ∈ Finset.univ.filter (fun e => tgt e = v), (if neg e then f e else -f e)

/-- `f` is an integer flow: the net outflow vanishes at every vertex. -/
def IsFlow {V E : Type*} [Fintype E] [DecidableEq V] (src tgt : E → V) (neg : E → Bool)
    (f : E → ℤ) : Prop :=
  ∀ v, outflow src tgt neg f v = 0

/--
Every finite signed graph that admits a nowhere-zero integer flow admits a nowhere-zero 6-flow, that is, a flow whose values all lie in $\{\pm1, \ldots, \pm5\}$. Bouchet conjectured this in 1983 and showed that 6 cannot be lowered.

Bouchet proved that a bound of 216 suffices, Zýka 30, DeVos 12, and Cheng, Lu, Luo and Zhang 11; the value 6 is open. It is known for 6-edge-connected signed graphs (Xu and Zhang) and, by a 2026 preprint of Nurse, for cyclically 5-edge-connected cubic signed graphs. When every edge is positive the statement is Seymour's 6-flow theorem.
-/
theorem bouchet_six_flow (V E : Type) [Fintype V] [Fintype E] [DecidableEq V]
    (src tgt : E → V) (neg : E → Bool)
    (h : ∃ f : E → ℤ, IsFlow src tgt neg f ∧ ∀ e, f e ≠ 0) :
    ∃ f : E → ℤ, IsFlow src tgt neg f ∧ ∀ e, f e ≠ 0 ∧ |f e| < 6 := by
  sorry

end BouchetSixFlow

end Thesis.BouchetSixFlow
