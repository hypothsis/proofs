import FormalConjectures.WrittenOnTheWallII.GraphConjecture399c

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture399c

namespace Thsis.Unit4078

/-!
A counterexample to Written on the Wall II, Conjecture 399c, on 11 vertices, with edges 0-1, 0-9, 1-5, 2-3, 2-5, 2-7, 2-8, 2-9, 3-4, 4-6, 5-6, 5-10, 6-7, 6-9, 9-10. The graph is connected and triangle-free with degree sequence 1, 2, 2, 2, 2, 2, 2, 4, 4, 4, 5, so the largest `k` with `k + d_k ≤ 11` is 7. Vertex `8` is the only leaf and every other vertex has two non-adjacent neighbours, so `8` is the only vertex of minimum local independence. Every 2-dominating set has at least 7 vertices, while the conjectured bound is 2 / 3 * 7 + 2 * 1 = 20 / 3.
-/


namespace Refute399cU

universe u

/-- Neighbourhoods as bitmasks: bit `b` of `nb a` says that `a` and `b` are adjacent. -/
def nb : Fin 11 → ℕ := ![514, 33, 936, 20, 72, 1094, 688, 68, 4, 1093, 544]

/-- The counterexample graph. -/
def G : SimpleGraph (ULift.{u} (Fin 11)) where
  Adj a b := (nb a.down).testBit b.down = true
  symm := ⟨by decide⟩
  loopless := ⟨by decide⟩

instance : DecidableRel G.{u}.Adj := fun a b =>
  inferInstanceAs (Decidable ((nb a.down).testBit b.down = true))

theorem connected : G.{u}.Connected := by
  have h : ∀ w : ULift.{u} (Fin 11), w = ⟨2⟩ ∨ G.{u}.Adj ⟨2⟩ w ∨ ∃ x, G.{u}.Adj ⟨2⟩ x ∧ G.{u}.Adj x w := by decide
  rw [connected_iff_exists_forall_reachable]
  refine ⟨⟨2⟩, fun w => ?_⟩
  rcases h w with rfl | h | ⟨u, h1, h2⟩
  · exact Reachable.refl _
  · exact h.reachable
  · exact h1.reachable.trans h2.reachable

theorem degSeq : degreeSequence G.{u} = [1, 2, 2, 2, 2, 2, 2, 4, 4, 4, 5] := by
  unfold degreeSequence
  have hm : (Finset.univ.val.map fun v : ULift.{u} (Fin 11) => G.{u}.degree v) =
      (([1, 2, 2, 2, 2, 2, 2, 4, 4, 4, 5] : List ℕ) : Multiset ℕ) := by decide
  rw [hm, Multiset.coe_sort]
  exact List.mergeSort_of_pairwise (by decide)

theorem wp : ((Finset.range (Fintype.card (ULift.{u} (Fin 11)) + 1)).filter fun k =>
    0 < k ∧ k + (degreeSequence G.{u}).getD (k - 1) 0 ≤ Fintype.card (ULift.{u} (Fin 11))).sup id = 7 := by
  rw [degSeq]
  decide

/-- A vertex with two non-adjacent neighbours has local independence at least two. -/
theorem two_le (v a b : ULift.{u} (Fin 11)) (ha : G.{u}.Adj v a) (hb : G.{u}.Adj v b) (hab : a ≠ b)
    (hn : ¬ G.{u}.Adj a b) : 2 ≤ indepNeighborsCard G.{u} v := by
  classical
  let s : Finset ↥(G.{u}.neighborSet v) := {⟨a, ha⟩, ⟨b, hb⟩}
  have hs : (G.{u}.induce (G.{u}.neighborSet v)).IsIndepSet (s : Set ↥(G.{u}.neighborSet v)) := by
    intro x hx y hy hxy hadj
    have hx' : x = ⟨a, ha⟩ ∨ x = ⟨b, hb⟩ := by simpa [s] using hx
    have hy' : y = ⟨a, ha⟩ ∨ y = ⟨b, hb⟩ := by simpa [s] using hy
    rcases hx' with rfl | rfl <;> rcases hy' with rfl | rfl
    · exact hxy rfl
    · exact hn hadj
    · exact hn hadj.symm
    · exact hxy rfl
  have hcard : s.card = 2 := Finset.card_pair (fun h => hab (congrArg Subtype.val h))
  have h := hs.card_le_indepNum
  unfold indepNeighborsCard
  omega

