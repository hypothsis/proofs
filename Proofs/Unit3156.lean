import FormalConjectures.WrittenOnTheWallII.GraphConjecture422c

/-!
# Unit 3156: `WrittenOnTheWallII.GraphConjecture422c.conjecture422c`

Refutes Written on the Wall II Conjecture 422c using Zixuan He's 162-vertex counterexample:
the complete join of two copies of `K_9` with 8 leaves attached to each clique vertex.
Every vertex has degree in `[82, 97]`, so `A = ∅`, `α(G[A]) = 0`, `Δ(G[Aᶜ]) ≤ 97`,
`RHS ≤ 64`, while `i(G) = 65`.
-/

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture422c

namespace Thsis.Unit3156

private abbrev V := Bool × Fin 9 × Option (Fin 8)

private lemma card_V : Fintype.card V = 162 := by
  simp [V]

private def adjRel (u v : V) : Prop :=
  u.1 ≠ v.1 ∨
  (u.1 = v.1 ∧
    ((u.2.2 = none ∧ v.2.2 = none ∧ u.2.1 ≠ v.2.1) ∨
     (u.2.1 = v.2.1 ∧
       ((u.2.2 = none ∧ v.2.2 ≠ none) ∨ (u.2.2 ≠ none ∧ v.2.2 = none)))))

private instance : DecidableRel adjRel := fun _ _ => inferInstanceAs (Decidable (_ ∨ _))

private def G : SimpleGraph V where
  Adj := adjRel
  symm := ⟨by
    rintro ⟨su, cu, ou⟩ ⟨sv, cv, ov⟩ h
    rcases h with hne | ⟨heq, hcl | ⟨hceq, h1 | h2⟩⟩
    · exact Or.inl hne.symm
    · exact Or.inr ⟨heq.symm, Or.inl ⟨hcl.2.1, hcl.1, hcl.2.2.symm⟩⟩
    · exact Or.inr ⟨heq.symm, Or.inr ⟨hceq.symm, Or.inr ⟨h1.2, h1.1⟩⟩⟩
    · exact Or.inr ⟨heq.symm, Or.inr ⟨hceq.symm, Or.inl ⟨h2.2, h2.1⟩⟩⟩⟩
  loopless := ⟨by
    rintro ⟨s, c, o⟩ h
    rcases h with hne | ⟨_, hcl | ⟨_, h1 | h2⟩⟩
    · exact hne rfl
    · exact hcl.2.2 rfl
    · exact h1.2 h1.1
    · exact h2.1 h2.2⟩

private instance : DecidableRel G.Adj := inferInstanceAs (DecidableRel adjRel)

private lemma G_connected : G.Connected := by
  refine ⟨fun u v => ?_⟩
  let r0 : V := (false, 0, none)
  let r1 : V := (true, 0, none)
  have hr01 : G.Adj r0 r1 := Or.inl (by decide)
  have reach_r0 : ∀ w : V, G.Reachable w r0 := by
    rintro ⟨s, c, o⟩
    cases s
    · exact (Adj.reachable (Or.inl (by decide : false ≠ true))).trans hr01.symm.reachable
    · exact Adj.reachable (Or.inl (by decide : true ≠ false))
  exact (reach_r0 u).trans (reach_r0 v).symm

private lemma card_side (b : Bool) :
    (Finset.univ.filter fun w : V => w.1 = b).card = 81 := by
  have heq : (Finset.univ.filter fun w : V => w.1 = b) =
      Finset.univ.image (fun p : Fin 9 × Option (Fin 8) => (b, p)) := by
    ext ⟨s, c, o⟩
    simp [eq_comm]
  rw [heq, Finset.card_image_of_injective]
  · simp
  · intro p₁ p₂ h
    exact (Prod.mk.inj h).2

