import FormalConjectures.WrittenOnTheWallII.GraphConjecture401a

/-!
# Unit 3154: `WrittenOnTheWallII.GraphConjecture401a.conjecture401a`

Refutes Written on the Wall II Conjecture 401a using Zixuan He's 19-vertex counterexample:
a clique `0..5`, vertices `6..10` where `4 + j` (`2 ≤ j ≤ 6`) is adjacent to `0..j-1`,
and 8 leaves `11..18` attached to vertex `0`.
Here `Tmax = 35`, `∑ disp = 74`, `RHS = 1 + ⌊35 / (74 / 19)⌋ = 9`, while `γ₂(G) ≥ 10`.
-/

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture401a

namespace Thsis.Unit3154

private def adj19 (u v : Fin 19) : Bool :=
  (u.val < 6 && v.val < 6 && u != v) ||
  (u.val < 6 && 6 ≤ v.val && v.val < 11 && u.val ≤ v.val - 5) ||
  (v.val < 6 && 6 ≤ u.val && u.val < 11 && v.val ≤ u.val - 5) ||
  (u.val == 0 && 11 ≤ v.val) ||
  (v.val == 0 && 11 ≤ u.val)

private def G : SimpleGraph (Fin 19) where
  Adj u v := adj19 u v = true
  symm := ⟨by decide +kernel⟩
  loopless := ⟨by decide +kernel⟩

private instance : DecidableRel G.Adj := fun u v =>
  inferInstanceAs (Decidable (adj19 u v = true))

private lemma zero_adj_of_ne (v : Fin 19) (hv : v ≠ 0) : G.Adj 0 v := by
  revert v hv
  decide +kernel

private lemma G_connected : G.Connected := by
  refine ⟨fun u v => ?_⟩
  have reach0 : ∀ w : Fin 19, G.Reachable w 0 := by
    intro w
    by_cases hw : w = 0
    · subst hw; exact Reachable.refl _
    · exact (zero_adj_of_ne w hw).symm.reachable
  exact (reach0 u).trans (reach0 v).symm

private lemma dist_eq (u v : Fin 19) :
    G.dist u v = if u = v then 0 else if adj19 u v then 1 else 2 := by
  by_cases huv : u = v
  · subst huv; simp [SimpleGraph.dist_self]
  · simp only [huv, ↓reduceIte]
    by_cases hadj : adj19 u v = true
    · simp only [hadj, ↓reduceIte]
      exact (SimpleGraph.dist_eq_one_iff_adj (G := G)).mpr hadj
    · simp only [hadj, Bool.false_eq_true, ↓reduceIte]
      have hu0 : u ≠ 0 := by
        rintro rfl
        exact hadj (zero_adj_of_ne v (Ne.symm huv))
      have hv0 : v ≠ 0 := by
        rintro rfl
        exact hadj (zero_adj_of_ne u hu0).symm
      let hwalk : G.Walk u v :=
        SimpleGraph.Walk.cons (zero_adj_of_ne u hu0).symm
          (SimpleGraph.Walk.cons (zero_adj_of_ne v hv0) SimpleGraph.Walk.nil)
      have hle : G.dist u v ≤ 2 := SimpleGraph.dist_le hwalk
      have hne0 : G.dist u v ≠ 0 := by
        intro h0
        exact huv ((SimpleGraph.Reachable.dist_eq_zero_iff (G_connected u v)).mp h0)
      have hne1 : G.dist u v ≠ 1 := by
        intro h1
        exact hadj ((SimpleGraph.dist_eq_one_iff_adj (G := G)).mp h1)
      omega

private lemma Tmax_eq :
    (Finset.univ.sup fun v : Fin 19 => ∑ w : Fin 19, G.dist v w) = 35 := by
  have h : (fun v : Fin 19 => ∑ w : Fin 19, G.dist v w) =
      (fun v : Fin 19 => ∑ w : Fin 19, if v = w then 0 else if adj19 v w then 1 else 2) := by
    funext v
    refine Finset.sum_congr rfl fun w _ => dist_eq v w
  rw [h]
  decide +kernel

private lemma sum_disp_eq :
    (∑ v : Fin 19, ((G.neighborFinset v).image fun w => G.degree w).card) = 74 := by
  decide +kernel

private lemma leaf_degree_one : ∀ v : Fin 19, 11 ≤ v.val → G.degree v = 1 := by
  decide +kernel

private lemma adj_67_lt_11 :
    ∀ w ∈ ({6, 7} : Finset (Fin 19)), ∀ u : Fin 19, G.Adj w u → u.val < 11 := by
  decide +kernel

