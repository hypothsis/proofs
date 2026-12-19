import FormalConjectures.Wikipedia.LogRankConjecture

/-!
# Unit 3106: `LogRankConjecture.log_lower_bound`

Proves `log₂ (rank M_f) ≤ D(f)` for every finite two-party Boolean function `f` that is not
identically false, by showing `rank M_{P.eval} ≤ 2 ^ P.depth` by induction on protocol trees `P`.
-/

open LogRankConjecture

namespace Thsis.Unit3106

private lemma rank_add_le {X Y : Type*} [Fintype X] [Fintype Y]
    (A B : Matrix X Y ℝ) : (A + B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  have hle : LinearMap.range (A + B).mulVecLin ≤
      LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin := by
    rintro _ ⟨v, rfl⟩
    have hadd : (A + B).mulVecLin v = A.mulVecLin v + B.mulVecLin v := Matrix.add_mulVec A B v
    rw [hadd]
    exact Submodule.add_mem_sup ⟨v, rfl⟩ ⟨v, rfl⟩
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq
    (LinearMap.range A.mulVecLin) (LinearMap.range B.mulVecLin)
  have hmono := Submodule.finrank_mono hle
  omega

private lemma rank_commMatrix_const_true {X Y : Type*} [Fintype X] [Fintype Y] :
    (commMatrix (fun (_ : X) (_ : Y) => true)).rank ≤ 1 := by
  unfold Matrix.rank
  have hle : LinearMap.range (commMatrix (fun (_ : X) (_ : Y) => true)).mulVecLin ≤
      Submodule.span ℝ {fun _ : X => (1 : ℝ)} := by
    rintro _ ⟨v, rfl⟩
    have heq : (commMatrix (fun (_ : X) (_ : Y) => true)).mulVecLin v =
        (∑ y : Y, v y) • (fun _ : X => (1 : ℝ)) := by
      ext x
      simp [Matrix.mulVec, dotProduct, commMatrix]
    rw [heq]
    exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton _))
  calc Module.finrank ℝ (LinearMap.range (commMatrix (fun (_ : X) (_ : Y) => true)).mulVecLin)
      ≤ Module.finrank ℝ (Submodule.span ℝ {fun _ : X => (1 : ℝ)}) := Submodule.finrank_mono hle
    _ ≤ ({fun _ : X => (1 : ℝ)} : Set (X → ℝ)).toFinset.card := finrank_span_le_card _
    _ = 1 := by simp

private lemma rank_commMatrix_le_two_pow_depth {X Y : Type*} [Fintype X] [Fintype Y] :
    ∀ P : Protocol X Y, (commMatrix P.eval).rank ≤ 2 ^ P.depth
  | .leaf false => by
    rw [Protocol.depth]
    have h : commMatrix (Protocol.leaf (X := X) (Y := Y) false).eval = 0 := by
      ext x y; simp [Protocol.eval, commMatrix]
    rw [h, Matrix.rank_zero]
    simp
  | .leaf true => by
    simpa [Protocol.eval, Protocol.depth] using rank_commMatrix_const_true (X := X) (Y := Y)
  | .sendLeft f next => by
    classical
    let D : Bool → Matrix X X ℝ := fun b =>
      Matrix.diagonal (fun x => if f x = b then (1 : ℝ) else 0)
    have hsplit : commMatrix (Protocol.sendLeft f next).eval =
        D false * commMatrix (next false).eval + D true * commMatrix (next true).eval := by
      ext x y
      simp only [Matrix.add_apply, D, Matrix.diagonal_mul, Protocol.eval, commMatrix]
      by_cases hfx : f x = true <;> simp [hfx]
    have h0 := rank_commMatrix_le_two_pow_depth (next false)
    have h1 := rank_commMatrix_le_two_pow_depth (next true)
    have hle0 : (D false * commMatrix (next false).eval).rank ≤ (commMatrix (next false).eval).rank :=
      Matrix.rank_mul_le_right _ _
    have hle1 : (D true * commMatrix (next true).eval).rank ≤ (commMatrix (next true).eval).rank :=
      Matrix.rank_mul_le_right _ _
    rw [hsplit, Protocol.depth]
    calc (D false * commMatrix (next false).eval + D true * commMatrix (next true).eval).rank
        ≤ (D false * commMatrix (next false).eval).rank +
            (D true * commMatrix (next true).eval).rank := rank_add_le _ _
      _ ≤ (commMatrix (next false).eval).rank + (commMatrix (next true).eval).rank :=
          Nat.add_le_add hle0 hle1
      _ ≤ 2 ^ (next false).depth + 2 ^ (next true).depth := Nat.add_le_add h0 h1
      _ ≤ 2 ^ max (next false).depth (next true).depth +
            2 ^ max (next false).depth (next true).depth :=
          Nat.add_le_add (Nat.pow_le_pow_right (by decide) (le_max_left _ _))
            (Nat.pow_le_pow_right (by decide) (le_max_right _ _))
      _ = 2 ^ (1 + max (next false).depth (next true).depth) := by
          rw [pow_add, pow_one]; omega
  | .sendRight g next => by
    classical
    let D : Bool → Matrix Y Y ℝ := fun b =>
      Matrix.diagonal (fun y => if g y = b then (1 : ℝ) else 0)
    have hsplit : commMatrix (Protocol.sendRight g next).eval =
        commMatrix (next false).eval * D false + commMatrix (next true).eval * D true := by
      ext x y
      simp only [Matrix.add_apply, D, Matrix.mul_diagonal, Protocol.eval, commMatrix]
      by_cases hgy : g y = true <;> simp [hgy]
    have h0 := rank_commMatrix_le_two_pow_depth (next false)
    have h1 := rank_commMatrix_le_two_pow_depth (next true)
    have hle0 : (commMatrix (next false).eval * D false).rank ≤ (commMatrix (next false).eval).rank :=
      Matrix.rank_mul_le_left _ _
    have hle1 : (commMatrix (next true).eval * D true).rank ≤ (commMatrix (next true).eval).rank :=
      Matrix.rank_mul_le_left _ _
    rw [hsplit, Protocol.depth]
    calc (commMatrix (next false).eval * D false + commMatrix (next true).eval * D true).rank
        ≤ (commMatrix (next false).eval * D false).rank +
            (commMatrix (next true).eval * D true).rank := rank_add_le _ _
      _ ≤ (commMatrix (next false).eval).rank + (commMatrix (next true).eval).rank :=
          Nat.add_le_add hle0 hle1
      _ ≤ 2 ^ (next false).depth + 2 ^ (next true).depth := Nat.add_le_add h0 h1
      _ ≤ 2 ^ max (next false).depth (next true).depth +
            2 ^ max (next false).depth (next true).depth :=
          Nat.add_le_add (Nat.pow_le_pow_right (by decide) (le_max_left _ _))
            (Nat.pow_le_pow_right (by decide) (le_max_right _ _))
      _ = 2 ^ (1 + max (next false).depth (next true).depth) := by
          rw [pow_add, pow_one]; omega

