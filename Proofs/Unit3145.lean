import FormalConjectures.WrittenOnTheWallII.GraphConjecture255

/-!
# Unit 3145: `WrittenOnTheWallII.GraphConjecture255.conjecture255.variants.fixed_total_domination_sharp`

Proves sharpness of `|C| ≤ (γ_t(G) - 1) * max_e |N(e)|`:
- For `t = 2`, `K_2` works.
- For `t ≥ 3`, take `k = t - 1 ≥ 2` and large `m ≥ 2k + 1` on `1 + k + k * m²` vertices:
  a hub `hub`, `k` branch vertices `branch i` adjacent to `hub`, and `k` copies of `m × m`
  rooks' grids `grid i a b` attached to `branch i`, with cross-edges between `(i, a, b)` and
  `(j, c, d)` whenever `a = c ∨ b = d`.
  Every vertex has eccentricity `2`, `γ_t(G) = k + 1 = t`, and `max_e |N(e)| ≤ m² + 2km + 2`.
-/

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture255

namespace Thsis.Unit3145

private abbrev GV (k m : ℕ) : Type := Unit ⊕ Fin k ⊕ (Fin k × Fin m × Fin m)

private def hub {k m : ℕ} : GV k m := Sum.inl ()
private def branch {k m : ℕ} (i : Fin k) : GV k m := Sum.inr (Sum.inl i)
private def grid {k m : ℕ} (i : Fin k) (a b : Fin m) : GV k m := Sum.inr (Sum.inr (i, a, b))

private def ggAdj {k m : ℕ} : GV k m → GV k m → Prop
  | Sum.inl _, Sum.inr (Sum.inl _) => True
  | Sum.inr (Sum.inl _), Sum.inl _ => True
  | Sum.inr (Sum.inl i), Sum.inr (Sum.inr (j, _, _)) => i = j
  | Sum.inr (Sum.inr (j, _, _)), Sum.inr (Sum.inl i) => i = j
  | Sum.inr (Sum.inr (i, a, b)), Sum.inr (Sum.inr (j, c, d)) =>
      (i, a, b) ≠ (j, c, d) ∧ (a = c ∨ b = d)
  | _, _ => False

private instance {k m : ℕ} : DecidableRel (@ggAdj k m) := fun u v => by
  cases u with
  | inl _ => cases v with
    | inl _ => dsimp [ggAdj]; infer_instance
    | inr v => cases v with
      | inl _ => dsimp [ggAdj]; infer_instance
      | inr _ => dsimp [ggAdj]; infer_instance
  | inr u => cases u with
    | inl _ => cases v with
      | inl _ => dsimp [ggAdj]; infer_instance
      | inr v => cases v with
        | inl _ => dsimp [ggAdj]; infer_instance
        | inr _ => dsimp [ggAdj]; infer_instance
    | inr _ => cases v with
      | inl _ => dsimp [ggAdj]; infer_instance
      | inr v => cases v with
        | inl _ => dsimp [ggAdj]; infer_instance
        | inr _ => dsimp [ggAdj]; infer_instance

private def GG (k m : ℕ) : SimpleGraph (GV k m) where
  Adj := ggAdj
  symm := ⟨by
    intro u v h
    cases u with
    | inl _ => cases v with
      | inl _ => exact h
      | inr v => cases v with
        | inl _ => trivial
        | inr _ => exact h
    | inr u => cases u with
      | inl i => cases v with
        | inl _ => trivial
        | inr v => cases v with
          | inl _ => exact h
          | inr _ => exact h
      | inr p => cases v with
        | inl _ => exact h
        | inr v => cases v with
          | inl _ => exact h
          | inr q => exact ⟨h.1.symm, h.2.elim (fun ha => Or.inl ha.symm) (fun hb => Or.inr hb.symm)⟩⟩
  loopless := ⟨by
    intro u h
    cases u with
    | inl _ => exact h
    | inr u => cases u with
      | inl _ => exact h
      | inr p => exact h.1 rfl⟩

