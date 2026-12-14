import FormalConjectures.WrittenOnTheWallII.GraphConjecture157

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture157

namespace Thsis.Unit3140

variable {α : Type*} [Fintype α] [DecidableEq α] [Nonempty α]

/-- Every vertex with at most one neighbour in a connected spanning subgraph `H ≤ G` is a leaf of
a spanning tree of `H`, so the number of such vertices bounds `Ls G` from below. -/
lemma card_le_Ls [Nontrivial α] (G : SimpleGraph α) [DecidableRel G.Adj] (H : SimpleGraph α)
    (hHG : H ≤ G) (hH : H.Connected) (F : Finset α)
    (hF : ∀ w ∈ F, ∀ x y, H.Adj w x → H.Adj w y → x = y) :
    (F.card : ℝ) ≤ G.Ls := by
  classical
  obtain ⟨T, hTH, hT⟩ := hH.exists_isTree_le
  set S : G.Subgraph := SimpleGraph.toSubgraph (G := G) T (hTH.trans hHG) with hS
  have hspan : S.IsSpanning := SimpleGraph.toSubgraph.isSpanning _ _
  have hsc : S.spanningCoe = T := by ext a b; rfl
  have htree : IsTree S.coe := by
    have := (S.spanningCoeEquivCoeOfSpanning hspan).isTree_iff
    rw [hsc] at this
    exact this.mp hT
  have hdeg : ∀ w ∈ F, T.degree w = 1 := by
    intro w hw
    apply le_antisymm
    · rw [← card_neighborFinset_eq_degree]
      apply Finset.card_le_one.mpr
      intro x hx y hy
      rw [mem_neighborFinset] at hx hy
      exact hF w hw x y (hTH hx) (hTH hy)
    · exact hT.1.preconnected.degree_pos_of_nontrivial w
  unfold Ls
  refine le_csSup_of_le ?_ ⟨S, ⟨hspan, htree⟩, rfl⟩ ?_
  · refine ⟨Fintype.card α, ?_⟩
    rintro _ ⟨T', -, rfl⟩
    dsimp only
    exact_mod_cast Finset.card_le_univ _
  · dsimp only
    apply Nat.cast_le.mpr
    apply Finset.card_le_card
    intro w hw
    rw [Finset.mem_filter, Set.mem_toFinset]
    exact ⟨hspan w, by rw [degree_toSubgraph]; exact hdeg w hw⟩

section BFS

variable (G : SimpleGraph α) [DecidableRel G.Adj]