private lemma exists_protocol {X Y : Type*} [Fintype X] [Fintype Y] (f : X → Y → Bool) :
    ∃ P : Protocol X Y, P.eval = f := by
  classical
  have aux : ∀ S : Finset X, ∃ P : Protocol X Y, ∀ x ∈ S, ∀ y, P.eval x y = f x y := by
    intro S
    induction S using Finset.induction with
    | empty => exact ⟨.leaf false, by simp⟩
    | @insert a s ha ih =>
      obtain ⟨P', hP'⟩ := ih
      refine ⟨.sendLeft (fun x => decide (x = a))
        (fun b => if b then .sendRight (fun y => f a y) .leaf else P'), ?_⟩
      intro x hx y
      rcases Finset.mem_insert.mp hx with rfl | hxs
      · simp [Protocol.eval]
      · have hne : x ≠ a := fun h => ha (h ▸ hxs)
        simp [Protocol.eval, hne, hP' x hxs y]
  obtain ⟨P, hP⟩ := aux Finset.univ
  refine ⟨P, funext fun x => funext fun y => hP x (Finset.mem_univ x) y⟩

private lemma rank_pos_of_exists_true {X Y : Type*} [Fintype X] [Fintype Y]
    (f : X → Y → Bool) (hf : ∃ x y, f x y = true) : 0 < (commMatrix f).rank := by
  classical
  obtain ⟨x₀, y₀, hxy⟩ := hf
  let v : Y → ℝ := Pi.single y₀ 1
  have hne : (commMatrix f).mulVecLin v ≠ 0 := by
    intro h0
    have hx := congrFun h0 x₀
    simp [Matrix.mulVec, dotProduct, v, commMatrix, Pi.single_apply,
      hxy] at hx
  unfold Matrix.rank
  exact Module.finrank_pos_iff_exists_ne_zero.mpr
    ⟨⟨(commMatrix f).mulVecLin v, ⟨v, rfl⟩⟩, by simpa [Subtype.ext_iff] using hne⟩

/-- Unit 3106: LogRankConjecture.log_lower_bound (The log-rank conjecture). Prove exactly this statement; do not change it. -/
theorem proof {X Y : Type*} [Fintype X] [Fintype Y]
    (f : X → Y → Bool) (hf : ∃ x y, f x y = true) :
    Real.logb 2 (commMatrix f).rank ≤ (detCommComplexity f : ℝ) := by
  obtain ⟨P₀, hP₀⟩ := exists_protocol f
  have hne : {d : ℕ | ∃ P : Protocol X Y, P.eval = f ∧ P.depth ≤ d}.Nonempty :=
    ⟨P₀.depth, P₀, hP₀, le_rfl⟩
  obtain ⟨P, hP_eval, hP_depth⟩ := Nat.sInf_mem hne
  have hrank_le : (commMatrix f).rank ≤ 2 ^ detCommComplexity f :=
    calc (commMatrix f).rank
        = (commMatrix P.eval).rank := by rw [hP_eval]
      _ ≤ 2 ^ P.depth := rank_commMatrix_le_two_pow_depth P
      _ ≤ 2 ^ detCommComplexity f := Nat.pow_le_pow_right (by decide) hP_depth
  have hrank_pos : (0 : ℝ) < ((commMatrix f).rank : ℝ) :=
    Nat.cast_pos.mpr (rank_pos_of_exists_true f hf)
  rw [Real.logb_le_iff_le_rpow (by norm_num : (1 : ℝ) < 2) hrank_pos, Real.rpow_natCast]
  exact_mod_cast hrank_le

end Thsis.Unit3106