private instance {k m : ℕ} : DecidableRel (GG k m).Adj := inferInstanceAs (DecidableRel (@ggAdj k m))

private lemma card_GV (k m : ℕ) : Fintype.card (GV k m) = 1 + k + k * m * m := by
  simp [GV, Fintype.card_sum, Fintype.card_prod]
  ring

private lemma GG_edist_le_two {k m : ℕ} (u v : GV k m) : (GG k m).edist u v ≤ 2 := by
  have two_step : ∀ {a b c : GV k m}, (GG k m).Adj a b → (GG k m).Adj b c →
      (GG k m).edist a c ≤ 2 := fun {a b c} h1 h2 => by
    let w : (GG k m).Walk a c := Walk.cons h1 (Walk.cons h2 Walk.nil)
    exact (SimpleGraph.edist_le w).trans (by simp [w])
  have one_step : ∀ {a b : GV k m}, (GG k m).Adj a b → (GG k m).edist a b ≤ 2 := fun {a b} h => by
    let w : (GG k m).Walk a b := Walk.cons h Walk.nil
    exact (SimpleGraph.edist_le w).trans (by simp [w])
  cases u with
  | inl u0 => cases v with
    | inl v0 =>
      cases u0; cases v0; simp
    | inr v => cases v with
      | inl j => exact one_step (by simp [GG, ggAdj])
      | inr q =>
        rcases q with ⟨j, c, d⟩
        exact two_step (b := branch j) (by simp [GG, ggAdj, branch]) (by simp [GG, ggAdj, branch])
  | inr u => cases u with
    | inl i => cases v with
      | inl _ => exact one_step (by simp [GG, ggAdj])
      | inr v => cases v with
        | inl j =>
          exact two_step (b := hub) (by simp [GG, ggAdj, hub]) (by simp [GG, ggAdj, hub])
        | inr q =>
          rcases q with ⟨j, c, d⟩
          by_cases hij : i = j
          · subst hij; exact one_step (by simp [GG, ggAdj])
          · exact two_step (b := grid i c d) (by simp [GG, ggAdj, grid])
              (by simp [GG, ggAdj, grid, hij])
    | inr p =>
      rcases p with ⟨i, a, b⟩
      cases v with
      | inl _ =>
        exact two_step (b := branch i) (by simp [GG, ggAdj, branch]) (by simp [GG, ggAdj, branch])
      | inr v => cases v with
        | inl j =>
          by_cases hij : i = j
          · subst hij; exact one_step (by simp [GG, ggAdj])
          · exact two_step (b := grid j a b)
              (by simp [GG, ggAdj, grid, hij]) (by simp [GG, ggAdj, grid])
        | inr q =>
          rcases q with ⟨j, c, d⟩
          by_cases heq : (i, a, b) = (j, c, d)
          · rw [show Sum.inr (Sum.inr (i, a, b)) = (Sum.inr (Sum.inr (j, c, d)) : GV k m) from
              by rw [heq]]
            simp
          · by_cases hor : a = c ∨ b = d
            · exact one_step ⟨heq, hor⟩
            · push Not at hor
              exact two_step (b := grid i a d)
                ⟨fun h => hor.2 (congrArg (fun t => t.2.2) h), Or.inl rfl⟩
                ⟨fun h => hor.1 (congrArg (fun t => t.2.1) h), Or.inr rfl⟩

private lemma GG_connected {k m : ℕ} : (GG k m).Connected := by
  haveI : Nonempty (GV k m) := ⟨hub⟩
  refine ⟨fun u v => ?_⟩
  have hle := GG_edist_le_two u v
  exact SimpleGraph.edist_ne_top_iff_reachable.mp (ne_top_of_le_ne_top (by simp) hle)