private lemma kDom2_ge_10 : 10 ≤ G.kDominationNumber 2 := by
  unfold SimpleGraph.kDominationNumber
  have hne : {n : ℕ | ∃ D : Finset (Fin 19), G.IsKDominating 2 D ∧ D.card = n}.Nonempty :=
    ⟨(Finset.univ : Finset (Fin 19)).card, Finset.univ, by simp [SimpleGraph.IsKDominating], rfl⟩
  refine le_csInf hne ?_
  rintro n ⟨D, hD, rfl⟩
  have hleaf_mem : ∀ v : Fin 19, 11 ≤ v.val → v ∈ D := by
    intro v hv
    by_contra hnot
    have h2 : 2 ≤ (D.filter (G.Adj v)).card := hD v hnot
    have hsub : D.filter (G.Adj v) ⊆ G.neighborFinset v := by
      intro u hu
      exact (SimpleGraph.mem_neighborFinset G v u).mpr (Finset.mem_filter.mp hu).2
    have hle : (D.filter (G.Adj v)).card ≤ G.degree v := Finset.card_le_card hsub
    have h1 := leaf_degree_one v hv
    omega
  let L : Finset (Fin 19) := Finset.univ.filter fun v => 11 ≤ v.val
  let R : Finset (Fin 19) := D.filter fun v => v.val < 11
  have hL_card : L.card = 8 := by decide
  have hL_sub : L ⊆ D := fun v hv => hleaf_mem v (Finset.mem_filter.mp hv).2
  have hR_sub : R ⊆ D := Finset.filter_subset _ _
  have hdisj : Disjoint L R := by
    refine Finset.disjoint_left.mpr fun v hvL hvR => ?_
    have h1 := (Finset.mem_filter.mp hvL).2
    have h2 := (Finset.mem_filter.mp hvR).2
    omega
  have hR_ge2 : 2 ≤ R.card := by
    by_contra hlt
    have hsub_ne : ¬ ({6, 7} : Finset (Fin 19)) ⊆ R := by
      intro hsub
      have := Finset.card_le_card hsub
      have hc : ({6, 7} : Finset (Fin 19)).card = 2 := by decide
      omega
    obtain ⟨w, hw67, hwR⟩ := Finset.not_subset.mp hsub_ne
    have hw_lt : w.val < 11 := by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw67
      rcases hw67 with rfl | rfl <;> decide
    have hwD : w ∉ D := fun hmem => hwR (Finset.mem_filter.mpr ⟨hmem, hw_lt⟩)
    have h2 : 2 ≤ (D.filter (G.Adj w)).card := hD w hwD
    have hsub : D.filter (G.Adj w) ⊆ R := by
      intro u hu
      obtain ⟨huD, hwu⟩ := Finset.mem_filter.mp hu
      exact Finset.mem_filter.mpr ⟨huD, adj_67_lt_11 w hw67 u hwu⟩
    have hle := Finset.card_le_card hsub
    omega
  have hunion : L.card + R.card ≤ D.card := by
    rw [← Finset.card_union_of_disjoint hdisj]
    exact Finset.card_le_card (Finset.union_subset hL_sub hR_sub)
  omega

/-- Unit 3154: WrittenOnTheWallII.GraphConjecture401a.conjecture401a (Written on the Wall II - Conjecture 401a). Prove exactly this statement; do not change it. -/
theorem proof :
    ¬ ∀ (α : Type) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
      G.Connected → 2 < Fintype.card α →
      let Tmax := Finset.univ.sup fun v => ∑ w, G.dist v w
      let disp : α → ℕ := fun v => ((G.neighborFinset v).image fun w => G.degree w).card
      (G.kDominationNumber 2 : ℤ) ≤
        1 + ⌊(Tmax : ℝ) / ((∑ v, disp v : ℕ) / (Fintype.card α : ℝ))⌋ := by
  intro hall
  have h := hall (Fin 19) G G_connected (by decide)
  dsimp only at h
  rw [Tmax_eq, sum_disp_eq, Fintype.card_fin] at h
  have hfloor : ⌊((35 : ℕ) : ℝ) / (((74 : ℕ) : ℝ) / ((19 : ℕ) : ℝ))⌋ = 8 := by
    rw [Int.floor_eq_iff]
    constructor <;> norm_num
  rw [hfloor] at h
  have h10 : 10 ≤ G.kDominationNumber 2 := kDom2_ge_10
  omega

end Thsis.Unit3154
