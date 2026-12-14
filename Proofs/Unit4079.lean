import FormalConjectures.WrittenOnTheWallII.GraphConjecture402

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture402

namespace Thsis.Unit4079

/-!
A counterexample to Written on the Wall II, Conjecture 402, on 11 vertices, with edges 0-3, 0-6, 0-10, 1-3, 1-6, 1-9, 2-3, 2-9, 2-10, 3-8, 3-9, 3-10, 4-6, 4-8, 4-9, 4-10, 5-7, 5-8, 6-8, 6-9, 6-10, 7-8, 9-10. The minimum degree is 2, attained on the adjacent vertices `5` and `7`; the maximum degree is 6, attained on `3, 6, 9, 10`, and no vertex has exactly one neighbour among them; `{3, 8}` is a total dominating set; every 2-dominating set has at least 5 vertices. The conjectured bound is 2 * (0 + 0 + 2) = 4.
-/


namespace Refute402U

universe u

/-- Neighbourhoods as bitmasks: bit `b` of `nb a` says that `a` and `b` are adjacent. -/
def nb : Fin 11 → ℕ := ![1096, 584, 1544, 1799, 1856, 384, 1811, 288, 248, 1118, 605]

/-- The counterexample graph. -/
def G : SimpleGraph (ULift.{u} (Fin 11)) where
  Adj a b := (nb a.down).testBit b.down = true
  symm := ⟨by decide⟩
  loopless := ⟨by decide⟩

instance : DecidableRel G.{u}.Adj := fun a b =>
  inferInstanceAs (Decidable ((nb a.down).testBit b.down = true))

theorem connected : G.{u}.Connected := by
  have h : ∀ w : ULift.{u} (Fin 11), w = ⟨3⟩ ∨ G.{u}.Adj ⟨3⟩ w ∨ ∃ x, G.{u}.Adj ⟨3⟩ x ∧ G.{u}.Adj x w := by decide
  rw [connected_iff_exists_forall_reachable]
  refine ⟨⟨3⟩, fun w => ?_⟩
  rcases h w with rfl | h | ⟨u, h1, h2⟩
  · exact Reachable.refl _
  · exact h.reachable
  · exact h1.reachable.trans h2.reachable

theorem minDeg : G.{u}.minDegree = 2 := by decide +kernel

theorem maxDeg : G.{u}.maxDegree = 6 := by decide +kernel

theorem isolates : ((Finset.univ.filter fun v => G.{u}.degree v = 2).filter fun v =>
    ∀ u ∈ Finset.univ.filter fun v => G.{u}.degree v = 2, ¬ G.{u}.Adj v u).card = 0 := by decide +kernel

theorem oneHub : (Finset.univ.filter fun v =>
    ((Finset.univ.filter fun v => G.{u}.degree v = 6).filter (G.{u}.Adj v)).card = 1).card = 0 := by
  decide +kernel

theorem total_le : G.{u}.totalDominationNumber ≤ 2 := by
  have h : ∀ v : ULift.{u} (Fin 11), ∃ w ∈ ({⟨3⟩, ⟨8⟩} : Finset (ULift.{u} (Fin 11))), G.{u}.Adj v w := by decide
  refine Nat.sInf_le ⟨{⟨3⟩, ⟨8⟩}, ⟨fun v => ?_, by decide⟩⟩
  obtain ⟨w, hw, hadj⟩ := h v
  exact ⟨w, Finset.mem_coe.mpr hw, hadj⟩

theorem dominating : ∀ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D → 5 ≤ D.card := by decide +kernel

theorem five_le : 5 ≤ G.{u}.kDominationNumber 2 := by
  have hne : {n | ∃ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D ∧ D.card = n}.Nonempty :=
    ⟨_, Finset.univ, by simp [IsKDominating], rfl⟩
  obtain ⟨D, hD, hcard⟩ := Nat.sInf_mem hne
  have h := dominating D hD
  unfold kDominationNumber
  omega

/-- Conjecture 402 is false. -/
theorem refuted : ¬ (∀ (α : Type u) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
    G.Connected → 2 < Fintype.card α →
    let Ad := Finset.univ.filter fun v => G.degree v = G.minDegree
    let AD := Finset.univ.filter fun v => G.degree v = G.maxDegree
    G.kDominationNumber 2 ≤ 2 * ((Ad.filter fun v => ∀ u ∈ Ad, ¬ G.Adj v u).card +
      (Finset.univ.filter fun v => (AD.filter (G.Adj v)).card = 1).card +
      G.totalDominationNumber)) := by
  intro h
  have h1 := h (ULift.{u} (Fin 11)) G connected (by decide)
  simp only [minDeg, maxDeg, isolates, oneHub] at h1
  have h2 := five_le
  have h3 := total_le
  omega

end Refute402U

/-- Unit 4079: WrittenOnTheWallII.GraphConjecture402.conjecture402 (Written on the Wall II - Conjecture 402). Prove that the statement is false: exactly this negation; do not change it. -/
theorem proof : ¬ (∀ {α : Type*} [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected)
    (hn : 2 < Fintype.card α), let Ad := Finset.univ.filter fun v => G.degree v = G.minDegree
    let AD := Finset.univ.filter fun v => G.degree v = G.maxDegree
    G.kDominationNumber 2 ≤ 2 * ((Ad.filter fun v => ∀ u ∈ Ad, ¬ G.Adj v u).card +
      (Finset.univ.filter fun v => (AD.filter (G.Adj v)).card = 1).card +
      G.totalDominationNumber)) := by
  exact Refute402U.refuted

end Thsis.Unit4079

