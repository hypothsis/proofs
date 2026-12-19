import FormalConjectures.WrittenOnTheWallII.GraphConjecture255

/-!
# Unit 3144: `WrittenOnTheWallII.GraphConjecture255.conjecture255.variants.fixed_total_domination`

Proves `|C| ≤ (γ_t(G) - 1) * max_e |N(e)|` for every connected graph `G` on at least two vertices.
A minimum total dominating set `D` has no isolated vertices, so it can be covered by at most
`|D| - 1` edges with both endpoints in `D`, and the closed neighborhoods of those edges cover `V`.
-/

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture255

namespace Thsis.Unit3144

variable {V : Type*} [Fintype V] [DecidableEq V]

private lemma exists_edge_cover_of_no_isolated (G : SimpleGraph V) [DecidableRel G.Adj] :
    ∀ (k : ℕ) (D : Finset V), D.card = k →
      (∀ u ∈ D, ∃ w ∈ D, G.Adj u w) →
      ∃ E : Finset (V × V),
        (∀ e ∈ E, e.1 ∈ D ∧ e.2 ∈ D ∧ G.Adj e.1 e.2) ∧
        (∀ u ∈ D, ∃ e ∈ E, u = e.1 ∨ u = e.2) ∧
        (D.Nonempty → E.card + 1 ≤ D.card) := by
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro D hD hnoiso
    by_cases hne : D.Nonempty
    · obtain ⟨u₀, hu₀⟩ := hne
      let S : Finset V := (D.erase u₀).filter fun v => ∀ w ∈ D, G.Adj v w → w = u₀
      let D' : Finset V := (D.erase u₀) \ S
      have hS_sub : S ⊆ D.erase u₀ := Finset.filter_subset _ _
      have hS_adj : ∀ v ∈ S, G.Adj u₀ v := by
        intro v hv
        have hve : v ∈ D.erase u₀ := hS_sub hv
        have hvD : v ∈ D := Finset.mem_of_mem_erase hve
        obtain ⟨w, hwD, hvw⟩ := hnoiso v hvD
        have hw : w = u₀ := (Finset.mem_filter.mp hv).2 w hwD hvw
        subst hw
        exact hvw.symm
      have hD'_noiso : ∀ x ∈ D', ∃ w ∈ D', G.Adj x w := by
        intro x hx
        have hxe : x ∈ D.erase u₀ := (Finset.mem_sdiff.mp hx).1
        have hxS : x ∉ S := (Finset.mem_sdiff.mp hx).2
        have hne_u₀ : x ≠ u₀ := Finset.ne_of_mem_erase hxe
        have hex : ∃ w ∈ D, G.Adj x w ∧ w ≠ u₀ := by
          by_contra hall
          push Not at hall
          exact hxS (Finset.mem_filter.mpr ⟨hxe, hall⟩)
        obtain ⟨w, hwD, hxw, hwu₀⟩ := hex
        have hwS : w ∉ S := by
          intro hws
          have hx_eq : x = u₀ := (Finset.mem_filter.mp hws).2 x (Finset.mem_of_mem_erase hxe) hxw.symm
          exact hne_u₀ hx_eq
        exact ⟨w, Finset.mem_sdiff.mpr ⟨Finset.mem_erase.mpr ⟨hwu₀, hwD⟩, hwS⟩, hxw⟩
      have hcard_lt : D'.card < k := by
        rw [← hD]
        have h1 : D'.card ≤ (D.erase u₀).card := Finset.card_le_card Finset.sdiff_subset
        have h2 : (D.erase u₀).card < D.card := Finset.card_erase_lt_of_mem hu₀
        omega
      have hcard_eq : D'.card + S.card + 1 = D.card := by
        have h1 : D'.card + S.card = (D.erase u₀).card := by
          rw [Finset.card_sdiff_add_card_eq_card hS_sub]
        have h2 : (D.erase u₀).card + 1 = D.card := Finset.card_erase_add_one hu₀
        omega
      obtain ⟨E', hE'_valid, hE'_cov, hE'_card⟩ := ih D'.card hcard_lt D' rfl hD'_noiso
      by_cases hSne : S.Nonempty
      · let E : Finset (V × V) := E' ∪ S.image (fun v => (u₀, v))
        refine ⟨E, ?_, ?_, fun _ => ?_⟩
        · intro e he
          rcases Finset.mem_union.mp he with he' | hsim
          · obtain ⟨h1, h2, h3⟩ := hE'_valid e he'
            exact ⟨Finset.mem_of_mem_erase (Finset.mem_sdiff.mp h1).1,
                   Finset.mem_of_mem_erase (Finset.mem_sdiff.mp h2).1, h3⟩
          · obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hsim
            exact ⟨hu₀, Finset.mem_of_mem_erase (hS_sub hv), hS_adj v hv⟩
        · intro u hu
          by_cases hu_eq : u = u₀
          · obtain ⟨v, hv⟩ := hSne
            exact ⟨(u₀, v), Finset.mem_union_right _ (Finset.mem_image_of_mem _ hv), Or.inl hu_eq⟩
          · by_cases huS : u ∈ S
            · exact ⟨(u₀, u), Finset.mem_union_right _ (Finset.mem_image_of_mem _ huS), Or.inr rfl⟩
            · have huD' : u ∈ D' := Finset.mem_sdiff.mpr ⟨Finset.mem_erase.mpr ⟨hu_eq, hu⟩, huS⟩
              obtain ⟨e, he, hcov⟩ := hE'_cov u huD'
              exact ⟨e, Finset.mem_union_left _ he, hcov⟩
        · have himg_le : (S.image (fun v => (u₀, v))).card ≤ S.card := Finset.card_image_le
          have hE_le : E.card ≤ E'.card + S.card :=
            (Finset.card_union_le _ _).trans (Nat.add_le_add_left himg_le _)
          by_cases hD'ne : D'.Nonempty
          · have := hE'_card hD'ne
            omega
          · have hD'_empty : D' = ∅ := Finset.not_nonempty_iff_eq_empty.mp hD'ne
            have hE'_empty : E' = ∅ := Finset.eq_empty_of_forall_notMem fun e he => by
              have h1 := (hE'_valid e he).1
              rw [hD'_empty] at h1
              exact Finset.notMem_empty _ h1
            simp only [hE'_empty, Finset.card_empty, zero_add] at hE_le
            have hD'c : D'.card = 0 := by simp [hD'_empty]
            omega
      · have hS_empty : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hSne
        have hD'_eq : D' = D.erase u₀ := by simp [D', hS_empty]
        obtain ⟨w₀, hw₀D, hu₀w₀⟩ := hnoiso u₀ hu₀
        have hw₀_ne : w₀ ≠ u₀ := fun h => G.loopless.irrefl u₀ (h ▸ hu₀w₀)
        have hw₀D' : w₀ ∈ D' := by
          rw [hD'_eq]; exact Finset.mem_erase.mpr ⟨hw₀_ne, hw₀D⟩
        have hD'ne : D'.Nonempty := ⟨w₀, hw₀D'⟩
        let E : Finset (V × V) := insert (u₀, w₀) E'
        refine ⟨E, ?_, ?_, fun _ => ?_⟩
        · intro e he
          rcases Finset.mem_insert.mp he with rfl | he'
          · exact ⟨hu₀, hw₀D, hu₀w₀⟩
          · obtain ⟨h1, h2, h3⟩ := hE'_valid e he'
            exact ⟨Finset.mem_of_mem_erase (Finset.mem_sdiff.mp h1).1,
                   Finset.mem_of_mem_erase (Finset.mem_sdiff.mp h2).1, h3⟩
        · intro u hu
          by_cases hu_eq : u = u₀
          · exact ⟨(u₀, w₀), Finset.mem_insert_self _ _, Or.inl hu_eq⟩
          · have huD' : u ∈ D' := by rw [hD'_eq]; exact Finset.mem_erase.mpr ⟨hu_eq, hu⟩
            obtain ⟨e, he, hcov⟩ := hE'_cov u huD'
            exact ⟨e, Finset.mem_insert_of_mem he, hcov⟩
        · have h1 : E.card ≤ E'.card + 1 := Finset.card_insert_le _ _
          have h2 : E'.card + 1 ≤ D'.card := hE'_card hD'ne
          have h3 : S.card = 0 := by simp [hS_empty]
          omega
    · have hD_empty : D = ∅ := Finset.not_nonempty_iff_eq_empty.mp hne
      exact ⟨∅, by simp, by simp [hD_empty], fun h => absurd h hne⟩

/-- Unit 3144: WrittenOnTheWallII.GraphConjecture255.conjecture255.variants.fixed_total_domination (Written on the Wall II - Conjecture 255). Prove exactly this statement; do not change it. -/
theorem proof [Nontrivial V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.Connected) :
    G.center.ncard ≤ (G.totalDominationNumber - 1) * maxEdgeNeighborhood G := by
  have huniv_dom : G.IsTotalDominating (Set.univ : Set V) := by
    intro v
    obtain ⟨w, hvw⟩ := exists_ne v
    obtain ⟨p⟩ := hG v w
    cases p with
    | nil => exact absurd rfl hvw
    | cons hadj _ => exact ⟨_, Set.mem_univ _, hadj⟩
  have hne : {n : ℕ | ∃ D : Finset V, G.IsTotalNDominatingSet n D}.Nonempty :=
    ⟨(Finset.univ : Finset V).card, Finset.univ, ⟨by simpa using huniv_dom, rfl⟩⟩
  obtain ⟨D, hD⟩ := Nat.sInf_mem hne
  have hD_card : D.card = G.totalDominationNumber := hD.card_eq
  have hD_dom : G.IsTotalDominating (D : Set V) := hD.isTotalDominating
  have hD_ne : D.Nonempty := by
    obtain ⟨v⟩ := (inferInstance : Nonempty V)
    obtain ⟨w, hw, _⟩ := hD_dom v
    exact ⟨w, hw⟩
  obtain ⟨E, hE_valid, hE_cov, hE_card⟩ :=
    exists_edge_cover_of_no_isolated G D.card D rfl (fun u _ => hD_dom u)
  have hE_le : E.card ≤ G.totalDominationNumber - 1 := by
    have := hE_card hD_ne
    omega
  have huniv_sub : (Finset.univ : Finset V) ⊆
      E.biUnion fun e => G.neighborFinset e.1 ∪ G.neighborFinset e.2 := by
    intro v _
    obtain ⟨u, huD, hvu⟩ := hD_dom v
    obtain ⟨e, he, hu_eq⟩ := hE_cov u huD
    refine Finset.mem_biUnion.mpr ⟨e, he, ?_⟩
    rcases hu_eq with rfl | rfl
    · exact Finset.mem_union_left _ ((SimpleGraph.mem_neighborFinset G e.1 v).mpr hvu.symm)
    · exact Finset.mem_union_right _ ((SimpleGraph.mem_neighborFinset G e.2 v).mpr hvu.symm)
  have hcard_le : Fintype.card V ≤ (G.totalDominationNumber - 1) * maxEdgeNeighborhood G := by
    calc Fintype.card V
        = (Finset.univ : Finset V).card := rfl
      _ ≤ (E.biUnion fun e => G.neighborFinset e.1 ∪ G.neighborFinset e.2).card :=
          Finset.card_le_card huniv_sub
      _ ≤ ∑ e ∈ E, (G.neighborFinset e.1 ∪ G.neighborFinset e.2).card :=
          Finset.card_biUnion_le
      _ ≤ ∑ _e ∈ E, maxEdgeNeighborhood G := by
          refine Finset.sum_le_sum fun e he => ?_
          exact Finset.le_sup (f := fun p : V × V => (G.neighborFinset p.1 ∪ G.neighborFinset p.2).card)
            (Finset.mem_filter.mpr ⟨Finset.mem_univ _, (hE_valid e he).2.2⟩)
      _ = E.card * maxEdgeNeighborhood G := by simp
      _ ≤ (G.totalDominationNumber - 1) * maxEdgeNeighborhood G :=
          Nat.mul_le_mul_right _ hE_le
  have hcenter_le : G.center.ncard ≤ Fintype.card V := by
    calc G.center.ncard
        ≤ (Set.univ : Set V).ncard := Set.ncard_le_ncard (Set.subset_univ _)
      _ = Fintype.card V := by simp [Set.ncard_univ]
  exact hcenter_le.trans hcard_le

end Thsis.Unit3144
