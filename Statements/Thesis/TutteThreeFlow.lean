/- From Thesis (https://git.thsis.org/thsis/checker, commit c74464adc399d66affb91213e7290d92c91615d0), TutteThreeFlow.lean, under the MIT License. Vendored by Thesis as Thesis.TutteThreeFlow. -/
import Mathlib

namespace Thesis.TutteThreeFlow

/-!
# Tutte's 3-flow conjecture

*References:*
- [Th12] Thomassen, C., *The weak 3-flow conjecture and the weak circular flow conjecture*. Journal of Combinatorial Theory, Series B 102 (2012), 521–529.
- [LTWZ13] Lovász, L. M., Thomassen, C., Wu, Y. and Zhang, C.-Q., *Nowhere-zero 3-flows and modulo k-orientations*. Journal of Combinatorial Theory, Series B 103 (2013), 587–598.
- [Wikipedia](https://en.wikipedia.org/wiki/Nowhere-zero_flow)
- [Open Problem Garden](https://www.openproblemgarden.org/op/3_flow_conjecture)

A finite multigraph is given by a finite vertex type `V`, a finite edge type `E`, and two maps `src tgt : E → V`. Loops and parallel edges are allowed. The pair `(src, tgt)` is a reference orientation; whether a nowhere-zero flow exists does not depend on it.
-/

namespace TutteThreeFlow

variable {V E : Type*}

/-- The edges with exactly one end in `S`. -/
def cut (src tgt : E → V) (S : Set V) : Set E :=
  {e | (src e ∈ S ∧ tgt e ∉ S) ∨ (src e ∉ S ∧ tgt e ∈ S)}

/-- `k`-edge-connected: every split of the vertices into two nonempty sides is crossed by at least `k` edges. By Menger's theorem this is the usual notion (connected after deleting any `k - 1` edges). -/
def EdgeConnected (src tgt : E → V) (k : ℕ) : Prop :=
  ∀ S : Set V, S.Nonempty → Sᶜ.Nonempty → k ≤ (cut src tgt S).ncard

/-- A nowhere-zero `k`-flow: an integer on every edge, nonzero and of absolute value less than `k`, such that at every vertex the total on edges leaving equals the total on edges entering. -/
def HasNowhereZeroFlow [Fintype E] [DecidableEq V] (src tgt : E → V) (k : ℕ) : Prop :=
  ∃ f : E → ℤ, (∀ e, f e ≠ 0 ∧ |f e| < k) ∧
    ∀ v, ∑ e ∈ Finset.univ.filter (fun e => src e = v), f e =
      ∑ e ∈ Finset.univ.filter (fun e => tgt e = v), f e

/-- Every finite 4-edge-connected multigraph has a nowhere-zero 3-flow, that is, values in $\{\pm 1, \pm 2\}$. Tutte posed this in the early 1970s. Thomassen proved it for 8-edge-connected graphs (2012), and Lovász, Thomassen, Wu and Zhang for 6-edge-connected graphs (2013). The 4-edge-connected case is open. -/
theorem tutte_three_flow (V E : Type) [Fintype V] [Fintype E] [DecidableEq V] (src tgt : E → V)
    (h : EdgeConnected src tgt 4) : HasNowhereZeroFlow src tgt 3 := by
  sorry

end TutteThreeFlow

end Thesis.TutteThreeFlow