private lemma degree_ge_82 (v : V) [DecidablePred (G.Adj v)] : 82 ≤ G.degree v := by
  rcases v with ⟨s, c, o⟩
  let opp := Finset.univ.filter fun w : V => w.1 = !s
  let extra : V := match o with
    | none => (s, c, some 0)
    | some _ => (s, c, none)
  have hextra_not_mem : extra ∉ opp := by
    simp only [opp, Finset.mem_filter, Finset.mem_univ, true_and]
    cases o <;> simp [extra]
  have hsub : insert extra opp ⊆ G.neighborFinset (s, c, o) := by
    intro w hw
    rw [mem_neighborFinset]
    rcases Finset.mem_insert.mp hw with rfl | hmem
    · cases o
      · exact Or.inr ⟨rfl, Or.inr ⟨rfl, Or.inl ⟨rfl, by simp⟩⟩⟩
      · exact Or.inr ⟨rfl, Or.inr ⟨rfl, Or.inr ⟨by simp, rfl⟩⟩⟩
    · have hw1 : w.1 = !s := (Finset.mem_filter.mp hmem).2
      exact Or.inl (by simp [hw1])
  have hcard : (insert extra opp).card = 82 := by
    rw [Finset.card_insert_of_notMem hextra_not_mem, card_side (!s)]
  calc 82 = (insert extra opp).card := hcard.symm
    _ ≤ (G.neighborFinset (s, c, o)).card := Finset.card_le_card hsub
    _ = G.degree (s, c, o) := rfl

private lemma degree_le_97 (v : V) [DecidablePred (G.Adj v)] : G.degree v ≤ 97 := by
  rcases v with ⟨s, c, o⟩
  let opp := Finset.univ.filter fun w : V => w.1 = !s
  let clq := (Finset.univ.erase c).image (fun c' : Fin 9 => (s, c', (none : Option (Fin 8))))
  let lvs := Finset.univ.image (fun l : Fin 8 => (s, c, some l))
  let one := ({(s, c, (none : Option (Fin 8)))} : Finset V)
  have hopp : opp.card = 81 := card_side (!s)
  have hclq : clq.card = 8 := by
    rw [Finset.card_image_of_injective]
    · simp
    · intro c₁ c₂ h; exact (Prod.mk.inj (Prod.mk.inj h).2).1
  have hlvs : lvs.card = 8 := by
    rw [Finset.card_image_of_injective]
    · simp
    · intro l₁ l₂ h; exact Option.some.inj (Prod.mk.inj (Prod.mk.inj h).2).2
  cases o with
  | none =>
    have hsub : G.neighborFinset (s, c, none) ⊆ opp ∪ (clq ∪ lvs) := by
      rintro ⟨sw, cw, ow⟩ hw
      rw [mem_neighborFinset] at hw
      rcases hw with hne | ⟨heq, hcl | ⟨hceq, h1 | h2⟩⟩
      · apply Finset.mem_union_left
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by cases s <;> cases sw <;> simp_all⟩
      · apply Finset.mem_union_right
        apply Finset.mem_union_left
        simp only at heq hcl
        refine Finset.mem_image.mpr ⟨cw, Finset.mem_erase.mpr ⟨hcl.2.2.symm, Finset.mem_univ _⟩, ?_⟩
        exact Prod.ext heq (Prod.ext rfl hcl.2.1.symm)
      · apply Finset.mem_union_right
        apply Finset.mem_union_right
        simp only at heq hceq h1
        cases ow with
        | none => exact absurd rfl h1.2
        | some l =>
          refine Finset.mem_image.mpr ⟨l, Finset.mem_univ _, ?_⟩
          exact Prod.ext heq (Prod.ext hceq rfl)
      · exact absurd rfl h2.1
    calc G.degree (s, c, none) = (G.neighborFinset (s, c, none)).card := rfl
      _ ≤ (opp ∪ (clq ∪ lvs)).card := Finset.card_le_card hsub
      _ ≤ opp.card + (clq ∪ lvs).card := Finset.card_union_le _ _
      _ ≤ opp.card + (clq.card + lvs.card) := Nat.add_le_add_left (Finset.card_union_le _ _) _
      _ = 97 := by omega
  | some l0 =>
    have hsub : G.neighborFinset (s, c, some l0) ⊆ opp ∪ one := by
      rintro ⟨sw, cw, ow⟩ hw
      rw [mem_neighborFinset] at hw
      rcases hw with hne | ⟨heq, hcl | ⟨hceq, h1 | h2⟩⟩
      · apply Finset.mem_union_left
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by cases s <;> cases sw <;> simp_all⟩
      · exact absurd hcl.1 (by simp)
      · exact absurd h1.1 (by simp)
      · apply Finset.mem_union_right
        simp only at heq hceq h2
        simp only [one, Finset.mem_singleton]
        exact Prod.ext heq.symm (Prod.ext hceq.symm h2.2)
    calc G.degree (s, c, some l0) = (G.neighborFinset (s, c, some l0)).card := rfl
      _ ≤ (opp ∪ one).card := Finset.card_le_card hsub
      _ ≤ opp.card + one.card := Finset.card_union_le _ _
      _ = 82 := by simp [one, hopp]
      _ ≤ 97 := by omega

