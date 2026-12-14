import FormalConjectures.WrittenOnTheWallII.GraphConjecture394

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture394

namespace Thsis.Unit4076

/-!
A counterexample to Written on the Wall II, Conjecture 394, on 12 vertices, with edges 0-1, 0-2, 0-4, 0-7, 1-5, 2-3, 2-10, 2-11, 3-4, 4-5, 4-8, 4-11, 5-6, 5-7, 8-9, 8-10, 9-11. The graph is connected and triangle-free with degrees 4, 2, 4, 2, 5, 4, 1, 2, 3, 2, 2, 3. The vertices `1`, `6`, `7` have all their neighbours in `{0, 5}`, so no matching covers all three and the matching number is at most 5. No two vertices of degree two are adjacent. Vertex `6` is the only leaf and every other vertex has two non-adjacent neighbours, so `6` is the only vertex of minimum local independence. Every 2-dominating set has at least 7 vertices, while the conjectured bound is 5 + 0 + 1 = 6.
-/


namespace Refute394U

universe u

/-- Neighbourhoods as bitmasks: bit `b` of `nb a` says that `a` and `b` are adjacent. -/
def nb : Fin 12 → ℕ := ![150, 33, 3081, 20, 2345, 210, 32, 33, 1552, 2304, 260, 532]

/-- The counterexample graph. -/
def G : SimpleGraph (ULift.{u} (Fin 12)) where
  Adj a b := (nb a.down).testBit b.down = true
  symm := ⟨by decide⟩
  loopless := ⟨by decide⟩

instance : DecidableRel G.{u}.Adj := fun a b =>
  inferInstanceAs (Decidable ((nb a.down).testBit b.down = true))

theorem connected : G.{u}.Connected := by
  have h : ∀ w : ULift.{u} (Fin 12), w = ⟨4⟩ ∨ G.{u}.Adj ⟨4⟩ w ∨ ∃ x, G.{u}.Adj ⟨4⟩ x ∧ G.{u}.Adj x w := by decide
  rw [connected_iff_exists_forall_reachable]
  refine ⟨⟨4⟩, fun w => ?_⟩
  rcases h w with rfl | h | ⟨u, h1, h2⟩
  · exact Reachable.refl _
  · exact h.reachable
  · exact h1.reachable.trans h2.reachable

/-! ### The 2-domination number -/

/-- The vertex set whose members are the set bits of `m`. -/
def S (m : ℕ) : Finset (ULift.{u} (Fin 12)) := Finset.univ.filter fun i => m.testBit i.down.val = true

theorem S_surj (D : Finset (ULift.{u} (Fin 12))) : ∃ m, m < 4096 ∧ S m = D := by
  have hinj : Function.Injective (fun m : Fin 4096 => S m.val) := by
    intro a b hab
    apply Fin.ext
    apply Nat.eq_of_testBit_eq
    intro i
    by_cases hi : i < 12
    · have h1 : (⟨⟨i, hi⟩⟩ : ULift.{u} (Fin 12)) ∈ S a.val ↔ (⟨⟨i, hi⟩⟩ : ULift.{u} (Fin 12)) ∈ S b.val := by
        simp only at hab
        rw [hab]
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at h1
      exact Bool.eq_iff_iff.mpr h1
    · have hpow : 4096 ≤ 2 ^ i := by
        calc 4096 = 2 ^ 12 := by norm_num
          _ ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) (by omega)
      rw [Nat.testBit_lt_two_pow (lt_of_lt_of_le a.isLt hpow),
        Nat.testBit_lt_two_pow (lt_of_lt_of_le b.isLt hpow)]
  have hcard : Fintype.card (Fin 4096) = Fintype.card (Finset (ULift.{u} (Fin 12))) := by
    simp
  obtain ⟨m, hm⟩ := ((Fintype.bijective_iff_injective_and_card _).mpr ⟨hinj, hcard⟩).surjective D
  exact ⟨m.val, m.isLt, hm⟩

/-- The check that `S m` is not a 2-dominating set with fewer than 7 vertices. -/
def good (m : ℕ) : Bool := decide (G.{u}.IsKDominating 2 (S.{u} m) → 7 ≤ (S.{u} m).card)

