import FormalConjectures.WrittenOnTheWallII.GraphConjecture389a

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture389a

namespace Thsis.Unit4072

/-!
A counterexample to the floor variant of Written on the Wall II, Conjecture 389a: a connected graph on 11 vertices with degree sequence 1, 1, 3, 3, 4, 4, 5, 5, 6, 7, 7. Its largest degree multiplicity is 2, its second smallest degree is 1, two vertices have degree at most two, and its 2-domination number is at least 6, while the conjectured bound is 2 * (1 + 2) - 1 = 5.
-/


namespace Refute389aFloorU

universe u

/-- Neighbourhoods as bitmasks: bit `b` of `nb a` says that `a` and `b` are adjacent. The edges are 0-1, 0-2, 0-3, 0-4, 0-5, 0-7, 0-8, 1-2, 1-3, 1-4, 1-6, 1-7, 1-10, 2-3, 2-6, 2-7, 3-5, 3-6, 3-9, 4-5, 5-7, 6-9, 7-9. -/
def nb : Fin 11 → ℕ := ![446, 1245, 203, 615, 35, 153, 526, 551, 1, 200, 2]

/-- The counterexample graph. -/
def G : SimpleGraph (ULift.{u} (Fin 11)) where
  Adj a b := (nb a.down).testBit b.down = true
  symm := ⟨by decide⟩
  loopless := ⟨by decide⟩

instance : DecidableRel G.{u}.Adj := fun a b =>
  inferInstanceAs (Decidable ((nb a.down).testBit b.down = true))

theorem connected : G.{u}.Connected := by
  have h : ∀ w : ULift.{u} (Fin 11), w = ⟨0⟩ ∨ G.{u}.Adj ⟨0⟩ w ∨ ∃ x, G.{u}.Adj ⟨0⟩ x ∧ G.{u}.Adj x w := by decide
  rw [connected_iff_exists_forall_reachable]
  refine ⟨⟨0⟩, fun w => ?_⟩
  rcases h w with rfl | h | ⟨u, h1, h2⟩
  · exact Reachable.refl _
  · exact h.reachable
  · exact h1.reachable.trans h2.reachable

theorem degSeq : degreeSequence G.{u} = [1, 1, 3, 3, 4, 4, 5, 5, 6, 7, 7] := by
  unfold degreeSequence
  have hm : (Finset.univ.val.map fun v : ULift.{u} (Fin 11) => G.{u}.degree v) =
      (([1, 1, 3, 3, 4, 4, 5, 5, 6, 7, 7] : List ℕ) : Multiset ℕ) := by decide
  rw [hm, Multiset.coe_sort]
  exact List.mergeSort_of_pairwise (by decide)

theorem mult : degreeSequenceMultiplicity G.{u} = 2 := by
  unfold degreeSequenceMultiplicity
  rw [degSeq]
  decide

theorem quartile : sortedDegree G.{u} (max 1 (Fintype.card (ULift.{u} (Fin 11)) / 4)) = 1 := by
  unfold sortedDegree
  rw [degSeq]
  decide

theorem lowDegree : (Finset.univ.filter fun v => G.{u}.degree v ≤ 2).card = 2 := by decide

theorem dominating : ∀ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D → 6 ≤ D.card := by decide +kernel

theorem six_le : 6 ≤ G.{u}.kDominationNumber 2 := by
  have hne : {n | ∃ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D ∧ D.card = n}.Nonempty :=
    ⟨_, Finset.univ, by simp [IsKDominating], rfl⟩
  obtain ⟨D, hD, hcard⟩ := Nat.sInf_mem hne
  have h := dominating D hD
  unfold kDominationNumber
  omega

/-- The floor variant of Conjecture 389a is false. -/
theorem refuted : ¬ (∀ (α : Type u) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
    G.Connected → 2 < Fintype.card α →
    let A2 := Finset.univ.filter fun v => G.degree v ≤ 2
    (G.kDominationNumber 2 : ℤ) ≤ degreeSequenceMultiplicity G *
      (sortedDegree G (max 1 (Fintype.card α / 4)) + A2.card) - 1) := by
  intro h
  have h1 := h (ULift.{u} (Fin 11)) G connected (by decide)
  simp only [mult, quartile, lowDegree] at h1
  have h2 := six_le
  omega

end Refute389aFloorU

/-- Unit 4072: WrittenOnTheWallII.GraphConjecture389a.conjecture389a.variants.floor (Written on the Wall II - Conjecture 389a). Prove that the statement is false: exactly this negation; do not change it. -/
theorem proof : ¬ (∀ {α : Type*} [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj]
    (h : G.Connected) (hn : 2 < Fintype.card α), let A2 := Finset.univ.filter fun v => G.degree v ≤ 2
    (G.kDominationNumber 2 : ℤ) ≤ degreeSequenceMultiplicity G *
      (sortedDegree G (max 1 (Fintype.card α / 4)) + A2.card) - 1) := by
  exact Refute389aFloorU.refuted

end Thsis.Unit4072

