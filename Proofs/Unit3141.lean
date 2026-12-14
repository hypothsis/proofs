import FormalConjectures.WrittenOnTheWallII.GraphConjecture169

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture169

namespace Thsis.Unit3141

variable {α : Type*} [Fintype α] [DecidableEq α] [Nontrivial α]

/-- Every vertex with at most one neighbour in a connected spanning subgraph `H ≤ G` is a leaf of
a spanning tree of `H`, so the number of such vertices bounds `Ls G` from below. -/
lemma card_le_Ls (G : SimpleGraph α) [DecidableRel G.Adj] (H : SimpleGraph α)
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

/-- The two leaf bounds from the breadth-first search tree at `r`. -/
lemma bounds (h : G.Connected) (r : α) :
    let E := Finset.univ.filter fun w => Even (G.dist r w)
    let O := Finset.univ.filter fun w => ¬ Even (G.dist r w)
    1 + (O.card : ℝ) - E.card ≤ G.Ls ∧ 1 + (E.card : ℝ) - O.card ≤ G.Ls := by
  classical
  intro E O
  have hrE : r ∈ E := by simp [E]
  have hOr : ∀ w ∈ O, w ≠ r := by
    intro w hw hwr
    subst hwr
    simp [O] at hw
  -- a neighbour of the root
  obtain ⟨x, hx⟩ : ∃ x, G.Adj r x := by
    have := h.preconnected.degree_pos_of_nontrivial r
    rw [← card_neighborFinset_eq_degree] at this
    obtain ⟨x, hx⟩ := Finset.card_pos.mp this
    exact ⟨x, (mem_neighborFinset _ _ _).mp hx⟩
  have hxr : x ≠ r := hx.ne.symm
  have hdx : G.dist r x = 1 := (dist_eq_one_iff_adj).mpr hx
  have hpx : par G h r x = r := by
    have := (par_spec G h r x hxr).2
    rw [hdx] at this
    have h0 : G.dist r (par G h r x) = 0 := by omega
    exact ((h.dist_eq_zero_iff).mp h0).symm
  have hxO : x ∈ O := by simp [O, hdx]
  have hrI : r ∈ O.image (par G h r) := Finset.mem_image.mpr ⟨x, hxO, hpx⟩
  have hEO : E.card + O.card = Fintype.card α := by
    simpa [E, O] using Finset.card_filter_add_card_filter_not
      (s := (Finset.univ : Finset α)) (fun w => Even (G.dist r w))
  have hEr : (E.erase r).card + 1 = E.card := Finset.card_erase_add_one hrE
  constructor
  · -- odd vertices that are nobody's parent are leaves
    set I := (E.erase r).image (par G h r)
    have hF : ∀ w ∈ O \ I, ∀ a b, (bfs G h r).Adj w a → (bfs G h r).Adj w b → a = b := by
      intro w hw
      obtain ⟨hwO, hwI⟩ := Finset.mem_sdiff.mp hw
      apply bfs_unique_of_no_child G h r w (hOr w hwO)
      intro u hu hpu
      apply hwI
      refine Finset.mem_image.mpr ⟨u, Finset.mem_erase.mpr ⟨hu, ?_⟩, hpu⟩
      have := even_par_iff G h r u hu
      rw [hpu] at this
      have hwodd : ¬ Even (G.dist r w) := by simpa [O] using hwO
      simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
      tauto
    have hL := card_le_Ls G (bfs G h r) (bfs_le G h r) (bfs_connected G h r) _ hF
    have h1 : O.card ≤ (O \ I).card + I.card := Finset.card_le_card_sdiff_add_card
    have h2 : I.card ≤ (E.erase r).card := Finset.card_image_le
    have h3 : (O.card : ℝ) + 1 ≤ (O \ I).card + E.card := by exact_mod_cast (by omega)
    linarith
  · set I := O.image (par G h r)
    have hnc : ∀ w ∈ E \ I, w ≠ r → ∀ u, u ≠ r → par G h r u ≠ w := by
      intro w hw hwr u hu hpu
      obtain ⟨hwE, hwI⟩ := Finset.mem_sdiff.mp hw
      apply hwI
      refine Finset.mem_image.mpr ⟨u, ?_, hpu⟩
      have := even_par_iff G h r u hu
      rw [hpu] at this
      have hweven : Even (G.dist r w) := by simpa [E] using hwE
      simp only [O, Finset.mem_filter, Finset.mem_univ, true_and]
      tauto
    have hrnot : ∀ w ∈ E \ I, w ≠ r := by
      intro w hw hwr
      subst hwr
      exact (Finset.mem_sdiff.mp hw).2 hrI
    have h1 : E.card ≤ (E \ I).card + I.card := Finset.card_le_card_sdiff_add_card
    by_cases hone : ∀ u₁ u₂, u₁ ≠ r → par G h r u₁ = r → u₂ ≠ r → par G h r u₂ = r → u₁ = u₂
    · -- the root has one child, so it is a leaf too
      have hF : ∀ w ∈ insert r (E \ I), ∀ a b, (bfs G h r).Adj w a → (bfs G h r).Adj w b →
          a = b := by
        intro w hw
        rcases Finset.mem_insert.mp hw with rfl | hw
        · exact bfs_unique_root G h w hone
        · exact bfs_unique_of_no_child G h r w (hrnot w hw) (hnc w hw (hrnot w hw))
      have hL := card_le_Ls G (bfs G h r) (bfs_le G h r) (bfs_connected G h r) _ hF
      have hc : (insert r (E \ I)).card = (E \ I).card + 1 :=
        Finset.card_insert_of_notMem (fun hm => hrnot r hm rfl)
      have h2 : I.card ≤ O.card := Finset.card_image_le
      have h3 : (E.card : ℝ) + 1 ≤ (insert r (E \ I)).card + O.card := by
        exact_mod_cast (by omega)
      linarith
    · push_neg at hone
      obtain ⟨c₁, c₂, hc₁, hp₁, hc₂, hp₂, hne⟩ := hone
      have hc₁O : c₁ ∈ O := by simp [O, par_eq_root G h r c₁ hc₁ hp₁]
      have hc₂O : c₂ ∈ O := by simp [O, par_eq_root G h r c₂ hc₂ hp₂]
      have hsub : I ⊆ (O.erase c₂).image (par G h r) := by
        intro y hy
        obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
        by_cases hzc : z = c₂
        · subst hzc
          exact Finset.mem_image.mpr ⟨c₁, Finset.mem_erase.mpr ⟨hne, hc₁O⟩, hp₁.trans hp₂.symm⟩
        · exact Finset.mem_image.mpr ⟨z, Finset.mem_erase.mpr ⟨hzc, hz⟩, rfl⟩
      have hF : ∀ w ∈ E \ I, ∀ a b, (bfs G h r).Adj w a → (bfs G h r).Adj w b → a = b :=
        fun w hw => bfs_unique_of_no_child G h r w (hrnot w hw) (hnc w hw (hrnot w hw))
      have hL := card_le_Ls G (bfs G h r) (bfs_le G h r) (bfs_connected G h r) _ hF
      have h2 : I.card ≤ (O.erase c₂).card :=
        (Finset.card_le_card hsub).trans Finset.card_image_le
      have h4 : (O.erase c₂).card + 1 = O.card := Finset.card_erase_add_one hc₂O
      have h3 : (E.card : ℝ) + 1 ≤ (E \ I).card + O.card := by exact_mod_cast (by omega)
      linarith