private def D₀ : Finset V :=
  insert (false, (0 : Fin 9), none)
    (((Finset.univ.erase (0 : Fin 9)) ×ˢ (Finset.univ : Finset (Fin 8))).image
      (fun p => (false, p.1, some p.2)))

private lemma D₀_card : D₀.card = 65 := by
  have hnot : (false, (0 : Fin 9), none) ∉
      (((Finset.univ.erase (0 : Fin 9)) ×ˢ (Finset.univ : Finset (Fin 8))).image
        (fun p => (false, p.1, some p.2))) := by
    simp
  rw [D₀, Finset.card_insert_of_notMem hnot, Finset.card_image_of_injective]
  · simp
  · rintro ⟨c₁, l₁⟩ ⟨c₂, l₂⟩ h
    have h1 := (Prod.mk.inj h).2
    exact Prod.ext (Prod.mk.inj h1).1 (Option.some.inj (Prod.mk.inj h1).2)

private lemma D₀_isIndep : G.IsIndepSet (D₀ : Set V) := by
  intro u hu v hv _ hadj
  have hmem : ∀ w : V, w ∈ (D₀ : Set V) →
      w = (false, 0, none) ∨ ∃ c l, c ≠ 0 ∧ w = (false, c, some l) := by
    intro w hw
    simp only [Finset.mem_coe, D₀, Finset.mem_insert, Finset.mem_image, Finset.mem_product,
      Finset.mem_erase, Finset.mem_univ, and_true] at hw
    rcases hw with rfl | ⟨⟨c, l⟩, hc, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨c, l, hc, rfl⟩
  rcases hmem u hu with rfl | ⟨cu, lu, hcu, rfl⟩ <;>
    rcases hmem v hv with rfl | ⟨cv, lv, hcv, rfl⟩
  · exact G.loopless.irrefl _ hadj
  · rcases hadj with h | ⟨_, hcl | ⟨hceq, _⟩⟩
    · exact h rfl
    · exact absurd hcl.2.1 (by simp)
    · exact hcv hceq.symm
  · rcases hadj with h | ⟨_, hcl | ⟨hceq, _⟩⟩
    · exact h rfl
    · exact absurd hcl.1 (by simp)
    · exact hcu hceq
  · rcases hadj with h | ⟨_, hcl | ⟨_, h1 | h2⟩⟩
    · exact h rfl
    · exact absurd hcl.1 (by simp)
    · exact absurd h1.1 (by simp)
    · exact absurd h2.2 (by simp)

private lemma D₀_isDominating : G.IsDominating (D₀ : Set V) := by
  rintro ⟨s, c, o⟩
  have h0_mem : (false, (0 : Fin 9), none) ∈ (D₀ : Set V) := by
    simp [D₀]
  cases s with
  | true =>
    exact Or.inr ⟨(false, 0, none), h0_mem, Or.inl (by simp)⟩
  | false =>
    cases o with
    | none =>
      by_cases hc : c = 0
      · subst hc; exact Or.inl h0_mem
      · exact Or.inr ⟨(false, 0, none), h0_mem, Or.inr ⟨rfl, Or.inl ⟨rfl, rfl, hc⟩⟩⟩
    | some l =>
      by_cases hc : c = 0
      · subst hc
        exact Or.inr ⟨(false, 0, none), h0_mem, Or.inr ⟨rfl, Or.inr ⟨rfl, Or.inr ⟨by simp, rfl⟩⟩⟩⟩
      · left
        simp only [Finset.mem_coe, D₀, Finset.mem_insert, Finset.mem_image, Finset.mem_product,
          Finset.mem_erase, Finset.mem_univ, and_true]
        exact Or.inr ⟨(c, l), hc, rfl⟩