private lemma GG_center_eq_univ {k m : ℕ} (hk : 2 ≤ k) (hm : 1 ≤ m) :
    (GG k m).center = Set.univ := by
  have hne2 : ∀ u v : GV k m, u ≠ v → ¬ (GG k m).Adj u v → 2 ≤ (GG k m).edist u v := by
    intro u v hne hnot
    by_contra hlt
    push Not at hlt
    have hcases : (GG k m).edist u v = 0 ∨ (GG k m).edist u v = 1 := by
      have : (GG k m).edist u v ≠ ⊤ := ne_top_of_le_ne_top (by simp) (GG_edist_le_two u v)
      rcases ENat.ne_top_iff_exists.mp this with ⟨d, hd⟩
      rw [← hd] at hlt ⊢
      have hd_lt : d < 2 := by exact_mod_cast hlt
      interval_cases d <;> simp
    rcases hcases with h0 | h1
    · exact hne (SimpleGraph.edist_eq_zero_iff.mp h0)
    · exact hnot (SimpleGraph.edist_eq_one_iff_adj.mp h1)
  have hecc : ∀ u : GV k m, (GG k m).eccent u = 2 := by
    intro u
    refine le_antisymm ?_ ?_
    · exact iSup_le fun v => GG_edist_le_two u v
    · cases u with
      | inl _ =>
        let v : GV k m := grid ⟨0, by omega⟩ ⟨0, by omega⟩ ⟨0, by omega⟩
        exact (hne2 _ v (by simp [v, grid]) (by simp [GG, ggAdj, v, grid])).trans (le_iSup _ v)
      | inr u => cases u with
        | inl i =>
          let j : Fin k := if i.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
          have hij : i ≠ j := by
            intro heq
            have hv := congrArg Fin.val heq
            dsimp [j] at hv
            by_cases hi0 : i.val = 0
            · simp only [hi0, ↓reduceIte] at hv
              omega
            · simp only [hi0, ↓reduceIte] at hv
          let v : GV k m := branch j
          exact (hne2 _ v (by simp [v, branch, hij]) (by simp [GG, ggAdj, v, branch])).trans (le_iSup _ v)
        | inr p =>
          let v : GV k m := hub
          exact (hne2 _ v (by simp [v, hub]) (by simp [GG, ggAdj, v, hub])).trans (le_iSup _ v)
  have hrad : (GG k m).radius = 2 := by
    rw [SimpleGraph.radius]
    simp [hecc]
  ext u
  simp [SimpleGraph.mem_center_iff, hecc u, hrad]

private lemma card_grid_slice {k m : ℕ} (i : Fin k) :
    (Finset.univ.image fun p : Fin m × Fin m => (grid i p.1 p.2 : GV k m)).card = m * m := by
  rw [Finset.card_image_of_injective]
  · simp
  · rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
    simp only [grid, Sum.inr.injEq, Prod.mk.injEq] at h
    exact Prod.ext h.2.1 h.2.2

