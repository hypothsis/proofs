/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), RemovablePair.lean, under the MIT License. Vendored by Thesis as Thesis.RemovablePair. -/
import Mathlib

namespace Thesis.RemovablePair

/-!
# The removable pair conjecture for poset dimension

*References:*
- [Tr92] Trotter, W. T., *Combinatorics and Partially Ordered Sets: Dimension Theory*. Johns Hopkins University Press (1992).
- [Hi55] Hiraguchi, T., *On the dimension of orders*. Science Reports of the Kanazawa University 4 (1955).
- [BHP14] Biró, C., Hamburger, P. and Pór, A., *The proof of the removable pair conjecture for fractional dimension*. Electronic Journal of Combinatorics 21 (2014), P1.63.
- [DM41] Dushnik, B. and Miller, E. W., *Partially ordered sets*. American Journal of Mathematics 63 (1941), 600–610.
-/

namespace RemovablePair

/-- `L` is a linear order relation on `α`: reflexive, transitive, antisymmetric, and total. -/
def IsLinearOrderRel {α : Type*} (L : α → α → Prop) : Prop :=
  (∀ x, L x x) ∧ (∀ x y z, L x y → L y z → L x z) ∧ (∀ x y, L x y → L y x → x = y) ∧
    ∀ x y, L x y ∨ L y x

/-- The Dushnik–Miller dimension of a partial order: the least `k ≥ 1` such that the order is the intersection of `k` linear orders on the same set. Every finite partial order is such an intersection, so the infimum is attained for finite `α`. The condition `k ≥ 1` gives a one-element order dimension 1, as is standard. -/
noncomputable def orderDim (α : Type*) [PartialOrder α] : ℕ :=
  sInf {k | 1 ≤ k ∧ ∃ L : Fin k → α → α → Prop,
    (∀ i, IsLinearOrderRel (L i)) ∧ ∀ x y, x ≤ y ↔ ∀ i, L i x y}

/--
Every finite partially ordered set $P$ with at least three elements has two distinct elements $x$ and $y$ such that $\dim(P - \{x, y\}) \ge \dim P - 1$. This is the removable pair conjecture of Trotter, formulated around 1971 and recorded in his monograph on dimension theory.

Removing one element lowers the dimension by at most one (Hiraguchi), so some pairs lower it by at most two; the conjecture asks for a pair that lowers it by at most one. Trotter proved it for interval orders, and Biró, Hamburger and Pór proved the analogue for fractional dimension (2014); it is open in general. The subposet `P - {x, y}` is the subtype `{z // z ≠ x ∧ z ≠ y}` with the induced order.
-/
theorem removable_pair (α : Type) [PartialOrder α] [Fintype α] (h3 : 3 ≤ Fintype.card α) :
    ∃ x y : α, x ≠ y ∧ orderDim α ≤ orderDim {z : α // z ≠ x ∧ z ≠ y} + 1 := by
  sorry

end RemovablePair

end Thesis.RemovablePair