theorem blocks : ∀ i < 4, (List.range' (i * 1024) 1024).all good.{u} = true := by decide +kernel

theorem dominating (D : Finset (ULift.{u} (Fin 12))) (hD : G.{u}.IsKDominating 2 D) : 7 ≤ D.card := by
  obtain ⟨m, hm, rfl⟩ := S_surj D
  have hb := blocks (m / 1024) (by omega)
  rw [List.all_eq_true] at hb
  have hg := hb m (by rw [List.mem_range'_1]; omega)
  exact of_decide_eq_true hg hD

theorem seven_le : 7 ≤ G.{u}.kDominationNumber 2 := by
  have hne : {n | ∃ D : Finset (ULift.{u} (Fin 12)), G.{u}.IsKDominating 2 D ∧ D.card = n}.Nonempty :=
    ⟨_, Finset.univ, by simp [IsKDominating], rfl⟩
  obtain ⟨D, hD, hcard⟩ := Nat.sInf_mem hne
  have h := dominating D hD
  unfold kDominationNumber
  omega

/-! ### The matching number -/

theorem nbrs1 : ∀ a : ULift.{u} (Fin 12), G.{u}.Adj ⟨1⟩ a → a = ⟨0⟩ ∨ a = ⟨5⟩ := by decide
theorem nbrs6 : ∀ a : ULift.{u} (Fin 12), G.{u}.Adj ⟨6⟩ a → a = ⟨5⟩ := by decide
theorem nbrs7 : ∀ a : ULift.{u} (Fin 12), G.{u}.Adj ⟨7⟩ a → a = ⟨0⟩ ∨ a = ⟨5⟩ := by decide

/-- A matching misses one of the vertices `1`, `6`, `7`, so it has at most 5 edges. -/
theorem matching_small (M : Subgraph G.{u}) [Fintype ↥M.edgeSet] (h : M.IsMatching) :
    2 * M.edgeSet.toFinset.card ≤ 11 := by
  have hdisj : ∀ e ∈ M.edgeSet.toFinset, ∀ f ∈ M.edgeSet.toFinset, e ≠ f →
      Disjoint e.toFinset f.toFinset := by
    intro e he f hf hef
    rw [Set.mem_toFinset] at he hf
    rw [Finset.disjoint_left]; intro x hxe hxf
    rw [Sym2.mem_toFinset] at hxe hxf
    obtain ⟨y, rfl⟩ := Sym2.mem_iff_exists.mp hxe
    obtain ⟨z, rfl⟩ := Sym2.mem_iff_exists.mp hxf
    rw [Subgraph.mem_edgeSet] at he hf
    apply hef; rw [h.eq_of_adj_left he hf]
  have hcard2 : ∀ e ∈ M.edgeSet.toFinset, e.toFinset.card = 2 := by
    intro e he; rw [Set.mem_toFinset] at he
    exact Sym2.card_toFinset_of_not_isDiag e (G.{u}.not_isDiag_of_mem_edgeSet (M.edgeSet_subset he))
  have hcov : ∀ v : ULift.{u} (Fin 12), v ∈ M.edgeSet.toFinset.biUnion Sym2.toFinset → ∃ w, M.Adj v w := by
    intro v hv
    obtain ⟨e, he, hve⟩ := Finset.mem_biUnion.mp hv
    rw [Set.mem_toFinset] at he
    rw [Sym2.mem_toFinset] at hve
    obtain ⟨w, rfl⟩ := Sym2.mem_iff_exists.mp hve
    exact ⟨w, Subgraph.mem_edgeSet.mp he⟩
  have hmiss : ∃ x : ULift.{u} (Fin 12), x ∉ M.edgeSet.toFinset.biUnion Sym2.toFinset := by
    by_contra hnone
    have hall : ∀ x : ULift.{u} (Fin 12), x ∈ M.edgeSet.toFinset.biUnion Sym2.toFinset :=
      fun x => by_contra fun hx => hnone ⟨x, hx⟩
    obtain ⟨a, ha⟩ := hcov ⟨1⟩ (hall ⟨1⟩)
    obtain ⟨b, hb⟩ := hcov ⟨6⟩ (hall ⟨6⟩)
    obtain ⟨c, hc⟩ := hcov ⟨7⟩ (hall ⟨7⟩)
    obtain rfl := nbrs6 b (M.adj_sub hb)
    rcases nbrs1 a (M.adj_sub ha) with rfl | rfl
    · rcases nbrs7 c (M.adj_sub hc) with rfl | rfl
      · exact absurd (h.eq_of_adj_right ha hc) (by decide)
      · exact absurd (h.eq_of_adj_right hb hc) (by decide)
    · exact absurd (h.eq_of_adj_right ha hb) (by decide)
  obtain ⟨x, hx⟩ := hmiss
  calc 2 * M.edgeSet.toFinset.card
      = ∑ e ∈ M.edgeSet.toFinset, e.toFinset.card := by
        rw [Finset.sum_congr rfl hcard2, Finset.sum_const, smul_eq_mul]; omega
    _ = (M.edgeSet.toFinset.biUnion Sym2.toFinset).card := (Finset.card_biUnion hdisj).symm
    _ ≤ (Finset.univ.erase x).card :=
        Finset.card_le_card fun v hv => Finset.mem_erase.mpr ⟨fun hvx => hx (hvx ▸ hv), Finset.mem_univ v⟩
    _ = 11 := by simp

theorem matching_le : G.{u}.matchingNumber ≤ 5 := by
  classical
  unfold matchingNumber
  apply Real.sSup_le _ (by norm_num)
  rintro x ⟨M, hM, rfl⟩
  have h5 : ∀ inst : Fintype ↥M.edgeSet, ((@Set.toFinset _ M.edgeSet inst).card : ℝ) ≤ 5 := by
    intro inst
    have h := @matching_small M inst hM
    have h' : (@Set.toFinset _ M.edgeSet inst).card ≤ 5 := by omega
    exact_mod_cast h'
  exact h5 _

/-! ### Edges inside the vertices of degree two, and local independence -/

theorem noEdges : (internalEdges G.{u} (Finset.univ.filter fun v => G.{u}.degree v = 2)).card = 0 := by
  decide +kernel

/-- A vertex with two non-adjacent neighbours has local independence at least two. -/
theorem two_le (v a b : ULift.{u} (Fin 12)) (ha : G.{u}.Adj v a) (hb : G.{u}.Adj v b) (hab : a ≠ b)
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

/-- The leaf `6` has local independence at most one. -/
theorem leaf_le : indepNeighborsCard G.{u} ⟨6⟩ ≤ 1 := by
  classical
  unfold indepNeighborsCard
  obtain ⟨s, hs⟩ := (G.{u}.induce (G.{u}.neighborSet ⟨6⟩)).exists_isNIndepSet_indepNum
  have h1 : s.card ≤ Fintype.card ↥(G.{u}.neighborSet ⟨6⟩) := Finset.card_le_univ s
  have h2 : Fintype.card ↥(G.{u}.neighborSet ⟨6⟩) = 1 := by
    rw [G.{u}.card_neighborSet_eq_degree]
    decide
  have h3 := hs.card_eq
  omega

theorem witnesses : ∀ v : ULift.{u} (Fin 12), v ≠ ⟨6⟩ →
    ∃ a b, G.{u}.Adj v a ∧ G.{u}.Adj v b ∧ a ≠ b ∧ ¬ G.{u}.Adj a b := by decide

/-- At most one vertex has minimum local independence. The statement takes any decidability instance, so that it applies to the one the conjecture's statement elaborates. -/
theorem mcard (inst : DecidablePred fun v : ULift.{u} (Fin 12) =>
    ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w) :
    (@Finset.filter (ULift.{u} (Fin 12)) (fun v => ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w)
      inst Finset.univ).card ≤ 1 := by
  have hsub : (@Finset.filter (ULift.{u} (Fin 12))
      (fun v => ∀ w, indepNeighborsCard G.{u} v ≤ indepNeighborsCard G.{u} w) inst Finset.univ) ⊆ {⟨6⟩} := by
    intro v hv
    rw [Finset.mem_filter] at hv
    rw [Finset.mem_singleton]
    by_contra hne
    obtain ⟨a, b, ha, hb, hab, hn⟩ := witnesses v hne
    have h1 := two_le v a b ha hb hab hn
    have h2 := hv.2 ⟨6⟩
    have h3 := leaf_le
    omega
  exact (Finset.card_le_card hsub).trans (by simp)

/-- Conjecture 394 is false. -/
theorem refuted : ¬ (∀ (α : Type u) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
    G.Connected → 2 < Fintype.card α →
    let A2 := Finset.univ.filter fun v => G.degree v = 2
    let M := Finset.univ.filter fun v => ∀ w, indepNeighborsCard G v ≤ indepNeighborsCard G w
    (G.kDominationNumber 2 : ℝ) ≤ G.matchingNumber + (internalEdges G A2).card + M.card) := by
  intro h
  have h1 := h (ULift.{u} (Fin 12)) G connected (by decide)
  simp only [noEdges] at h1
  have key : ∀ c : ℕ, c ≤ 1 →
      ¬ ((G.kDominationNumber 2 : ℝ) ≤ G.matchingNumber + ((0 : ℕ) : ℝ) + (c : ℝ)) := by
    intro c hc hle
    have h2 : (7 : ℝ) ≤ (G.kDominationNumber 2 : ℝ) := by exact_mod_cast seven_le
    have h3 : (c : ℝ) ≤ 1 := by exact_mod_cast hc
    have h4 := matching_le
    norm_num at hle
    linarith
  exact key _ (mcard _) h1

end Refute394U

/-- Unit 4076: WrittenOnTheWallII.GraphConjecture394.conjecture394 (Written on the Wall II - Conjecture 394). Prove that the statement is false: exactly this negation; do not change it. -/
theorem proof : ¬ (∀ {α : Type*} [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected)
    (hn : 2 < Fintype.card α), let A2 := Finset.univ.filter fun v => G.degree v = 2
    let M := Finset.univ.filter fun v => ∀ w, indepNeighborsCard G v ≤ indepNeighborsCard G w
    (G.kDominationNumber 2 : ℝ) ≤ G.matchingNumber + (internalEdges G A2).card + M.card) := by
  exact Refute394U.refuted

end Thsis.Unit4076