private lemma card_ge_65_of_indep_dom (D : Finset V)
    (hind : G.IsIndepSet (D : Set V)) (hdom : G.IsDominating (D : Set V)) : 65 ≤ D.card := by
  have hne : D.Nonempty := by
    rcases hdom (false, 0, none) with h | ⟨w, hw, _⟩
    · exact ⟨_, h⟩
    · exact ⟨w, hw⟩
  obtain ⟨⟨s, c0, o0⟩, hu0⟩ := hne
  have hside : ∀ w ∈ D, w.1 = s := by
    rintro ⟨sw, cw, ow⟩ hw
    by_contra hsw
    have hadj : G.Adj (s, c0, o0) (sw, cw, ow) := Or.inl (Ne.symm hsw)
    exact hind hu0 hw (fun h => hsw (congrArg Prod.fst h).symm) hadj
  let C : Finset (Fin 9) := Finset.univ.filter fun c => (s, c, (none : Option (Fin 8))) ∈ D
  have hC_le : C.card ≤ 1 := by
    refine Finset.card_le_one.mpr fun c₁ hc₁ c₂ hc₂ => ?_
    by_contra hne
    have h1 : (s, c₁, none) ∈ D := (Finset.mem_filter.mp hc₁).2
    have h2 : (s, c₂, none) ∈ D := (Finset.mem_filter.mp hc₂).2
    have hadj : G.Adj (s, c₁, none) (s, c₂, none) := Or.inr ⟨rfl, Or.inl ⟨rfl, rfl, hne⟩⟩
    exact hind h1 h2 (fun h => hne (Prod.mk.inj (Prod.mk.inj h).2).1) hadj
  have hleaf_mem : ∀ c : Fin 9, c ∉ C → ∀ l : Fin 8, (s, c, some l) ∈ D := by
    intro c hc l
    rcases hdom (s, c, some l) with h | ⟨w, hw, hadj⟩
    · exact h
    · exfalso
      have hw1 : w.1 = s := hside w hw
      rcases w with ⟨sw, cw, ow⟩
      simp only at hw1
      subst hw1
      rcases hadj with h | ⟨_, hcl | ⟨hceq, h1 | h2⟩⟩
      · exact h rfl
      · exact absurd hcl.1 (by simp)
      · exact absurd h1.1 (by simp)
      · have : cw = c ∧ ow = none := ⟨hceq.symm, h2.2⟩
        rw [this.1, this.2] at hw
        exact hc (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hw⟩)
  by_cases hC0 : C.card = 0
  · let L := (Finset.univ : Finset (Fin 9 × Fin 8)).image (fun p => (s, p.1, some p.2))
    have hL_sub : L ⊆ D := by
      intro w hw
      rcases Finset.mem_image.mp hw with ⟨⟨c, l⟩, _, rfl⟩
      exact hleaf_mem c (by simp [Finset.card_eq_zero.mp hC0]) l
    have hL_card : L.card = 72 := by
      rw [Finset.card_image_of_injective]
      · simp
      · rintro ⟨c₁, l₁⟩ ⟨c₂, l₂⟩ h
        have h1 := (Prod.mk.inj h).2
        exact Prod.ext (Prod.mk.inj h1).1 (Option.some.inj (Prod.mk.inj h1).2)
    calc 65 ≤ 72 := by decide
      _ = L.card := hL_card.symm
      _ ≤ D.card := Finset.card_le_card hL_sub
  · have hC1 : C.card = 1 := by omega
    obtain ⟨cStar, hcStar⟩ := Finset.card_eq_one.mp hC1
    have hcStar_mem : (s, cStar, none) ∈ D := by
      have : cStar ∈ C := by simp [hcStar]
      exact (Finset.mem_filter.mp this).2
    let L := ((Finset.univ.erase cStar) ×ˢ (Finset.univ : Finset (Fin 8))).image
      (fun p => (s, p.1, some p.2))
    have hnot : (s, cStar, (none : Option (Fin 8))) ∉ L := by simp [L]
    have hsub : insert (s, cStar, none) L ⊆ D := by
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | hLw
      · exact hcStar_mem
      · rcases Finset.mem_image.mp hLw with ⟨⟨c, l⟩, hcl, rfl⟩
        have hcne : c ≠ cStar := (Finset.mem_erase.mp (Finset.mem_product.mp hcl).1).1
        exact hleaf_mem c (by simp [hcStar, hcne]) l
    have hL_card : L.card = 64 := by
      rw [Finset.card_image_of_injective]
      · simp
      · rintro ⟨c₁, l₁⟩ ⟨c₂, l₂⟩ h
        have h1 := (Prod.mk.inj h).2
        exact Prod.ext (Prod.mk.inj h1).1 (Option.some.inj (Prod.mk.inj h1).2)
    calc 65 = (insert (s, cStar, none) L).card := by
          rw [Finset.card_insert_of_notMem hnot, hL_card]
      _ ≤ D.card := Finset.card_le_card hsub