/-- The leaf `8` has local independence at most one. -/
theorem leaf_le : indepNeighborsCard G.{u} ⟨8⟩ ≤ 1 := by
  classical
  unfold indepNeighborsCard
  obtain ⟨s, hs⟩ := (G.{u}.induce (G.{u}.neighborSet ⟨8⟩)).exists_isNIndepSet_indepNum
  have h1 : s.card ≤ Fintype.card ↥(G.{u}.neighborSet ⟨8⟩) := Finset.card_le_univ s
  have h2 : Fintype.card ↥(G.{u}.neighborSet ⟨8⟩) = 1 := by
    rw [G.{u}.card_neighborSet_eq_degree]
    decide
  have h3 := hs.card_eq
  omega

theorem witnesses : ∀ v : ULift.{u} (Fin 11), v ≠ ⟨8⟩ →
    ∃ a b, G.{u}.Adj v a ∧ G.{u}.Adj v b ∧ a ≠ b ∧ ¬ G.{u}.Adj a b := by decide

/-- At most one vertex has minimum local independence. The statement takes any decidability instance, so that it applies to the one the conjecture's statement elaborates. -/
theorem mcard (inst : DecidablePred fun v : ULift.{u} (Fin 11) =>
    ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w) :
    (@Finset.filter (ULift.{u} (Fin 11)) (fun v => ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w)
      inst Finset.univ).card ≤ 1 := by
  have hsub : (@Finset.filter (ULift.{u} (Fin 11))
      (fun v => ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w) inst Finset.univ) ⊆ {⟨8⟩} := by
    intro v hv
    rw [Finset.mem_filter] at hv
    rw [Finset.mem_singleton]
    by_contra hne
    obtain ⟨a, b, ha, hb, hab, hn⟩ := witnesses v hne
    have h1 := two_le v a b ha hb hab hn
    have h2 := hv.2 ⟨8⟩
    have h3 := leaf_le
    omega
  exact (Finset.card_le_card hsub).trans (by simp)

theorem dominating : ∀ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D → 7 ≤ D.card := by decide +kernel

theorem seven_le : 7 ≤ G.{u}.kDominationNumber 2 := by
  have hne : {n | ∃ D : Finset (ULift.{u} (Fin 11)), G.{u}.IsKDominating 2 D ∧ D.card = n}.Nonempty :=
    ⟨_, Finset.univ, by simp [IsKDominating], rfl⟩
  obtain ⟨D, hD, hcard⟩ := Nat.sInf_mem hne
  have h := dominating D hD
  unfold kDominationNumber
  omega

/-- Conjecture 399c is false. -/
theorem refuted : ¬ (∀ (α : Type u) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
    G.Connected → 2 < Fintype.card α →
    let WP := ((Finset.range (Fintype.card α + 1)).filter fun k =>
      0 < k ∧ k + (degreeSequence G).getD (k - 1) 0 ≤ Fintype.card α).sup id
    let M := Finset.univ.filter fun v => ∀ w, indepNeighborsCard G v ≤ indepNeighborsCard G w
    (G.kDominationNumber 2 : ℝ) ≤ 2 / 3 * WP + 2 * M.card) := by
  intro h
  have h1 := h (ULift.{u} (Fin 11)) G connected (by decide)
  simp only [wp] at h1
  have key : ∀ c : ℕ, c ≤ 1 →
      ¬ ((G.kDominationNumber 2 : ℝ) ≤ 2 / 3 * ((7 : ℕ) : ℝ) + 2 * (c : ℝ)) := by
    intro c hc hle
    have h2 : (7 : ℝ) ≤ (G.kDominationNumber 2 : ℝ) := by exact_mod_cast seven_le
    have h3 : (c : ℝ) ≤ 1 := by exact_mod_cast hc
    norm_num at hle
    linarith
  exact key _ (mcard _) h1

end Refute399cU

/-- Unit 4078: WrittenOnTheWallII.GraphConjecture399c.conjecture399c (Written on the Wall II - Conjecture 399c). Prove that the statement is false: exactly this negation; do not change it. -/
theorem proof : ¬ (∀ {α : Type*} [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected)
    (hn : 2 < Fintype.card α), let WP := ((Finset.range (Fintype.card α + 1)).filter fun k =>
      0 < k ∧ k + (degreeSequence G).getD (k - 1) 0 ≤ Fintype.card α).sup id
    let M := Finset.univ.filter fun v => ∀ w, indepNeighborsCard G v ≤ indepNeighborsCard G w
    (G.kDominationNumber 2 : ℝ) ≤ 2 / 3 * WP + 2 * M.card) := by
  exact Refute399cU.refuted

end Thsis.Unit4078