private lemma GG_totalDom_eq {k m : ℕ} (hk : 2 ≤ k) (hm : 2 * k + 1 ≤ m) :
    (GG k m).totalDominationNumber = k + 1 := by
  let D₀ : Finset (GV k m) := insert hub (Finset.univ.image (@branch k m))
  have hD₀_card : D₀.card = k + 1 := by
    have hnot : (hub : GV k m) ∉ Finset.univ.image (@branch k m) := by
      simp [hub, branch]
    rw [Finset.card_insert_of_notMem hnot, Finset.card_image_of_injective]
    · simp
    · intro i₁ i₂ h; simpa [branch] using h
  have hD₀_dom : (GG k m).IsTotalDominating (D₀ : Set (GV k m)) := by
    intro v
    cases v with
    | inl _ =>
      exact ⟨branch ⟨0, by omega⟩, Finset.mem_coe.mpr (Finset.mem_insert_of_mem
        (Finset.mem_image_of_mem _ (Finset.mem_univ _))), by simp [GG, ggAdj, branch]⟩
    | inr v => cases v with
      | inl i =>
        exact ⟨hub, Finset.mem_coe.mpr (Finset.mem_insert_self _ _), by simp [GG, ggAdj, hub]⟩
      | inr p =>
        rcases p with ⟨i, a, b⟩
        exact ⟨branch i, Finset.mem_coe.mpr (Finset.mem_insert_of_mem
          (Finset.mem_image_of_mem _ (Finset.mem_univ _))), by simp [GG, ggAdj, branch]⟩
  have hle : (GG k m).totalDominationNumber ≤ k + 1 :=
    Nat.sInf_le ⟨D₀, ⟨hD₀_dom, hD₀_card⟩⟩
  have hge : k + 1 ≤ (GG k m).totalDominationNumber := by
    refine le_csInf ⟨k + 1, D₀, ⟨hD₀_dom, hD₀_card⟩⟩ ?_
    rintro n ⟨D, hD⟩
    have hD_dom : (GG k m).IsTotalDominating (D : Set (GV k m)) := hD.isTotalDominating
    rw [← hD.card_eq]
    by_contra hlt
    push Not at hlt
    have hD_le : D.card ≤ k := by omega
    have hbr_mem : ∀ i : Fin k, (branch i : GV k m) ∈ D := by
      intro i
      by_contra hnot
      let Vi : Finset (GV k m) := Finset.univ.image fun p : Fin m × Fin m => grid i p.1 p.2
      have hsub : Vi ⊆ D.biUnion fun w => Vi.filter ((GG k m).Adj w) := by
        intro v hv
        obtain ⟨w, hwD, hvw⟩ := hD_dom v
        exact Finset.mem_biUnion.mpr ⟨w, hwD, Finset.mem_filter.mpr ⟨hv, hvw.symm⟩⟩
      have hnb_le : ∀ w ∈ D, (Vi.filter ((GG k m).Adj w)).card ≤ 2 * m := by
        intro w hwD
        cases w with
        | inl _ =>
          have : Vi.filter ((GG k m).Adj (Sum.inl ())) = ∅ :=
            Finset.eq_empty_of_forall_notMem fun v hv => by
              obtain ⟨hvVi, hadj⟩ := Finset.mem_filter.mp hv
              obtain ⟨⟨a, b⟩, _, rfl⟩ := Finset.mem_image.mp hvVi
              exact hadj
          simp [this]
        | inr w => cases w with
          | inl j =>
            have hji : j ≠ i := fun heq => hnot (heq ▸ hwD)
            have : Vi.filter ((GG k m).Adj (Sum.inr (Sum.inl j))) = ∅ :=
              Finset.eq_empty_of_forall_notMem fun v hv => by
                obtain ⟨hvVi, hadj⟩ := Finset.mem_filter.mp hv
                obtain ⟨⟨a, b⟩, _, rfl⟩ := Finset.mem_image.mp hvVi
                exact hji hadj
            simp [this]
          | inr q =>
            rcases q with ⟨j, c, d⟩
            let R : Finset (GV k m) := Finset.univ.image fun b : Fin m => grid i c b
            let C : Finset (GV k m) := Finset.univ.image fun a : Fin m => grid i a d
            have hsubRC : Vi.filter ((GG k m).Adj (Sum.inr (Sum.inr (j, c, d)))) ⊆ R ∪ C := by
              intro v hv
              obtain ⟨hvVi, hadj⟩ := Finset.mem_filter.mp hv
              obtain ⟨⟨a, b⟩, _, rfl⟩ := Finset.mem_image.mp hvVi
              rcases hadj.2 with hca | hdb
              · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨b, Finset.mem_univ _, by simp [grid, hca]⟩)
              · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a, Finset.mem_univ _, by simp [grid, hdb]⟩)
            have hR_le : R.card ≤ m := Finset.card_image_le.trans (by simp)
            have hC_le : C.card ≤ m := Finset.card_image_le.trans (by simp)
            calc (Vi.filter ((GG k m).Adj (Sum.inr (Sum.inr (j, c, d))))).card
                ≤ (R ∪ C).card := Finset.card_le_card hsubRC
              _ ≤ R.card + C.card := Finset.card_union_le _ _
              _ ≤ m + m := Nat.add_le_add hR_le hC_le
              _ = 2 * m := by omega
      have hcard_Vi : Vi.card = m * m := card_grid_slice i
      have hineq : m * m ≤ k * (2 * m) :=
        calc m * m = Vi.card := hcard_Vi.symm
          _ ≤ (D.biUnion fun w => Vi.filter ((GG k m).Adj w)).card := Finset.card_le_card hsub
          _ ≤ ∑ w ∈ D, (Vi.filter ((GG k m).Adj w)).card := Finset.card_biUnion_le
          _ ≤ ∑ _w ∈ D, 2 * m := Finset.sum_le_sum hnb_le
          _ = D.card * (2 * m) := by simp
          _ ≤ k * (2 * m) := Nat.mul_le_mul_right _ hD_le
      nlinarith
    let B : Finset (GV k m) := Finset.univ.image (@branch k m)
    have hB_card : B.card = k := by
      rw [Finset.card_image_of_injective]
      · simp
      · intro i₁ i₂ h; simpa [branch] using h
    have hB_sub : B ⊆ D := by
      intro w hw
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hw
      exact hbr_mem i
    have hDB : B = D := Finset.eq_of_subset_of_card_le hB_sub (by omega)
    obtain ⟨w, hwD, hadj⟩ := hD_dom (branch ⟨0, by omega⟩)
    rw [← hDB] at hwD
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hwD
    exact hadj
  omega