end BFS

/-- Unit 3141: WrittenOnTheWallII.GraphConjecture169.conjecture169 (Written on the Wall II - Conjecture 169). Prove exactly this statement; do not change it. -/
theorem proof (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected) :
    let maxDistEven := (Finset.univ.image (distEven G)).max' (by simp)
    let minDistEven := (Finset.univ.image (distEven G)).min' (by simp)
    1 + (maxDistEven : ℝ) - minDistEven ≤ Ls G := by
  intro maxDistEven minDistEven
  obtain ⟨u, -, hu⟩ := Finset.mem_image.mp
    (Finset.max'_mem (Finset.univ.image (distEven G)) (by simp))
  obtain ⟨w, -, hw⟩ := Finset.mem_image.mp
    (Finset.min'_mem (Finset.univ.image (distEven G)) (by simp))
  have hmax : maxDistEven = distEven G u := hu.symm
  have hmin : minDistEven = distEven G w := hw.symm
  obtain ⟨-, hu2⟩ := bounds G h u
  obtain ⟨hw1, -⟩ := bounds G h w
  have hEOu := Finset.card_filter_add_card_filter_not
      (s := (Finset.univ : Finset α)) (fun x => Even (G.dist u x))
  have hEOw := Finset.card_filter_add_card_filter_not
      (s := (Finset.univ : Finset α)) (fun x => Even (G.dist w x))
  have hu' : distEven G u = (Finset.univ.filter fun x => Even (G.dist u x)).card := rfl
  have hw' : distEven G w = (Finset.univ.filter fun x => Even (G.dist w x)).card := rfl
  rw [hmax, hmin, hu', hw']
  have c1 : ((Finset.univ.filter fun x => Even (G.dist u x)).card : ℝ) +
      (Finset.univ.filter fun x => ¬ Even (G.dist u x)).card = Fintype.card α := by
    exact_mod_cast hEOu
  have c2 : ((Finset.univ.filter fun x => Even (G.dist w x)).card : ℝ) +
      (Finset.univ.filter fun x => ¬ Even (G.dist w x)).card = Fintype.card α := by
    exact_mod_cast hEOw
  linarith

end Thsis.Unit3141