lemma exists_parent (h : G.Connected) (r w : α) (hw : w ≠ r) :
    ∃ u, G.Adj w u ∧ G.dist r u + 1 = G.dist r w := by
  obtain ⟨p, hp⟩ := h.exists_walk_length_eq_dist w r
  cases p with
  | nil => exact absurd rfl hw
  | cons hadj q =>
    rename_i u
    refine ⟨u, hadj, ?_⟩
    have h1 : G.dist u r ≤ q.length := dist_le q
    have h2 : G.dist w r ≤ G.dist u r + 1 := by
      obtain ⟨q', hq'⟩ := h.exists_walk_length_eq_dist u r
      have := dist_le (Walk.cons hadj q')
      simp only [Walk.length_cons] at this
      omega
    simp only [Walk.length_cons] at hp
    rw [dist_comm (u := r) (v := u), dist_comm (u := r) (v := w)]
    omega

/-- The parent of `w` in a breadth-first search tree rooted at `r`. -/
noncomputable def par (h : G.Connected) (r w : α) : α :=
  if hw : w = r then r else Classical.choose (exists_parent G h r w hw)

lemma par_spec (h : G.Connected) (r w : α) (hw : w ≠ r) :
    G.Adj w (par G h r w) ∧ G.dist r (par G h r w) + 1 = G.dist r w := by
  unfold par
  rw [dif_neg hw]
  exact Classical.choose_spec (exists_parent G h r w hw)

/-- The breadth-first search tree rooted at `r`, as a graph. -/
def bfs (h : G.Connected) (r : α) : SimpleGraph α where
  Adj a b := a ≠ b ∧ ((a ≠ r ∧ par G h r a = b) ∨ (b ≠ r ∧ par G h r b = a))
  symm.symm a b hab := ⟨hab.1.symm, hab.2.symm⟩
  loopless.irrefl a haa := haa.1 rfl

lemma bfs_le (h : G.Connected) (r : α) : bfs G h r ≤ G := by
  rintro a b ⟨-, ⟨ha, rfl⟩ | ⟨hb, rfl⟩⟩
  · exact (par_spec G h r a ha).1
  · exact (par_spec G h r b hb).1.symm

lemma bfs_reach (h : G.Connected) (r : α) :
    ∀ k, ∀ w, G.dist r w = k → (bfs G h r).Reachable r w := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro w hk
    by_cases hw : w = r
    · subst hw; rfl
    · obtain ⟨hadj, hd⟩ := par_spec G h r w hw
      have := ih _ (by omega) (par G h r w) rfl
      exact this.trans (Adj.reachable ⟨hadj.ne.symm, Or.inr ⟨hw, rfl⟩⟩)

lemma bfs_connected (h : G.Connected) (r : α) : (bfs G h r).Connected := by
  rw [connected_iff_exists_forall_reachable]
  exact ⟨r, fun w => bfs_reach G h r _ w rfl⟩

lemma bfs_unique_of_no_child (h : G.Connected) (r w : α) (hw : w ≠ r)
    (hnc : ∀ u, u ≠ r → par G h r u ≠ w) :
    ∀ x y, (bfs G h r).Adj w x → (bfs G h r).Adj w y → x = y := by
  rintro x y ⟨-, ⟨-, rfl⟩ | ⟨hx, hpx⟩⟩ ⟨-, ⟨-, hpy⟩ | ⟨hy, hpy⟩⟩
  · exact hpy
  · exact absurd hpy (hnc y hy)
  · exact absurd hpx (hnc x hx)
  · exact absurd hpx (hnc x hx)

lemma bfs_unique_root (h : G.Connected) (r : α)
    (hone : ∀ u₁ u₂, u₁ ≠ r → par G h r u₁ = r → u₂ ≠ r → par G h r u₂ = r → u₁ = u₂) :
    ∀ x y, (bfs G h r).Adj r x → (bfs G h r).Adj r y → x = y := by
  rintro x y ⟨-, ⟨hr, -⟩ | ⟨hx, hpx⟩⟩ ⟨-, ⟨hr', -⟩ | ⟨hy, hpy⟩⟩
  · exact absurd rfl hr
  · exact absurd rfl hr
  · exact absurd rfl hr'
  · exact hone x y hx hpx hy hpy

lemma par_eq_root (h : G.Connected) (r u : α) (hu : u ≠ r) (hp : par G h r u = r) :
    G.dist r u = 1 := by
  have := (par_spec G h r u hu).2
  rw [hp, dist_self] at this
  omega

lemma even_par_iff (h : G.Connected) (r w : α) (hw : w ≠ r) :
    Even (G.dist r (par G h r w)) ↔ ¬ Even (G.dist r w) := by
  rw [← (par_spec G h r w hw).2, Nat.even_add_one, not_not]

end BFS

lemma unique_nbr_of_degree_one (G : SimpleGraph α) [DecidableRel G.Adj] (a : α)
    (ha : G.degree a = 1) : ∀ x y, G.Adj a x → G.Adj a y → x = y := by
  intro x y hx hy
  have hc : (G.neighborFinset a).card ≤ 1 := by rw [card_neighborFinset_eq_degree, ha]
  exact Finset.card_le_one.mp hc x ((mem_neighborFinset _ _ _).mpr hx) y
    ((mem_neighborFinset _ _ _).mpr hy)

/-- Edges inside a finset of `m` vertices number at most `m (m - 1) / 2`, so twice their number
is at most `m ^ 2`. -/
lemma two_mul_card_le_sq (G : SimpleGraph α) [DecidableRel G.Adj] (S : Finset α)
    (E : Finset (Sym2 α)) (hE : E ⊆ G.edgeFinset) (hS : ∀ e ∈ E, ∀ a ∈ e, a ∈ S) :
    (2 * E.card : ℝ) ≤ (S.card : ℝ) ^ 2 := by
  classical
  set D := S.image (fun a => s(a, a)) with hD
  have hEs : E ⊆ S.sym2 := fun e he => Finset.mem_sym2_iff.mpr (hS e he)
  have hDs : D ⊆ S.sym2 := by
    intro e he
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp he
    exact Finset.mem_sym2_iff.mpr (fun b hb => by
      rw [Sym2.mem_iff] at hb
      rcases hb with rfl | rfl <;> exact ha)
  have hdisj : Disjoint E D := by
    rw [Finset.disjoint_left]
    intro e he heD
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp heD
    have := hE he
    rw [mem_edgeFinset, mem_edgeSet] at this
    exact this.ne rfl
  have hDcard : D.card = S.card := by
    apply Finset.card_image_of_injective
    intro a b hab
    simpa using hab
  have hle : E.card + D.card ≤ S.sym2.card := by
    rw [← Finset.card_union_of_disjoint hdisj]
    exact Finset.card_le_card (Finset.union_subset hEs hDs)
  rw [Finset.card_sym2, Nat.choose_two_right] at hle
  have hev : 2 * ((S.card + 1) * (S.card + 1 - 1) / 2) = (S.card + 1) * S.card := by
    rw [Nat.add_sub_cancel]
    exact Nat.two_mul_div_two_of_even (by
      have := Nat.even_mul_succ_self S.card
      rwa [mul_comm] at this)
  have h2 : 2 * E.card + 2 * S.card ≤ (S.card + 1) * S.card := by omega
  have h3 : (2 * E.card : ℝ) + 2 * S.card ≤ (S.card + 1) * S.card := by exact_mod_cast h2
  nlinarith

/-- Unit 3140: WrittenOnTheWallII.GraphConjecture157.conjecture157 (Written on the Wall II - Conjecture 157). Prove exactly this statement; do not change it. -/
theorem proof (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected) :
    let R (v : α) := Finset.univ.filter fun w => (G.dist v w : ℕ∞) = G.radius
    let maxE := (Finset.univ.filter fun v => G.eccent v = G.radius).sup
      fun v => (internalEdges G (R v)).card
    ((pendantVertices G).card : ℝ) + Real.sqrt (2 * maxE) ≤ Ls G := by
  intro R maxE
  rcases subsingleton_or_nontrivial α with hsub | hnt
  · -- one vertex: no edges, no pendant vertices
    have hP : pendantVertices G = ∅ := by
      ext a
      simp only [pendantVertices, Finset.mem_filter, Finset.mem_univ, true_and,
        Finset.notMem_empty, iff_false]
      intro ha
      have : 0 < G.degree a := by omega
      rw [← card_neighborFinset_eq_degree] at this
      obtain ⟨x, hx⟩ := Finset.card_pos.mp this
      exact ((mem_neighborFinset _ _ _).mp hx).ne (Subsingleton.elim _ _)
    have hM : maxE = 0 := by
      apply Nat.eq_zero_of_le_zero
      apply Finset.sup_le
      intro v _
      apply Nat.le_zero.mpr
      apply Finset.card_eq_zero.mpr
      apply Finset.eq_empty_of_forall_notMem
      intro e he
      have he' := (Finset.mem_filter.mp he).1
      rw [mem_edgeFinset] at he'
      induction e using Sym2.ind with
      | _ a b => exact (G.ne_of_adj he') (Subsingleton.elim _ _)
    rw [hP, hM]
    simp only [Finset.card_empty, Nat.cast_zero, CharP.cast_eq_zero, mul_zero,
      Real.sqrt_zero, add_zero]
    unfold Ls
    apply Real.sSup_nonneg
    rintro _ ⟨T, -, rfl⟩
    positivity
  · classical
    obtain ⟨c, hc, hcM⟩ := Finset.exists_mem_eq_sup
      (Finset.univ.filter fun v => G.eccent v = G.radius)
      (by
        obtain ⟨u, hu⟩ := G.exists_eccent_eq_radius
        exact ⟨u, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu⟩⟩)
      (fun v => (internalEdges G (R v)).card)
    have hcen : G.eccent c = G.radius := (Finset.mem_filter.mp hc).2
    have hmaxE : maxE = (internalEdges G (R c)).card := hcM
    set P := pendantVertices G with hPdef
    have hPmem : ∀ a, a ∈ P ↔ G.degree a = 1 := by
      intro a; simp [hPdef, pendantVertices]
    -- distances from the centre are bounded by the radius
    have hcoe : ∀ w, (G.dist c w : ℕ∞) = G.edist c w := fun w =>
      (h.preconnected c w).coe_dist_eq_edist
    have hle : ∀ w, (G.dist c w : ℕ∞) ≤ G.radius := by
      intro w; rw [hcoe, ← hcen]; exact edist_le_eccent
    have hRmem : ∀ w, w ∈ R c ↔ (G.dist c w : ℕ∞) = G.radius := by
      intro w; simp [R]
    have hRne : ∀ w ∈ R c, w ≠ c := by
      intro w hw hwc
      subst hwc
      rw [hRmem, dist_self] at hw
      obtain ⟨y, hy⟩ := exists_ne w
      have := hle y
      rw [← hw] at this
      have h0 : G.dist w y = 0 := by exact_mod_cast (nonpos_iff_eq_zero.mp this)
      exact hy ((h.dist_eq_zero_iff).mp h0).symm
    have hRd : ∀ w ∈ R c, ∀ u, (G.dist c u) ≤ G.dist c w := by
      intro w hw u
      have := hle u
      rw [← (hRmem w).mp hw] at this
      exact_mod_cast this
    -- the leaves of the BFS tree at `c`
    have hF : ∀ w ∈ P ∪ R c, ∀ x y, (bfs G h c).Adj w x → (bfs G h c).Adj w y → x = y := by
      intro w hw x y hx hy
      rcases Finset.mem_union.mp hw with hwP | hwR
      · exact unique_nbr_of_degree_one G w ((hPmem w).mp hwP) x y
          (bfs_le G h c hx) (bfs_le G h c hy)
      · apply bfs_unique_of_no_child G h c w (hRne w hwR) _ x y hx hy
        intro u hu hpu
        have := (par_spec G h c u hu).2
        rw [hpu] at this
        have := hRd w hwR u
        omega
    have hL := card_le_Ls G (bfs G h c) (bfs_le G h c) (bfs_connected G h c) _ hF
    -- internal edges of `R c` avoid pendant vertices
    have hnotP : ∀ a b, G.Adj a b → a ∈ R c → b ∈ R c → a ∉ P := by
      intro a b hab ha hb haP
      have hac := hRne a ha
      obtain ⟨hpa, hpd⟩ := par_spec G h c a hac
      have hpb : par G h c a = b :=
        unique_nbr_of_degree_one G a ((hPmem a).mp haP) _ _ hpa hab
      rw [hpb] at hpd
      have e1 := (hRmem a).mp ha
      have e2 := (hRmem b).mp hb
      rw [← e2] at e1
      have : G.dist c a = G.dist c b := by exact_mod_cast e1
      omega
    have hS : ∀ e ∈ internalEdges G (R c), ∀ a ∈ e, a ∈ R c \ P := by
      intro e he
      obtain ⟨he1, he2⟩ := Finset.mem_filter.mp he
      rw [mem_edgeFinset] at he1
      induction e using Sym2.ind with
      | _ a b =>
        have ha : a ∈ R c := he2 (by simp)
        have hb : b ∈ R c := he2 (by simp)
        intro x hx
        rw [Sym2.mem_iff] at hx
        rcases hx with rfl | rfl
        · exact Finset.mem_sdiff.mpr ⟨ha, hnotP _ _ he1 ha hb⟩
        · exact Finset.mem_sdiff.mpr ⟨hb, hnotP _ _ he1.symm hb ha⟩
    have hE := two_mul_card_le_sq G (R c \ P) (internalEdges G (R c))
      (Finset.filter_subset _ _) hS
    have hsqrt : Real.sqrt (2 * maxE) ≤ (R c \ P).card := by
      rw [hmaxE]
      calc Real.sqrt (2 * ((internalEdges G (R c)).card : ℝ))
          ≤ Real.sqrt (((R c \ P).card : ℝ) ^ 2) := Real.sqrt_le_sqrt (by exact_mod_cast hE)
        _ = (R c \ P).card := Real.sqrt_sq (Nat.cast_nonneg _)
    have hunion : (P ∪ R c).card = P.card + (R c \ P).card := by
      rw [← Finset.card_union_of_disjoint Finset.disjoint_sdiff, Finset.union_sdiff_self_eq_union]
    have : ((P ∪ R c).card : ℝ) = P.card + (R c \ P).card := by exact_mod_cast hunion
    linarith

end Thsis.Unit3140