private lemma GG_degree_hub {k m : ℕ} : (GG k m).degree hub ≤ k := by
  have hsub : (GG k m).neighborFinset hub ⊆ Finset.univ.image (@branch k m) := by
    intro v hv
    have hadj := (SimpleGraph.mem_neighborFinset (GG k m) hub v).mp hv
    cases v with
    | inl _ => exact absurd hadj (by simp [GG, ggAdj, hub])
    | inr v => cases v with
      | inl i => exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
      | inr _ => exact absurd hadj (by simp [GG, ggAdj, hub])
  exact (Finset.card_le_card hsub).trans (Finset.card_image_le.trans (by simp))

private lemma GG_degree_branch {k m : ℕ} (i : Fin k) : (GG k m).degree (branch i) ≤ m * m + 1 := by
  let Vi : Finset (GV k m) := Finset.univ.image fun p : Fin m × Fin m => grid i p.1 p.2
  have hsub : (GG k m).neighborFinset (branch i) ⊆ insert hub Vi := by
    intro v hv
    have hadj := (SimpleGraph.mem_neighborFinset (GG k m) (branch i) v).mp hv
    cases v with
    | inl _ => exact Finset.mem_insert_self _ _
    | inr v => cases v with
      | inl _ => exact absurd hadj (by simp [GG, ggAdj, branch])
      | inr p =>
        rcases p with ⟨j, a, b⟩
        have hij : i = j := hadj
        subst hij
        exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨(a, b), Finset.mem_univ _, rfl⟩)
  calc (GG k m).degree (branch i)
      ≤ (insert hub Vi).card := Finset.card_le_card hsub
    _ ≤ Vi.card + 1 := Finset.card_insert_le _ _
    _ = m * m + 1 := by rw [card_grid_slice i]

