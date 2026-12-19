import FormalConjectures.Wikipedia.SeymourSecondNeighborhoodConjecture

/-!
# Unit 3127: `SeymourSecondNeighborhoodConjecture.seymour_second_neighborhood_conjecture.variants.tournament`

Proves Dean's conjecture (every finite tournament has a vertex `v` with `|N⁺(v)| ≤ |N⁺⁺(v)|`)
via the Havet–Thomassé (2000) median-order proof.
-/

open Finset
open SeymourSecondNeighborhoodConjecture

namespace Thsis.Unit3127

variable {V : Type*} [Fintype V] [DecidableEq V]

private def forwardArcs {n : ℕ} (T : Digraph (Fin n)) [DecidableRel T.Adj]
    (σ : Equiv.Perm (Fin n)) : ℕ :=
  ((univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ T.Adj (σ p.1) (σ p.2)).card

private def IsMedianOrder {n : ℕ} (T : Digraph (Fin n)) [DecidableRel T.Adj] : Prop :=
  ∀ σ : Equiv.Perm (Fin n), forwardArcs T σ ≤ forwardArcs T 1

private def subDigraph {n : ℕ} (T : Digraph (Fin n)) (a m : ℕ) (h : a + m ≤ n) :
    Digraph (Fin m) where
  Adj i j := T.Adj ⟨a + i.val, by omega⟩ ⟨a + j.val, by omega⟩

private instance {n : ℕ} (T : Digraph (Fin n)) [DecidableRel T.Adj]
    (a m : ℕ) (h : a + m ≤ n) : DecidableRel (subDigraph T a m h).Adj :=
  fun i j => inferInstanceAs (Decidable (T.Adj ⟨a + i.val, by omega⟩ ⟨a + j.val, by omega⟩))

private lemma isTournament_subDigraph {n : ℕ} (T : Digraph (Fin n)) (hT : T.IsTournament)
    (a m : ℕ) (h : a + m ≤ n) : (subDigraph T a m h).IsTournament := by
  refine ⟨fun i => hT.1 ⟨a + i.val, by omega⟩, fun i j hij => ?_⟩
  have hne : (⟨a + i.val, by omega⟩ : Fin n) ≠ ⟨a + j.val, by omega⟩ := by
    intro heq
    apply hij
    apply Fin.ext
    have hval := congrArg Fin.val heq
    dsimp only at hval
    omega
  exact hT.2 _ _ hne

private def extendPerm {n : ℕ} (a m : ℕ) (h : a + m ≤ n) (τ : Equiv.Perm (Fin m)) :
    Equiv.Perm (Fin n) where
  toFun x :=
    if hx : a ≤ x.val ∧ x.val < a + m then
      ⟨a + (τ ⟨x.val - a, by omega⟩).val, by omega⟩
    else x
  invFun x :=
    if hx : a ≤ x.val ∧ x.val < a + m then
      ⟨a + (τ.symm ⟨x.val - a, by omega⟩).val, by omega⟩
    else x
  left_inv x := by
    dsimp only
    by_cases hx : a ≤ x.val ∧ x.val < a + m
    · rw [dif_pos hx]
      have hlt := (τ ⟨x.val - a, by omega⟩).isLt
      have hmem : a ≤ a + (τ ⟨x.val - a, by omega⟩).val ∧
          a + (τ ⟨x.val - a, by omega⟩).val < a + m := by omega
      rw [dif_pos hmem]
      apply Fin.ext
      dsimp only
      have hsub : (⟨a + (τ ⟨x.val - a, by omega⟩).val - a, by omega⟩ : Fin m) =
          τ ⟨x.val - a, by omega⟩ := Fin.ext (by dsimp only; omega)
      rw [hsub, τ.symm_apply_apply]
      dsimp only; omega
    · rw [dif_neg hx, dif_neg hx]
  right_inv x := by
    dsimp only
    by_cases hx : a ≤ x.val ∧ x.val < a + m
    · rw [dif_pos hx]
      have hlt := (τ.symm ⟨x.val - a, by omega⟩).isLt
      have hmem : a ≤ a + (τ.symm ⟨x.val - a, by omega⟩).val ∧
          a + (τ.symm ⟨x.val - a, by omega⟩).val < a + m := by omega
      rw [dif_pos hmem]
      apply Fin.ext
      dsimp only
      have hsub : (⟨a + (τ.symm ⟨x.val - a, by omega⟩).val - a, by omega⟩ : Fin m) =
          τ.symm ⟨x.val - a, by omega⟩ := Fin.ext (by dsimp only; omega)
      rw [hsub, τ.apply_symm_apply]
      dsimp only; omega
    · rw [dif_neg hx, dif_neg hx]

private lemma extendPerm_mem_iff {n : ℕ} (a m : ℕ) (h : a + m ≤ n) (τ : Equiv.Perm (Fin m))
    (x : Fin n) :
    (a ≤ (extendPerm a m h τ x).val ∧ (extendPerm a m h τ x).val < a + m) ↔
      (a ≤ x.val ∧ x.val < a + m) := by
  dsimp only [extendPerm, Equiv.coe_fn_mk]
  by_cases hx : a ≤ x.val ∧ x.val < a + m
  · have hlt := (τ ⟨x.val - a, by omega⟩).isLt
    rw [dif_pos hx]
    dsimp only
    constructor <;> intro _ <;> omega
  · rw [dif_neg hx]

private lemma extendPerm_of_not_mem {n : ℕ} (a m : ℕ) (h : a + m ≤ n) (τ : Equiv.Perm (Fin m))
    (x : Fin n) (hx : ¬ (a ≤ x.val ∧ x.val < a + m)) :
    extendPerm a m h τ x = x := by
  dsimp only [extendPerm, Equiv.coe_fn_mk]
  exact dif_neg hx

private lemma extendPerm_of_mem {n : ℕ} (a m : ℕ) (h : a + m ≤ n) (τ : Equiv.Perm (Fin m))
    (x : Fin n) (hx : a ≤ x.val ∧ x.val < a + m) :
    extendPerm a m h τ x = ⟨a + (τ ⟨x.val - a, by omega⟩).val, by omega⟩ := by
  dsimp only [extendPerm, Equiv.coe_fn_mk]
  exact dif_pos hx

private lemma isMedianOrder_interval {n : ℕ} (T : Digraph (Fin n)) [DecidableRel T.Adj]
    (hmed : IsMedianOrder T) (a m : ℕ) (h : a + m ≤ n) :
    IsMedianOrder (subDigraph T a m h) := by
  intro τ
  let σ := extendPerm a m h τ
  have hle : forwardArcs T σ ≤ forwardArcs T 1 := hmed σ
  let inBox : Fin n → Prop := fun x => a ≤ x.val ∧ x.val < a + m
  let S (ρ : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
    univ.filter fun p => p.1 < p.2 ∧ T.Adj (ρ p.1) (ρ p.2)
  let Sin (ρ : Equiv.Perm (Fin n)) := (S ρ).filter fun p => inBox p.1 ∧ inBox p.2
  let Sout (ρ : Equiv.Perm (Fin n)) := (S ρ).filter fun p => ¬ (inBox p.1 ∧ inBox p.2)
  have hsplit : ∀ ρ, (S ρ).card = (Sin ρ).card + (Sout ρ).card := fun ρ => by
    have := Finset.card_filter_add_card_filter_not
      (s := S ρ) (p := fun p => inBox p.1 ∧ inBox p.2)
    exact this.symm
  have hSin_eq : ∀ (ρ : Equiv.Perm (Fin m)),
      (Sin (extendPerm a m h ρ)).card = forwardArcs (subDigraph T a m h) ρ := by
    intro ρ
    unfold forwardArcs
    refine Finset.card_bij
      (fun p hp => (⟨p.1.val - a, by
        have h1 := ((Finset.mem_filter.mp hp).2).1; dsimp [inBox] at h1; omega⟩,
        ⟨p.2.val - a, by
        have h2 := ((Finset.mem_filter.mp hp).2).2; dsimp [inBox] at h2; omega⟩))
      ?_ ?_ ?_
    · intro p hp
      obtain ⟨hSp, hin1, hin2⟩ := Finset.mem_filter.mp hp
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hSp).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩
      · show p.1.val - a < p.2.val - a
        have : p.1.val < p.2.val := hlt
        dsimp [inBox] at hin1 hin2
        omega
      · show T.Adj ⟨a + (ρ ⟨p.1.val - a, by dsimp [inBox] at hin1; omega⟩).val, by omega⟩
          ⟨a + (ρ ⟨p.2.val - a, by dsimp [inBox] at hin2; omega⟩).val, by omega⟩
        have he1 := extendPerm_of_mem a m h ρ p.1 hin1
        have he2 := extendPerm_of_mem a m h ρ p.2 hin2
        rw [← he1, ← he2]
        exact hadj
    · intro p₁ hp₁ p₂ hp₂ heq
      obtain ⟨_, hin11, hin12⟩ := Finset.mem_filter.mp hp₁
      obtain ⟨_, hin21, hin22⟩ := Finset.mem_filter.mp hp₂
      dsimp [inBox] at hin11 hin12 hin21 hin22
      have h1 := congrArg (fun q : Fin m × Fin m => q.1.val) heq
      have h2 := congrArg (fun q : Fin m × Fin m => q.2.val) heq
      dsimp only at h1 h2
      exact Prod.ext (Fin.ext (by omega)) (Fin.ext (by omega))
    · intro q hq
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hq).2
      let p : Fin n × Fin n := (⟨a + q.1.val, by omega⟩, ⟨a + q.2.val, by omega⟩)
      have hin1 : inBox p.1 := ⟨by dsimp [p]; omega, by dsimp [p]; omega⟩
      have hin2 : inBox p.2 := ⟨by dsimp [p]; omega, by dsimp [p]; omega⟩
      have hp_mem : p ∈ Sin (extendPerm a m h ρ) := by
        refine Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_, ?_⟩, hin1, hin2⟩
        · show a + q.1.val < a + q.2.val
          have : q.1.val < q.2.val := hlt
          omega
        · have he1 := extendPerm_of_mem a m h ρ p.1 hin1
          have he2 := extendPerm_of_mem a m h ρ p.2 hin2
          rw [he1, he2]
          have hq1 : (⟨p.1.val - a, by dsimp [inBox] at hin1; omega⟩ : Fin m) = q.1 :=
            Fin.ext (by dsimp [p]; omega)
          have hq2 : (⟨p.2.val - a, by dsimp [inBox] at hin2; omega⟩ : Fin m) = q.2 :=
            Fin.ext (by dsimp [p]; omega)
          simpa only [hq1, hq2, subDigraph] using hadj
      refine ⟨p, hp_mem, Prod.ext (Fin.ext ?_) (Fin.ext ?_)⟩ <;> dsimp [p] <;> omega
  have hExt_one : extendPerm a m h 1 = 1 := by
    apply Equiv.ext; intro x
    by_cases hx : a ≤ x.val ∧ x.val < a + m
    · rw [extendPerm_of_mem a m h 1 x hx]
      apply Fin.ext; dsimp only [Equiv.Perm.coe_one, id_eq]; omega
    · rw [extendPerm_of_not_mem a m h 1 x hx]; rfl
  have hSout_eq : (Sout σ).card = (Sout 1).card := by
    refine Finset.card_bij (fun p _ => (σ p.1, σ p.2)) ?_ ?_ ?_
    · intro p hp
      obtain ⟨hSp, hnot⟩ := Finset.mem_filter.mp hp
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hSp).2
      have h1_iff := extendPerm_mem_iff a m h τ p.1
      have h2_iff := extendPerm_mem_iff a m h τ p.2
      have hlt' : σ p.1 < σ p.2 := by
        show (σ p.1).val < (σ p.2).val
        have hlv : p.1.val < p.2.val := hlt
        by_cases h1 : inBox p.1
        · have h2 : ¬ inBox p.2 := fun h2 => hnot ⟨h1, h2⟩
          have hs1 : inBox (σ p.1) := h1_iff.mpr h1
          have hs2 : σ p.2 = p.2 := extendPerm_of_not_mem a m h τ p.2 h2
          dsimp [inBox] at h1 h2 hs1
          rw [hs2]; omega
        · by_cases h2 : inBox p.2
          · have hs1 : σ p.1 = p.1 := extendPerm_of_not_mem a m h τ p.1 h1
            have hs2 : inBox (σ p.2) := h2_iff.mpr h2
            dsimp [inBox] at h1 h2 hs2
            rw [hs1]; omega
          · have hs1 : σ p.1 = p.1 := extendPerm_of_not_mem a m h τ p.1 h1
            have hs2 : σ p.2 = p.2 := extendPerm_of_not_mem a m h τ p.2 h2
            rw [hs1, hs2]; exact hlv
      refine Finset.mem_filter.mpr
        ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt', by simpa using hadj⟩, ?_⟩
      rintro ⟨hs1, hs2⟩
      exact hnot ⟨h1_iff.mp hs1, h2_iff.mp hs2⟩
    · intro p₁ _ p₂ _ heq
      exact Prod.ext (σ.injective (Prod.mk.inj heq).1) (σ.injective (Prod.mk.inj heq).2)
    · intro q hq
      obtain ⟨hSq, hnot⟩ := Finset.mem_filter.mp hq
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hSq).2
      let p : Fin n × Fin n := (σ.symm q.1, σ.symm q.2)
      have h1_iff := extendPerm_mem_iff a m h τ p.1
      have h2_iff := extendPerm_mem_iff a m h τ p.2
      have h1_eq : σ p.1 = q.1 := σ.apply_symm_apply q.1
      have h2_eq : σ p.2 = q.2 := σ.apply_symm_apply q.2
      have hnot_p : ¬ (inBox p.1 ∧ inBox p.2) := by
        rintro ⟨hp1, hp2⟩
        exact hnot ⟨h1_eq ▸ h1_iff.mpr hp1, h2_eq ▸ h2_iff.mpr hp2⟩
      have hlt_p : p.1 < p.2 := by
        show p.1.val < p.2.val
        have hlv : q.1.val < q.2.val := hlt
        by_cases h1 : inBox q.1
        · have h2 : ¬ inBox q.2 := fun h2 => hnot ⟨h1, h2⟩
          have hp1 : inBox p.1 := h1_iff.mp (h1_eq ▸ h1)
          have hp2_eq : p.2 = q.2 := by
            apply σ.injective
            rw [h2_eq]
            exact (extendPerm_of_not_mem a m h τ q.2 h2).symm
          dsimp [inBox] at h1 h2 hp1
          rw [hp2_eq]; omega
        · by_cases h2 : inBox q.2
          · have hp1_eq : p.1 = q.1 := by
              apply σ.injective
              rw [h1_eq]
              exact (extendPerm_of_not_mem a m h τ q.1 h1).symm
            have hp2 : inBox p.2 := h2_iff.mp (h2_eq ▸ h2)
            dsimp [inBox] at h1 h2 hp2
            rw [hp1_eq]; omega
          · have hp1_eq : p.1 = q.1 := by
              apply σ.injective
              rw [h1_eq]
              exact (extendPerm_of_not_mem a m h τ q.1 h1).symm
            have hp2_eq : p.2 = q.2 := by
              apply σ.injective
              rw [h2_eq]
              exact (extendPerm_of_not_mem a m h τ q.2 h2).symm
            rw [hp1_eq, hp2_eq]; exact hlv
      have hp_mem : p ∈ Sout σ :=
        Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt_p, by rw [h1_eq, h2_eq]; exact hadj⟩,
           hnot_p⟩
      exact ⟨p, hp_mem, Prod.ext h1_eq h2_eq⟩
  have h1 := hsplit σ
  have h2 := hsplit 1
  have hin_τ : (Sin σ).card = forwardArcs (subDigraph T a m h) τ := hSin_eq τ
  have hin_1 := hSin_eq 1
  rw [hExt_one] at hin_1
  change (S σ).card ≤ (S 1).card at hle
  omega