private lemma indepDom_ge_65 : 65 ≤ G.indepDominationNumber := by
  unfold indepDominationNumber
  refine le_csInf ⟨65, D₀, ⟨D₀_isIndep, D₀_isDominating, D₀_card⟩⟩ ?_
  rintro n ⟨D, hD⟩
  exact hD.card_eq ▸ card_ge_65_of_indep_dom D hD.isIndep hD.isDominating

open scoped Classical in
/-- Unit 3156: WrittenOnTheWallII.GraphConjecture422c.conjecture422c (Written on the Wall II - Conjecture 422c). Prove exactly this statement; do not change it. -/
theorem proof :
    ¬ ∀ (α : Type) [Fintype α] [DecidableEq α] (G : SimpleGraph α) [DecidableRel G.Adj],
      G.Connected → 3 < Fintype.card α →
      let A := Finset.univ.filter fun v => 2 * G.degree v ≤ Fintype.card α
      G.indepDominationNumber ≤
        (G.induce (↑A : Set α)).indepNum + 2 * ((G.induce (↑Aᶜ : Set α)).maxDegree / 3) := by
  intro hall
  have h := hall V G G_connected (by rw [card_V]; decide)
  dsimp only at h
  set A : Finset V := Finset.univ.filter fun v => 2 * G.degree v ≤ Fintype.card V
  have hA_empty : A = ∅ := by
    ext v
    simp only [A, Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty, iff_false]
    have hdeg := degree_ge_82 v
    have hcard := card_V
    omega
  have hindep_zero : (G.induce (↑A : Set V)).indepNum = 0 := by
    rw [hA_empty]
    unfold SimpleGraph.indepNum
    refine csSup_eq_of_forall_le_of_forall_lt_exists_gt ⟨0, ∅, ⟨by simp, by simp⟩⟩ ?_
      (fun _ hw => by omega)
    · rintro n ⟨s, hs⟩
      have hempty : s = ∅ := by
        ext x
        exact absurd x.property (by simp)
      subst hempty
      simpa using hs.card_eq.symm.le
  have hmaxdeg_le : (G.induce (↑Aᶜ : Set V)).maxDegree ≤ 97 := by
    refine SimpleGraph.maxDegree_le_of_forall_degree_le _ 97 fun x => ?_
    have hdeg_le : (G.induce (↑Aᶜ : Set V)).degree x ≤ G.degree x.1 := by
      rw [SimpleGraph.degree, SimpleGraph.degree]
      refine Finset.card_le_card_of_injOn Subtype.val ?_ (fun _ _ _ _ h => Subtype.ext h)
      intro y hy
      rw [Finset.mem_coe, SimpleGraph.mem_neighborFinset] at hy ⊢
      exact hy
    exact hdeg_le.trans (degree_le_97 x.1)
  have h65 : 65 ≤ G.indepDominationNumber := indepDom_ge_65
  omega

end Thsis.Unit3156