private lemma GG_degree_grid {k m : ℕ} (i : Fin k) (a b : Fin m) :
    (GG k m).degree (grid i a b) ≤ 2 * k * m + 1 := by
  let R : Finset (GV k m) := Finset.univ.image fun p : Fin k × Fin m => grid p.1 a p.2
  let C : Finset (GV k m) := Finset.univ.image fun p : Fin k × Fin m => grid p.1 p.2 b
  have hsub : (GG k m).neighborFinset (grid i a b) ⊆ insert (branch i) (R ∪ C) := by
    intro v hv
    have hadj := (SimpleGraph.mem_neighborFinset (GG k m) (grid i a b) v).mp hv
    cases v with
    | inl _ => exact absurd hadj (by simp [GG, ggAdj, grid])
    | inr v => cases v with
      | inl j =>
        have hji : j = i := hadj
        subst hji
        exact Finset.mem_insert_self _ _
      | inr q =>
        rcases q with ⟨j, c, d⟩
        rcases hadj.2 with hac | hbd
        · exact Finset.mem_insert_of_mem (Finset.mem_union_left _
            (Finset.mem_image.mpr ⟨(j, d), Finset.mem_univ _, by simp [grid, hac]⟩))
        · exact Finset.mem_insert_of_mem (Finset.mem_union_right _
            (Finset.mem_image.mpr ⟨(j, c), Finset.mem_univ _, by simp [grid, hbd]⟩))
  have hR_le : R.card ≤ k * m := Finset.card_image_le.trans (by simp)
  have hC_le : C.card ≤ k * m := Finset.card_image_le.trans (by simp)
  calc (GG k m).degree (grid i a b)
      ≤ (insert (branch i) (R ∪ C)).card := Finset.card_le_card hsub
    _ ≤ (R ∪ C).card + 1 := Finset.card_insert_le _ _
    _ ≤ (R.card + C.card) + 1 := Nat.add_le_add_right (Finset.card_union_le _ _) _
    _ ≤ (k * m + k * m) + 1 := Nat.add_le_add_right (Nat.add_le_add hR_le hC_le) _
    _ = 2 * k * m + 1 := by ring

private lemma GG_maxEdgeNeighborhood_le {k m : ℕ} (hm : 2 * k + 1 ≤ m) :
    maxEdgeNeighborhood (GG k m) ≤ m * m + 2 * k * m + 2 := by
  unfold maxEdgeNeighborhood
  refine Finset.sup_le ?_
  rintro ⟨u, v⟩ hmem
  have hadj : (GG k m).Adj u v := (Finset.mem_filter.mp hmem).2
  have hunion : ((GG k m).neighborFinset u ∪ (GG k m).neighborFinset v).card ≤
      (GG k m).degree u + (GG k m).degree v := Finset.card_union_le _ _
  refine hunion.trans ?_
  cases u with
  | inl u0 => cases u0; cases v with
    | inl _ => exact absurd hadj (by simp [GG, ggAdj])
    | inr v => cases v with
      | inl j =>
        have h1 : (GG k m).degree hub ≤ k := GG_degree_hub
        have h2 : (GG k m).degree (branch j) ≤ m * m + 1 := GG_degree_branch j
        change (GG k m).degree hub + (GG k m).degree (branch j) ≤ _
        nlinarith
      | inr _ => exact absurd hadj (by simp [GG, ggAdj])
  | inr u => cases u with
    | inl i => cases v with
      | inl v0 =>
        cases v0
        have h1 : (GG k m).degree (branch i) ≤ m * m + 1 := GG_degree_branch i
        have h2 : (GG k m).degree hub ≤ k := GG_degree_hub
        change (GG k m).degree (branch i) + (GG k m).degree hub ≤ _
        nlinarith
      | inr v => cases v with
        | inl _ => exact absurd hadj (by simp [GG, ggAdj])
        | inr q =>
          rcases q with ⟨j, c, d⟩
          have h1 : (GG k m).degree (branch i) ≤ m * m + 1 := GG_degree_branch i
          have h2 : (GG k m).degree (grid j c d) ≤ 2 * k * m + 1 := GG_degree_grid j c d
          change (GG k m).degree (branch i) + (GG k m).degree (grid j c d) ≤ _
          omega
    | inr p =>
      rcases p with ⟨i, a, b⟩
      cases v with
      | inl _ => exact absurd hadj (by simp [GG, ggAdj])
      | inr v => cases v with
        | inl j =>
          have h1 : (GG k m).degree (grid i a b) ≤ 2 * k * m + 1 := GG_degree_grid i a b
          have h2 : (GG k m).degree (branch j) ≤ m * m + 1 := GG_degree_branch j
          change (GG k m).degree (grid i a b) + (GG k m).degree (branch j) ≤ _
          omega
        | inr q =>
          rcases q with ⟨j, c, d⟩
          have h1 : (GG k m).degree (grid i a b) ≤ 2 * k * m + 1 := GG_degree_grid i a b
          have h2 : (GG k m).degree (grid j c d) ≤ 2 * k * m + 1 := GG_degree_grid j c d
          change (GG k m).degree (grid i a b) + (GG k m).degree (grid j c d) ≤ _
          nlinarith