private def rotLastToFront {n : ℕ} (hn : 0 < n) : Equiv.Perm (Fin n) where
  toFun i :=
    if i.val = 0 then ⟨n - 1, by omega⟩ else ⟨i.val - 1, by have := i.isLt; omega⟩
  invFun i :=
    if h : i.val = n - 1 then ⟨0, hn⟩ else ⟨i.val + 1, by omega⟩
  left_inv i := by
    apply Fin.ext
    dsimp only
    by_cases h0 : i.val = 0
    · simp [h0]
    · have hne : i.val - 1 ≠ n - 1 := by have := i.isLt; omega
      simp only [h0, hne, ↓reduceIte, ↓reduceDIte]
      omega
  right_inv i := by
    apply Fin.ext
    dsimp only
    by_cases hlast : i.val = n - 1
    · simp [hlast]
    · have hne : i.val + 1 ≠ 0 := by omega
      simp only [hlast, hne, ↓reduceIte, ↓reduceDIte]
      omega

private lemma feedback_last {n : ℕ} (hn : 0 < n) (T : Digraph (Fin n)) [DecidableRel T.Adj]
    (hT : T.IsTournament) (hmed : IsMedianOrder T) :
    (outNeighbors T ⟨n - 1, by omega⟩).card ≤
      (univ.filter fun u : Fin n => T.Adj u ⟨n - 1, by omega⟩).card := by
  let last : Fin n := ⟨n - 1, by omega⟩
  let rot := rotLastToFront hn
  have hle : forwardArcs T rot ≤ forwardArcs T 1 := hmed rot
  let S1 := (univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ T.Adj p.1 p.2
  let S1_mid := S1.filter fun p => p.2 ≠ last
  let S1_end := S1.filter fun p => p.2 = last
  let Sr := (univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ T.Adj (rot p.1) (rot p.2)
  let Sr_mid := Sr.filter fun p => p.1.val ≠ 0
  let Sr_beg := Sr.filter fun p => p.1.val = 0
  have hsp1 : S1.card = S1_mid.card + S1_end.card := by
    have := Finset.card_filter_add_card_filter_not (s := S1) (p := fun p => p.2 ≠ last)
    simpa [S1_mid, S1_end] using this.symm
  have hspr : Sr.card = Sr_mid.card + Sr_beg.card := by
    have := Finset.card_filter_add_card_filter_not (s := Sr) (p := fun p => p.1.val ≠ 0)
    simpa [Sr_mid, Sr_beg] using this.symm
  have hmid : Sr_mid.card = S1_mid.card := by
    refine Finset.card_bij (fun p _ => (rot p.1, rot p.2)) ?_ ?_ ?_
    · intro p hp
      obtain ⟨hSp, hne0⟩ := Finset.mem_filter.mp hp
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hSp).2
      have hne1 : p.2.val ≠ 0 := by
        have : p.1.val < p.2.val := hlt; omega
      have hlt' : rot p.1 < rot p.2 := by
        show (rot p.1).val < (rot p.2).val
        simp only [rot, rotLastToFront, Equiv.coe_fn_mk, hne0, hne1, ↓reduceIte]
        have : p.1.val < p.2.val := hlt; omega
      have hne_last : rot p.2 ≠ last := by
        intro heq
        have hv := congrArg Fin.val heq
        simp only [rot, rotLastToFront, Equiv.coe_fn_mk, hne1, ↓reduceIte, last] at hv
        omega
      exact Finset.mem_filter.mpr
        ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt', hadj⟩, hne_last⟩
    · intro p₁ _ p₂ _ heq
      exact Prod.ext (rot.injective (Prod.mk.inj heq).1) (rot.injective (Prod.mk.inj heq).2)
    · intro q hq
      obtain ⟨hSq, hne_last⟩ := Finset.mem_filter.mp hq
      obtain ⟨hlt, hadj⟩ := (Finset.mem_filter.mp hSq).2
      have hq2 : q.2.val ≠ n - 1 := fun hv => hne_last (Fin.ext hv)
      have hq1 : q.1.val ≠ n - 1 := by
        have : q.1.val < q.2.val := hlt; omega
      let p : Fin n × Fin n := (⟨q.1.val + 1, by omega⟩, ⟨q.2.val + 1, by omega⟩)
      have hp1 : rot p.1 = q.1 := Fin.ext (by simp [rot, rotLastToFront, p])
      have hp2 : rot p.2 = q.2 := Fin.ext (by simp [rot, rotLastToFront, p])
      have hlt_p : p.1 < p.2 := by
        show q.1.val + 1 < q.2.val + 1
        have : q.1.val < q.2.val := hlt; omega
      have hp_mem : p ∈ Sr_mid :=
        Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt_p, by rw [hp1, hp2]; exact hadj⟩,
           by simp [p]⟩
      exact ⟨p, hp_mem, Prod.ext hp1 hp2⟩
  have hbeg : Sr_beg.card = (outNeighbors T last).card := by
    refine Finset.card_bij (fun p _ => rot p.2) ?_ ?_ ?_
    · intro p hp
      obtain ⟨hSp, h0⟩ := Finset.mem_filter.mp hp
      obtain ⟨_, hadj⟩ := (Finset.mem_filter.mp hSp).2
      have hr1 : rot p.1 = last := Fin.ext (by simp [rot, rotLastToFront, h0, last])
      rw [hr1] at hadj
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hadj⟩
    · intro p₁ hp₁ p₂ hp₂ heq
      have h01 := (Finset.mem_filter.mp hp₁).2
      have h02 := (Finset.mem_filter.mp hp₂).2
      exact Prod.ext (Fin.ext (by omega)) (rot.injective heq)
    · intro w hw
      have hadj : T.Adj last w := (Finset.mem_filter.mp hw).2
      have hw_ne : w ≠ last := fun heq => hT.1 last (heq ▸ hadj)
      have hw_ne_val : w.val ≠ n - 1 := fun hv => hw_ne (Fin.ext hv)
      let p : Fin n × Fin n := (⟨0, hn⟩, ⟨w.val + 1, by omega⟩)
      have hr1 : rot p.1 = last := Fin.ext (by simp [rot, rotLastToFront, p, last])
      have hr2 : rot p.2 = w := Fin.ext (by simp [rot, rotLastToFront, p])
      have hlt_p : p.1 < p.2 := by show 0 < w.val + 1; omega
      have hp_mem : p ∈ Sr_beg :=
        Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt_p, by rw [hr1, hr2]; exact hadj⟩, rfl⟩
      exact ⟨p, hp_mem, hr2⟩
  have hend : S1_end.card = (univ.filter fun u : Fin n => T.Adj u last).card := by
    refine Finset.card_bij (fun p _ => p.1) ?_ ?_ ?_
    · intro p hp
      obtain ⟨hSp, hlast⟩ := Finset.mem_filter.mp hp
      obtain ⟨_, hadj⟩ := (Finset.mem_filter.mp hSp).2
      rw [hlast] at hadj
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hadj⟩
    · intro p₁ hp₁ p₂ hp₂ heq
      exact Prod.ext heq ((Finset.mem_filter.mp hp₁).2.trans (Finset.mem_filter.mp hp₂).2.symm)
    · intro u hu
      have hadj : T.Adj u last := (Finset.mem_filter.mp hu).2
      have hu_ne : u ≠ last := fun heq => hT.1 last (heq ▸ hadj)
      have hu_lt : u < last := by
        show u.val < n - 1
        have : u.val ≠ n - 1 := fun hv => hu_ne (Fin.ext hv)
        omega
      exact ⟨(u, last), Finset.mem_filter.mpr
        ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu_lt, hadj⟩, rfl⟩, rfl⟩
  change Sr.card ≤ S1.card at hle
  change (outNeighbors T last).card ≤ (univ.filter fun u : Fin n => T.Adj u last).card
  omega

private lemma mem_secondOutNeighbors_iff {α : Type*} [Fintype α] [DecidableEq α]
    (T : Digraph α) [DecidableRel T.Adj] (v w : α) :
    w ∈ secondOutNeighbors T v ↔ w ≠ v ∧ ¬ T.Adj v w ∧ ∃ u, T.Adj v u ∧ T.Adj u w := by
  simp [secondOutNeighbors]

private lemma seymour_median_last :
    ∀ (n : ℕ) (hn : 0 < n) (T : Digraph (Fin n)) [DecidableRel T.Adj],
      T.IsTournament → IsMedianOrder T →
      (outNeighbors T ⟨n - 1, by omega⟩).card ≤ (secondOutNeighbors T ⟨n - 1, by omega⟩).card := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn T _ hT hmed
    let last : Fin n := ⟨n - 1, by omega⟩
    let A := outNeighbors T last
    let B := secondOutNeighbors T last
    let G := univ.filter fun w : Fin n => T.Adj w last ∧ w ∉ B
    by_cases hGne : G.Nonempty
    · let k : Fin n := G.min' hGne
      have hkG : k ∈ G := Finset.min'_mem G hGne
      have hk_adj : T.Adj k last := (Finset.mem_filter.mp hkG).2.1
      have hk_notB : k ∉ B := (Finset.mem_filter.mp hkG).2.2
      have hk_ne_last : k ≠ last := fun heq => hT.1 last (heq ▸ hk_adj)
      have hk_lt_last : k.val < n - 1 := by
        have : k.val ≠ n - 1 := fun hv => hk_ne_last (Fin.ext hv)
        omega
      have hk_min : ∀ i : Fin n, i < k → i ∉ G := fun i hi hmem =>
        not_lt_of_ge (Finset.min'_le G i hmem) hi
      have hk_notA : k ∉ A := by
        intro hkA
        have hlk : T.Adj last k := (Finset.mem_filter.mp hkA).2
        exact (hT.2 last k hk_ne_last.symm).mp hlk hk_adj
      -- Prefix sub-tournament on 0..k
      have h1_le : 0 + (k.val + 1) ≤ n := by omega
      have h1_lt : k.val + 1 < n := by omega
      let T₁ := subDigraph T 0 (k.val + 1) h1_le
      have h1_pos : 0 < k.val + 1 := Nat.succ_pos _
      let k₁ : Fin (k.val + 1) := ⟨k.val, by omega⟩
      have hT₁ : (outNeighbors T₁ k₁).card ≤ (secondOutNeighbors T₁ k₁).card := by
        have hk1_eq : k₁ = ⟨k.val + 1 - 1, by omega⟩ := Fin.ext (by dsimp [k₁])
        rw [hk1_eq]
        exact ih (k.val + 1) h1_lt h1_pos T₁ (isTournament_subDigraph T hT 0 (k.val + 1) h1_le)
          (isMedianOrder_interval T hmed 0 (k.val + 1) h1_le)
      have hA1 : (A.filter (· < k)).card ≤ (outNeighbors T₁ k₁).card := by
        refine Finset.card_le_card_of_injOn
          (fun i => if hi : i.val < k.val + 1 then ⟨i.val, hi⟩ else ⟨0, h1_pos⟩) ?_ ?_
        · intro i hi
          obtain ⟨hiA, hilt⟩ := Finset.mem_filter.mp hi
          have hlt_v : i.val < k.val + 1 := by
            have : i.val < k.val := hilt; omega
          have hli : T.Adj last i := (Finset.mem_filter.mp hiA).2
          have hne_ik : i ≠ k := ne_of_lt hilt
          have hnot_ik : ¬ T.Adj i k := by
            intro hik
            apply hk_notB
            refine (mem_secondOutNeighbors_iff T last k).mpr ⟨hk_ne_last, ?_, i, hli, hik⟩
            exact fun hlk => (hT.2 last k hk_ne_last.symm).mp hlk hk_adj
          have hki : T.Adj k i := (hT.2 k i hne_ik.symm).mpr hnot_ik
          simp only [hlt_v, ↓reduceDIte]
          refine Finset.mem_coe.mpr (Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩)
          show T.Adj ⟨0 + k₁.val, by omega⟩ ⟨0 + i.val, by omega⟩
          simpa [k₁] using hki
        · intro i₁ hi₁ i₂ hi₂ heq
          have h1 : i₁.val < k.val + 1 := by
            have : i₁.val < k.val := (Finset.mem_filter.mp hi₁).2; omega
          have h2 : i₂.val < k.val + 1 := by
            have : i₂.val < k.val := (Finset.mem_filter.mp hi₂).2; omega
          simp only [h1, h2, ↓reduceDIte] at heq
          have hv := congrArg (Fin.val : Fin (k.val + 1) → ℕ) heq
          exact Fin.ext hv
      have hB1 : (secondOutNeighbors T₁ k₁).card ≤ (B.filter (· < k)).card := by
        refine Finset.card_le_card_of_injOn (fun j => ⟨0 + j.val, by omega⟩) ?_ ?_
        · intro j hj
          obtain ⟨hne, hnotadj, _, _, _⟩ := (mem_secondOutNeighbors_iff T₁ k₁ j).mp hj
          let j' : Fin n := ⟨0 + j.val, by omega⟩
          have hj_lt : j' < k := by
            show 0 + j.val < k.val
            have hj_ne : j.val ≠ k.val := fun hv => hne (Fin.ext hv)
            omega
          have hj_ne_last : j' ≠ last := by
            intro heq
            have hv := congrArg Fin.val heq
            dsimp [j', last] at hv; omega
          have hnot_kj : ¬ T.Adj k j' := by
            intro hkj
            apply hnotadj
            show T.Adj ⟨0 + k₁.val, by omega⟩ ⟨0 + j.val, by omega⟩
            simpa [k₁, j'] using hkj
          have hnot_lj : ¬ T.Adj last j' := by
            intro hlj
            have hj_ne_k : j' ≠ k := ne_of_lt hj_lt
            have hjk : T.Adj j' k := (hT.2 j' k hj_ne_k).mpr hnot_kj
            exact hk_notB ((mem_secondOutNeighbors_iff T last k).mpr ⟨hk_ne_last,
              fun hlk => (hT.2 last k hk_ne_last.symm).mp hlk hk_adj, j', hlj, hjk⟩)
          have hjl : T.Adj j' last := (hT.2 j' last hj_ne_last).mpr hnot_lj
          have hj_notG : j' ∉ G := hk_min j' hj_lt
          have hjB : j' ∈ B := by
            by_contra hnotB
            exact hj_notG (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hjl, hnotB⟩)
          exact Finset.mem_coe.mpr (Finset.mem_filter.mpr ⟨hjB, hj_lt⟩)
        · intro j₁ _ j₂ _ heq
          have hv := congrArg Fin.val heq
          exact Fin.ext (by dsimp at hv; omega)
      -- Suffix sub-tournament on (k+1)..(n-1)
      have h2_le : (k.val + 1) + (n - (k.val + 1)) ≤ n := by omega
      have h2_lt : n - (k.val + 1) < n := by omega
      have h2_pos : 0 < n - (k.val + 1) := by omega
      let T₂ := subDigraph T (k.val + 1) (n - (k.val + 1)) h2_le
      let last₂ : Fin (n - (k.val + 1)) := ⟨n - (k.val + 1) - 1, by omega⟩
      have hl_eq : (⟨k.val + 1 + last₂.val, by omega⟩ : Fin n) = last :=
        Fin.ext (by dsimp [last₂, last]; omega)
      have hT₂ : (outNeighbors T₂ last₂).card ≤ (secondOutNeighbors T₂ last₂).card := by
        have := ih (n - (k.val + 1)) h2_lt h2_pos T₂
          (isTournament_subDigraph T hT (k.val + 1) (n - (k.val + 1)) h2_le)
          (isMedianOrder_interval T hmed (k.val + 1) (n - (k.val + 1)) h2_le)
        convert this using 2
      have hA2 : (A.filter (k < ·)).card = (outNeighbors T₂ last₂).card := by
        refine Finset.card_bij
          (fun i hi => ⟨i.val - (k.val + 1), by
            have : k.val < i.val := (Finset.mem_filter.mp hi).2; omega⟩) ?_ ?_ ?_
        · intro i hi
          obtain ⟨hiA, hklt⟩ := Finset.mem_filter.mp hi
          have hli : T.Adj last i := (Finset.mem_filter.mp hiA).2
          refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
          show T.Adj ⟨k.val + 1 + last₂.val, by omega⟩
            ⟨k.val + 1 + (i.val - (k.val + 1)), by omega⟩
          have hri : (⟨k.val + 1 + (i.val - (k.val + 1)), by omega⟩ : Fin n) = i :=
            Fin.ext (by dsimp only; omega)
          rw [hl_eq, hri]; exact hli
        · intro i₁ hi₁ i₂ hi₂ heq
          have h1 : k.val < i₁.val := (Finset.mem_filter.mp hi₁).2
          have h2 : k.val < i₂.val := (Finset.mem_filter.mp hi₂).2
          have hv := congrArg Fin.val heq
          exact Fin.ext (by dsimp at hv; omega)
        · intro j hj
          have hlj : T₂.Adj last₂ j := (Finset.mem_filter.mp hj).2
          let i : Fin n := ⟨k.val + 1 + j.val, by omega⟩
          have hli : T.Adj last i := by
            have : T.Adj ⟨k.val + 1 + last₂.val, by omega⟩ i := hlj
            rw [hl_eq] at this; exact this
          refine ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hli⟩,
            by show k.val < k.val + 1 + j.val; omega⟩, Fin.ext (by dsimp [i]; omega)⟩
      have hB2 : (secondOutNeighbors T₂ last₂).card ≤ (B.filter (k < ·)).card := by
        refine Finset.card_le_card_of_injOn
          (fun j => ⟨k.val + 1 + j.val, by omega⟩) ?_ ?_
        · intro j hj
          obtain ⟨hne, hnotadj, u, hlu, huj⟩ := (mem_secondOutNeighbors_iff T₂ last₂ j).mp hj
          have hne' : (⟨k.val + 1 + j.val, by omega⟩ : Fin n) ≠ last := by
            intro heq
            apply hne
            apply Fin.ext
            have := congrArg Fin.val heq
            dsimp [last, last₂] at this ⊢
            omega
          have hnotadj' : ¬ T.Adj last ⟨k.val + 1 + j.val, by omega⟩ := by
            intro hadj
            apply hnotadj
            show T.Adj ⟨k.val + 1 + last₂.val, by omega⟩ ⟨k.val + 1 + j.val, by omega⟩
            rw [hl_eq]; exact hadj
          have hlu' : T.Adj last ⟨k.val + 1 + u.val, by omega⟩ := by
            have : T.Adj ⟨k.val + 1 + last₂.val, by omega⟩ ⟨k.val + 1 + u.val, by omega⟩ := hlu
            rw [hl_eq] at this; exact this
          exact Finset.mem_coe.mpr (Finset.mem_filter.mpr
            ⟨(mem_secondOutNeighbors_iff T last _).mpr
              ⟨hne', hnotadj', ⟨k.val + 1 + u.val, by omega⟩, hlu', huj⟩,
             by show k.val < k.val + 1 + j.val; omega⟩)
        · intro j₁ _ j₂ _ heq
          have hv := congrArg Fin.val heq
          exact Fin.ext (by dsimp at hv; omega)
      have hsplit_set : ∀ (S : Finset (Fin n)), k ∉ S →
          S.card = (S.filter (· < k)).card + (S.filter (k < ·)).card := by
        intro S hkS
        have h1 : S.filter (fun x => ¬ x < k) = S.filter (k < ·) := by
          ext x
          simp only [Finset.mem_filter]
          constructor
          · rintro ⟨hx, hnot⟩
            refine ⟨hx, lt_of_le_of_ne (le_of_not_gt hnot) fun h => hkS (h ▸ hx)⟩
          · rintro ⟨hx, hgt⟩
            exact ⟨hx, not_lt_of_gt hgt⟩
        have h2 := Finset.card_filter_add_card_filter_not (s := S) (p := (· < k))
        rw [h1] at h2
        exact h2.symm
      have hA_sp := hsplit_set A hk_notA
      have hB_sp := hsplit_set B hk_notB
      change A.card ≤ B.card
      omega
    · have hG_empty : G = ∅ := Finset.not_nonempty_iff_eq_empty.mp hGne
      have hsub : (univ.filter fun u : Fin n => T.Adj u last) ⊆ B := by
        intro u hu
        have hadj := (Finset.mem_filter.mp hu).2
        by_contra hnotB
        have : u ∈ G := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hadj, hnotB⟩
        rw [hG_empty] at this
        exact Finset.notMem_empty _ this
      exact (feedback_last hn T hT hmed).trans (Finset.card_le_card hsub)

/-- Unit 3127: SeymourSecondNeighborhoodConjecture.seymour_second_neighborhood_conjecture.variants.tournament (Seymour's second neighbourhood conjecture (1990)). Prove exactly this statement; do not change it. -/
theorem proof {V : Type} [Fintype V] [DecidableEq V] [Nonempty V] (D : Digraph V) [DecidableRel D.Adj]
    (hD : D.IsTournament) :
    ∃ v, (outNeighbors D v).card ≤ (secondOutNeighbors D v).card := by
  let n := Fintype.card V
  have hn : 0 < n := Fintype.card_pos
  let e : V ≃ Fin n := Fintype.equivFin V
  let T₀ : Digraph (Fin n) := { Adj := fun i j => D.Adj (e.symm i) (e.symm j) }
  have : DecidableRel T₀.Adj := fun i j => inferInstanceAs (Decidable (D.Adj (e.symm i) (e.symm j)))
  obtain ⟨σmax, _, hmax⟩ := Finset.exists_max_image (univ : Finset (Equiv.Perm (Fin n)))
    (forwardArcs T₀) Finset.univ_nonempty
  let φ : Fin n ≃ V := σmax.trans e.symm
  let T : Digraph (Fin n) := { Adj := fun i j => D.Adj (φ i) (φ j) }
  have : DecidableRel T.Adj := fun i j => inferInstanceAs (Decidable (D.Adj (φ i) (φ j)))
  have hT_tourn : T.IsTournament := by
    refine ⟨fun i => hD.1 (φ i), fun i j hij => ?_⟩
    exact hD.2 (φ i) (φ j) (φ.injective.ne hij)
  have hT_med : IsMedianOrder T := by
    intro τ
    have hcomp : ∀ ρ : Equiv.Perm (Fin n), forwardArcs T ρ = forwardArcs T₀ (σmax * ρ) := by
      intro ρ
      unfold forwardArcs
      congr 1
      ext p
      rw [Finset.mem_filter, Finset.mem_filter]
      rfl
    rw [hcomp τ, hcomp 1, mul_one]
    exact hmax (σmax * τ) (Finset.mem_univ _)
  let last : Fin n := ⟨n - 1, by omega⟩
  have hlast := seymour_median_last n hn T hT_tourn hT_med
  refine ⟨φ last, ?_⟩
  have hout : (outNeighbors D (φ last)).card = (outNeighbors T last).card := by
    refine Finset.card_bij (fun w _ => φ.symm w) ?_ ?_ ?_
    · intro w hw
      have hadj : D.Adj (φ last) w := (Finset.mem_filter.mp hw).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      show D.Adj (φ last) (φ (φ.symm w))
      simpa using hadj
    · intro w₁ _ w₂ _ heq
      exact φ.symm.injective heq
    · intro i hi
      have hadj : D.Adj (φ last) (φ i) := (Finset.mem_filter.mp hi).2
      exact ⟨φ i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hadj⟩, φ.symm_apply_apply i⟩
  have hsec : (secondOutNeighbors D (φ last)).card = (secondOutNeighbors T last).card := by
    refine Finset.card_bij (fun w _ => φ.symm w) ?_ ?_ ?_
    · intro w hw
      obtain ⟨hne, hnot, u, h1, h2⟩ := (mem_secondOutNeighbors_iff D (φ last) w).mp hw
      refine (mem_secondOutNeighbors_iff T last (φ.symm w)).mpr
        ⟨fun heq => hne (by simpa using congrArg φ heq),
         by show ¬ D.Adj (φ last) (φ (φ.symm w)); simpa using hnot,
         φ.symm u,
         by show D.Adj (φ last) (φ (φ.symm u)); simpa using h1,
         by show D.Adj (φ (φ.symm u)) (φ (φ.symm w)); simpa using h2⟩
    · intro w₁ _ w₂ _ heq
      exact φ.symm.injective heq
    · intro i hi
      obtain ⟨hne, hnot, u, h1, h2⟩ := (mem_secondOutNeighbors_iff T last i).mp hi
      exact ⟨φ i, (mem_secondOutNeighbors_iff D (φ last) (φ i)).mpr
        ⟨φ.injective.ne hne, hnot, φ u, h1, h2⟩,
        φ.symm_apply_apply i⟩
  rw [hout, hsec]
  exact hlast

end Thsis.Unit3127
