/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos993.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos993. -/
import Mathlib

namespace Thesis.Erdos993

/-!
# Erdős problem 993

*Source:* https://www.erdosproblems.com/993

Stated on the Thesis board for state unit 2540 and accepted after review.
-/

namespace Erdos993

/-- `indepCount G k` is the number `i_k(G)` of independent sets of `k` vertices of the finite graph `G`. -/
noncomputable def indepCount {V : Type} (G : SimpleGraph V) (k : ℕ) : ℕ :=
  {S : Finset V | S.card = k ∧ G.IsIndepSet (S : Set V)}.ncard

/-- A sequence of natural numbers is unimodal: it is nondecreasing up to some index `m` and nonincreasing from `m` on. -/
def Unimodal (a : ℕ → ℕ) : Prop :=
  ∃ m : ℕ, (∀ i j, i ≤ j → j ≤ m → a i ≤ a j) ∧ (∀ i j, m ≤ i → i ≤ j → a j ≤ a i)

/-- Erdős problem 993: the independent-set sequence `i_0, i_1, …` of every finite forest (in particular of every tree) is unimodal. -/
theorem erdos_993 : ∀ (V : Type) [Fintype V] (T : SimpleGraph V), T.IsAcyclic →
    Unimodal (indepCount T) := by
  sorry

end Erdos993

end Thesis.Erdos993