/-- Unit 3145: WrittenOnTheWallII.GraphConjecture255.conjecture255.variants.fixed_total_domination_sharp (Written on the Wall II - Conjecture 255). Prove exactly this statement; do not change it. -/
theorem proof (t : ℕ) (ht : 2 ≤ t) (c : ℝ) (hc : (t : ℝ) / ((t : ℝ) - 1) < c) :
    ∃ (V : Type) (_ : Fintype V) (_ : DecidableEq V) (G : SimpleGraph V)
      (_ : DecidableRel G.Adj),
      G.Connected ∧ G.totalDominationNumber = t ∧
        (t * maxEdgeNeighborhood G : ℝ) < c * G.center.ncard := by
  by_cases ht2 : t = 2
  · subst ht2
    refine ⟨Fin 2, inferInstance, inferInstance, (⊤ : SimpleGraph (Fin 2)), inferInstance,
      SimpleGraph.connected_top, ?_, ?_⟩
    · have hle : (⊤ : SimpleGraph (Fin 2)).totalDominationNumber ≤ 2 :=
        Nat.sInf_le ⟨Finset.univ, ⟨by
          intro v
          exact ⟨if v = 0 then 1 else 0, by simp, by fin_cases v <;> decide⟩, by simp⟩⟩
      have hge : 2 ≤ (⊤ : SimpleGraph (Fin 2)).totalDominationNumber := by
        refine le_csInf ⟨2, Finset.univ, ⟨by
          intro v
          exact ⟨if v = 0 then 1 else 0, by simp, by fin_cases v <;> decide⟩, by simp⟩⟩ ?_
        rintro n ⟨D, hD⟩
        rw [← hD.card_eq]
        obtain ⟨w0, hw0, h0w⟩ := hD.isTotalDominating 0
        obtain ⟨w1, hw1, h1w⟩ := hD.isTotalDominating 1
        have h1 : w0 = 1 := by fin_cases w0 <;> simp_all
        have h0 : w1 = 0 := by fin_cases w1 <;> simp_all
        have hsub : (Finset.univ : Finset (Fin 2)) ⊆ D := by
          intro v _
          fin_cases v
          · exact show (0 : Fin 2) ∈ D from h0 ▸ hw1
          · exact show (1 : Fin 2) ∈ D from h1 ▸ hw0
        have h2 : (Finset.univ : Finset (Fin 2)).card = 2 := by simp
        calc 2 = (Finset.univ : Finset (Fin 2)).card := h2.symm
          _ ≤ D.card := Finset.card_le_card hsub
      omega
    · have hM : maxEdgeNeighborhood (⊤ : SimpleGraph (Fin 2)) = 2 := by decide
      have hC : (⊤ : SimpleGraph (Fin 2)).center.ncard = 2 := by
        have hcent : (⊤ : SimpleGraph (Fin 2)).center = Set.univ := by
          ext u
          simp [SimpleGraph.mem_center_iff]
        rw [hcent, Set.ncard_univ]
        simp
      rw [hM, hC]
      norm_num at hc ⊢
      linarith
  · have ht3 : 3 ≤ t := by omega
    let k : ℕ := t - 1
    have hk : 2 ≤ k := by omega
    have hkt : k + 1 = t := by omega
    have hk_pos : (0 : ℝ) < (k : ℝ) := by exact_mod_cast (by omega : 0 < k)
    have htm1 : (t : ℝ) - 1 = (k : ℝ) := by
      have : (t : ℝ) = (k : ℝ) + 1 := by exact_mod_cast hkt.symm
      linarith
    rw [htm1, div_lt_iff₀ hk_pos] at hc
    let δ : ℝ := c * (k : ℝ) - (t : ℝ)
    have hδ_pos : 0 < δ := by linarith
    obtain ⟨m₀, hm₀⟩ := exists_nat_gt ((t : ℝ) * (2 * (k : ℝ) + 2) / δ)
    let m : ℕ := max m₀ (2 * k + 1)
    have hm_ge : 2 * k + 1 ≤ m := le_max_right _ _
    have hm_real : (t : ℝ) * (2 * (k : ℝ) + 2) < δ * (m : ℝ) := by
      have h1 : (t : ℝ) * (2 * (k : ℝ) + 2) / δ < (m : ℝ) :=
        lt_of_lt_of_le hm₀ (by exact_mod_cast le_max_left m₀ (2 * k + 1))
      exact (div_lt_iff₀ hδ_pos).mp h1 |> fun h => by linarith
    have hm_pos : 1 ≤ m := by omega
    refine ⟨GV k m, inferInstance, inferInstance, GG k m, inferInstance,
      GG_connected, ?_, ?_⟩
    · rw [GG_totalDom_eq hk hm_ge, hkt]
    · have hC : (GG k m).center.ncard = 1 + k + k * m * m := by
        rw [GG_center_eq_univ hk hm_pos, Set.ncard_univ, Nat.card_eq_fintype_card, card_GV]
      have hM : maxEdgeNeighborhood (GG k m) ≤ m * m + 2 * k * m + 2 :=
        GG_maxEdgeNeighborhood_le hm_ge
      have hM_real : (maxEdgeNeighborhood (GG k m) : ℝ) ≤
          (m : ℝ) * (m : ℝ) + 2 * (k : ℝ) * (m : ℝ) + 2 := by
        exact_mod_cast hM
      have hc_pos : 0 < c := by nlinarith
      have hC_real : ((GG k m).center.ncard : ℝ) =
          1 + (k : ℝ) + (k : ℝ) * (m : ℝ) * (m : ℝ) := by
        exact_mod_cast hC
      have ht_pos : (0 : ℝ) < (t : ℝ) := by exact_mod_cast (by omega : 0 < t)
      have hm_ge1 : (1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm_pos
      rw [hC_real]
      have hstep1 : (t : ℝ) * (maxEdgeNeighborhood (GG k m) : ℝ) ≤
          (t : ℝ) * ((m : ℝ) * (m : ℝ) + 2 * (k : ℝ) * (m : ℝ) + 2) :=
        mul_le_mul_of_nonneg_left hM_real (le_of_lt ht_pos)
      have hstep2 : (t : ℝ) * ((m : ℝ) * (m : ℝ) + 2 * (k : ℝ) * (m : ℝ) + 2) ≤
          (t : ℝ) * ((m : ℝ) * (m : ℝ)) + (t : ℝ) * (2 * (k : ℝ) + 2) * (m : ℝ) := by
        nlinarith
      have hstep3 : (t : ℝ) * ((m : ℝ) * (m : ℝ)) + (t : ℝ) * (2 * (k : ℝ) + 2) * (m : ℝ) <
          (t : ℝ) * ((m : ℝ) * (m : ℝ)) + δ * ((m : ℝ) * (m : ℝ)) := by
        nlinarith
      have hstep4 : (t : ℝ) * ((m : ℝ) * (m : ℝ)) + δ * ((m : ℝ) * (m : ℝ)) =
          c * ((k : ℝ) * (m : ℝ) * (m : ℝ)) := by
        dsimp [δ]; ring
      nlinarith

end Thsis.Unit3145
