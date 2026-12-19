import FormalConjectures.Wikipedia.WhiteheadGroup

/-!
# Unit 3001: `WhiteheadGroup.hasTrivialWhiteheadGroup_of_subsingleton`

Proves that the Whitehead group of any subsingleton group vanishes via Euclidean row and column
reduction over `ℤ` (with stabilization parameter `k = 0`).
-/

open WhiteheadGroup

namespace Thsis.Unit3001

private lemma stabilizeMatrix_zero {R : Type*} [Semiring R] {n : ℕ}
    (A : Matrix (Fin n) (Fin n) R) : stabilizeMatrix 0 A = A := by
  ext i j
  simp only [stabilizeMatrix, Matrix.of_apply, Fin.addCases]
  have hi : i.val < n := i.isLt
  have hj : j.val < n := j.isLt
  simp [hi, hj]
  rfl

private lemma stabilizeGL_zero {R : Type*} [Semiring R] {n : ℕ}
    (u : Matrix.GeneralLinearGroup (Fin n) R) : stabilizeGL 0 u = u :=
  Units.ext (stabilizeMatrix_zero u.val)

private noncomputable def monoidAlgebraIntEquiv (G : Type*) [Group G] [Subsingleton G] :
    ℤ ≃+* MonoidAlgebra ℤ G where
  toFun z := MonoidAlgebra.single (1 : G) z
  invFun x := x.coeff 1
  left_inv z := by simp
  right_inv x := by
    apply MonoidAlgebra.ext
    apply Finsupp.ext
    intro g
    rw [Subsingleton.elim g 1]
    simp
  map_mul' a b := by simp [MonoidAlgebra.single_mul_single]
  map_add' a b := by simp [MonoidAlgebra.single_add]

private noncomputable def glIntEquiv (G : Type*) [Group G] [Subsingleton G] (n : ℕ) :
    Matrix.GeneralLinearGroup (Fin n) ℤ ≃*
      Matrix.GeneralLinearGroup (Fin n) (MonoidAlgebra ℤ G) :=
  Units.mapEquiv (monoidAlgebraIntEquiv G).mapMatrix.toMulEquiv

private def transvecGL {n : ℕ} (i j : Fin n) (hij : i ≠ j) (c : ℤ) :
    Matrix.GeneralLinearGroup (Fin n) ℤ where
  val := Matrix.transvection i j c
  inv := Matrix.transvection i j (-c)
  val_inv := by
    rw [Matrix.transvection_mul_transvection_same i j hij, add_neg_cancel, Matrix.transvection_zero]
  inv_val := by
    rw [Matrix.transvection_mul_transvection_same i j hij, neg_add_cancel, Matrix.transvection_zero]

private def diagNeg {n : ℕ} (k : Fin n) : Matrix.GeneralLinearGroup (Fin n) ℤ where
  val := Matrix.diagonal (fun i => if i = k then (-1 : ℤ) else 1)
  inv := Matrix.diagonal (fun i => if i = k then (-1 : ℤ) else 1)
  val_inv := by
    rw [Matrix.diagonal_mul_diagonal]
    convert Matrix.diagonal_one (n := Fin n) (α := ℤ)
    split_ifs <;> simp
  inv_val := by
    rw [Matrix.diagonal_mul_diagonal]
    convert Matrix.diagonal_one (n := Fin n) (α := ℤ)
    split_ifs <;> simp

private def intGenerators (n : ℕ) : Set (Matrix.GeneralLinearGroup (Fin n) ℤ) :=
  {u | ∃ (i j : Fin n) (hij : i ≠ j) (c : ℤ), u = transvecGL i j hij c} ∪
  {u | ∃ (hn : 0 < n), u = diagNeg ⟨0, hn⟩}

private def E (n : ℕ) : Subgroup (Matrix.GeneralLinearGroup (Fin n) ℤ) :=
  Subgroup.closure (intGenerators n)

private lemma transvecGL_mem {n : ℕ} (i j : Fin n) (hij : i ≠ j) (c : ℤ) :
    transvecGL i j hij c ∈ E n :=
  Subgroup.subset_closure (Or.inl ⟨i, j, hij, c, rfl⟩)

private lemma diagNeg0_mem {n : ℕ} (hn : 0 < n) : diagNeg ⟨0, hn⟩ ∈ E n :=
  Subgroup.subset_closure (Or.inr ⟨hn, rfl⟩)

private lemma glIntEquiv_mem_closure (G : Type*) [Group G] [Subsingleton G] {n : ℕ}
    {u : Matrix.GeneralLinearGroup (Fin n) ℤ} (hu : u ∈ E n) :
    glIntEquiv G n u ∈ Subgroup.closure (whiteheadTrivialGenerators G n) := by
  have hmap : Subgroup.map (glIntEquiv G n).toMonoidHom (E n) ≤
      Subgroup.closure (whiteheadTrivialGenerators G n) := by
    rw [E, MonoidHom.map_closure, Subgroup.closure_le]
    rintro _ ⟨v, hv, rfl⟩
    refine Subgroup.subset_closure ?_
    rcases hv with ⟨i, j, hij, c, rfl⟩ | ⟨hn, rfl⟩
    · refine Or.inl ⟨i, j, MonoidAlgebra.single 1 c, hij, ?_⟩
      apply Matrix.ext
      intro a b
      rw [Matrix.add_apply]
      change monoidAlgebraIntEquiv G ((Matrix.transvection i j c) a b) =
        (1 : Matrix (Fin n) (Fin n) (MonoidAlgebra ℤ G)) a b +
          Matrix.single i j (MonoidAlgebra.single 1 c) a b
      simp only [Matrix.transvection, Matrix.add_apply, Matrix.one_apply, Matrix.single_apply,
        map_add]
      congr 1
      · split_ifs <;> simp
      · split_ifs
        · rfl
        · exact map_zero _
    · refine Or.inr ⟨hn, 1, -1, Or.inr rfl, ?_⟩
      apply Matrix.ext
      intro a b
      change monoidAlgebraIntEquiv G ((diagNeg ⟨0, hn⟩).val a b) =
        Matrix.diagonal (fun i : Fin n =>
          if i = ⟨0, hn⟩ then MonoidAlgebra.single (1 : G) (-1) else 1) a b
      simp only [diagNeg, Matrix.diagonal_apply]
      split_ifs with hab ha <;>
        simp [monoidAlgebraIntEquiv, MonoidAlgebra.one_def]
  exact hmap ⟨u, hu, rfl⟩

private def signedSwap {n : ℕ} (i j : Fin n) (hij : i ≠ j) :
    Matrix.GeneralLinearGroup (Fin n) ℤ :=
  transvecGL i j hij 1 * transvecGL j i hij.symm (-1) * transvecGL i j hij 1

private lemma signedSwap_mem {n : ℕ} (i j : Fin n) (hij : i ≠ j) :
    signedSwap i j hij ∈ E n :=
  mul_mem (mul_mem (transvecGL_mem i j hij 1) (transvecGL_mem j i hij.symm (-1)))
    (transvecGL_mem i j hij 1)

private lemma signedSwap_val {n : ℕ} (i j : Fin n) (hij : i ≠ j) :
    (signedSwap i j hij).val =
      Matrix.transvection i j (1 : ℤ) * Matrix.transvection j i (-1) *
        Matrix.transvection i j 1 := rfl

private lemma signedSwap_mul_apply_fst {n : ℕ} (i j : Fin n) (hij : i ≠ j)
    (M : Matrix (Fin n) (Fin n) ℤ) (b : Fin n) :
    ((signedSwap i j hij).val * M) i b = M j b := by
  rw [signedSwap_val, Matrix.mul_assoc, Matrix.mul_assoc]
  rw [Matrix.transvection_mul_apply_same, Matrix.transvection_mul_apply_of_ne _ _ _ _ hij,
      Matrix.transvection_mul_apply_same, Matrix.transvection_mul_apply_same,
      Matrix.transvection_mul_apply_of_ne _ _ _ _ hij.symm,
      Matrix.transvection_mul_apply_same]
  ring

private lemma signedSwap_mul_apply_snd {n : ℕ} (i j : Fin n) (hij : i ≠ j)
    (M : Matrix (Fin n) (Fin n) ℤ) (b : Fin n) :
    ((signedSwap i j hij).val * M) j b = -M i b := by
  rw [signedSwap_val, Matrix.mul_assoc, Matrix.mul_assoc]
  rw [Matrix.transvection_mul_apply_of_ne _ _ _ _ hij.symm,
      Matrix.transvection_mul_apply_same, Matrix.transvection_mul_apply_same,
      Matrix.transvection_mul_apply_of_ne _ _ _ _ hij.symm]
  ring

private lemma signedSwap_mul_apply_of_ne {n : ℕ} (i j : Fin n) (hij : i ≠ j)
    (M : Matrix (Fin n) (Fin n) ℤ) (k b : Fin n) (hki : k ≠ i) (hkj : k ≠ j) :
    ((signedSwap i j hij).val * M) k b = M k b := by
  rw [signedSwap_val, Matrix.mul_assoc, Matrix.mul_assoc]
  rw [Matrix.transvection_mul_apply_of_ne _ _ _ _ hki,
      Matrix.transvection_mul_apply_of_ne _ _ _ _ hkj,
      Matrix.transvection_mul_apply_of_ne _ _ _ _ hki]

private lemma diagNeg_mem {n : ℕ} (k : Fin n) : diagNeg k ∈ E n := by
  have hn : 0 < n := Fin.pos k
  let z : Fin n := ⟨0, hn⟩
  by_cases h : k = z
  · rw [h]; exact diagNeg0_mem hn
  · have hzk : z ≠ k := Ne.symm h
    let S := signedSwap z k hzk
    have hEq : S * diagNeg k = diagNeg z * S := by
      apply Units.ext
      ext a b
      rw [Units.val_mul, Units.val_mul]
      change (S.val * (diagNeg k).val) a b =
        (Matrix.diagonal (fun i => if i = z then (-1 : ℤ) else 1) * S.val) a b
      have hS_val : ∀ x y, S.val x y = (S.val * (1 : Matrix (Fin n) (Fin n) ℤ)) x y := by
        intro x y; simp
      by_cases haz : a = z
      · subst haz
        rw [signedSwap_mul_apply_fst z k hzk, Matrix.diagonal_mul, if_pos rfl,
            hS_val z b, signedSwap_mul_apply_fst z k hzk]
        change (Matrix.diagonal (fun i => if i = k then (-1 : ℤ) else 1)) k b =
          -1 * (1 : Matrix (Fin n) (Fin n) ℤ) k b
        rw [Matrix.diagonal_apply, Matrix.one_apply]
        by_cases hkb : k = b <;> simp [hkb]
      · by_cases hak : a = k
        · subst hak
          rw [signedSwap_mul_apply_snd z a hzk, Matrix.diagonal_mul, if_neg h,
              hS_val a b, signedSwap_mul_apply_snd z a hzk]
          change -(Matrix.diagonal (fun i => if i = a then (-1 : ℤ) else 1)) z b =
            1 * -(1 : Matrix (Fin n) (Fin n) ℤ) z b
          rw [Matrix.diagonal_apply, Matrix.one_apply]
          by_cases hzb : z = b
          · subst hzb; simp [hzk]
          · simp [hzb]
        · rw [signedSwap_mul_apply_of_ne z k hzk _ a b haz hak,
              Matrix.diagonal_mul, if_neg haz, one_mul,
              hS_val a b, signedSwap_mul_apply_of_ne z k hzk _ a b haz hak]
          change (Matrix.diagonal (fun i => if i = k then (-1 : ℤ) else 1)) a b =
            (1 : Matrix (Fin n) (Fin n) ℤ) a b
          rw [Matrix.diagonal_apply, Matrix.one_apply]
          by_cases hab : a = b
          · subst hab; simp [hak]
          · simp [hab]
    have hD : diagNeg k = S⁻¹ * diagNeg z * S := by
      have := congrArg (S⁻¹ * ·) hEq
      simpa [mul_assoc] using this
    rw [hD]
    exact mul_mem (mul_mem (inv_mem (signedSwap_mem z k hzk)) (diagNeg0_mem hn))
      (signedSwap_mem z k hzk)

private def embMat {n : ℕ} (M : Matrix (Fin n) (Fin n) ℤ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℤ :=
  Matrix.of fun i j =>
    Fin.cases (Fin.cases 1 (fun _ => 0) j) (fun i' => Fin.cases 0 (fun j' => M i' j') j) i

private lemma embMat_one {n : ℕ} : embMat (1 : Matrix (Fin n) (Fin n) ℤ) = 1 := by
  ext i j
  refine Fin.cases ?_ (fun i' => ?_) i <;> refine Fin.cases ?_ (fun j' => ?_) j <;>
    simp [embMat, Matrix.one_apply, Fin.succ_ne_zero, (Fin.succ_ne_zero _).symm]

private lemma embMat_mul {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℤ) :
    embMat (A * B) = embMat A * embMat B := by
  ext i j
  simp only [Matrix.mul_apply, Fin.sum_univ_succ]
  refine Fin.cases ?_ (fun i' => ?_) i <;> refine Fin.cases ?_ (fun j' => ?_) j <;>
    simp [embMat, Matrix.mul_apply]

private def embGL {n : ℕ} :
    Matrix.GeneralLinearGroup (Fin n) ℤ →* Matrix.GeneralLinearGroup (Fin (n + 1)) ℤ where
  toFun u :=
    { val := embMat u.val
      inv := embMat u.inv
      val_inv := by rw [← embMat_mul, u.val_inv, embMat_one]
      inv_val := by rw [← embMat_mul, u.inv_val, embMat_one] }
  map_one' := Units.ext embMat_one
  map_mul' u v := Units.ext (embMat_mul u.val v.val)

private lemma embGL_mem_E {n : ℕ} {u : Matrix.GeneralLinearGroup (Fin n) ℤ} (hu : u ∈ E n) :
    embGL u ∈ E (n + 1) := by
  have hmap : Subgroup.map embGL (E n) ≤ E (n + 1) := by
    rw [E, MonoidHom.map_closure, Subgroup.closure_le]
    rintro _ ⟨v, hv, rfl⟩
    rcases hv with ⟨i, j, hij, c, rfl⟩ | ⟨hn, rfl⟩
    · have hne : i.succ ≠ j.succ := (Fin.succ_injective n).ne hij
      have hEq : embGL (transvecGL i j hij c) = transvecGL i.succ j.succ hne c := by
        apply Units.ext
        ext a b
        refine Fin.cases ?_ (fun a' => ?_) a <;> refine Fin.cases ?_ (fun b' => ?_) b <;>
          simp [embGL, embMat, transvecGL, Matrix.transvection, Matrix.one_apply,
            Matrix.single_apply, Fin.succ_ne_zero, (Fin.succ_ne_zero _).symm]
      rw [hEq]
      exact transvecGL_mem i.succ j.succ hne c
    · have hEq : embGL (diagNeg ⟨0, hn⟩) = diagNeg (Fin.succ ⟨0, hn⟩) := by
        apply Units.ext
        ext a b
        refine Fin.cases ?_ (fun a' => ?_) a <;> refine Fin.cases ?_ (fun b' => ?_) b <;>
          simp [embGL, embMat, diagNeg, Matrix.diagonal_apply,
            (Fin.succ_ne_zero _).symm, Fin.ext_iff]
      rw [hEq]
      exact diagNeg_mem (Fin.succ ⟨0, hn⟩)
  exact hmap ⟨u, hu, rfl⟩

private lemma reduce_col0_single {n : ℕ} :
    ∀ (M : ℕ) (A : Matrix.GeneralLinearGroup (Fin (n + 1)) ℤ),
      ∑ i : Fin (n + 1), (A.val i 0).natAbs = M →
      ∃ g ∈ E (n + 1), ∃ i₀ : Fin (n + 1), ∀ i ≠ i₀, (g * A).val i 0 = 0 := by
  intro M
  induction M using Nat.strong_induction_on with
  | h M ih =>
    intro A hM
    by_cases htwo : ∃ i j : Fin (n + 1), i ≠ j ∧ A.val i 0 ≠ 0 ∧ A.val j 0 ≠ 0
    · obtain ⟨i₀, j₀, hne₀, hi₀, hj₀⟩ := htwo
      have hpair : ∃ i j : Fin (n + 1), i ≠ j ∧ A.val i 0 ≠ 0 ∧ A.val j 0 ≠ 0 ∧
          (A.val j 0).natAbs ≤ (A.val i 0).natAbs := by
        by_cases hle : (A.val j₀ 0).natAbs ≤ (A.val i₀ 0).natAbs
        · exact ⟨i₀, j₀, hne₀, hi₀, hj₀, hle⟩
        · exact ⟨j₀, i₀, hne₀.symm, hj₀, hi₀, le_of_not_ge hle⟩
      obtain ⟨i, j, hij, hi, hj, hle⟩ := hpair
      let c : ℤ := if 0 < A.val i 0 * A.val j 0 then -1 else 1
      let T := transvecGL i j hij c
      let A' := T * A
      have hAi : (A'.val i 0).natAbs < (A.val i 0).natAbs := by
        have hval : A'.val i 0 = A.val i 0 + c * A.val j 0 := by
          change (Matrix.transvection i j c * A.val) i 0 = _
          exact Matrix.transvection_mul_apply_same i j 0 c A.val
        rw [hval]
        dsimp only [c]
        split_ifs with hpos
        · have : (0 < A.val i 0 ∧ 0 < A.val j 0) ∨ (A.val i 0 < 0 ∧ A.val j 0 < 0) :=
            mul_pos_iff.mp hpos
          omega
        · have hneg : A.val i 0 * A.val j 0 < 0 := by
            have hnz : A.val i 0 * A.val j 0 ≠ 0 := mul_ne_zero hi hj
            omega
          have : (0 < A.val i 0 ∧ A.val j 0 < 0) ∨ (A.val i 0 < 0 ∧ 0 < A.val j 0) :=
            mul_neg_iff.mp hneg
          omega
      have hAk : ∀ k ≠ i, A'.val k 0 = A.val k 0 := by
        intro k hk
        change (Matrix.transvection i j c * A.val) k 0 = _
        exact Matrix.transvection_mul_apply_of_ne i j k 0 hk c A.val
      have hsum_lt : ∑ k : Fin (n + 1), (A'.val k 0).natAbs < M := by
        rw [← hM]
        refine Finset.sum_lt_sum ?_ ⟨i, Finset.mem_univ i, hAi⟩
        intro k _
        by_cases hk : k = i
        · subst hk; exact le_of_lt hAi
        · rw [hAk k hk]
      obtain ⟨g', hg', r₀, hr₀⟩ := ih _ hsum_lt A' rfl
      refine ⟨g' * T, mul_mem hg' (transvecGL_mem i j hij c), r₀, ?_⟩
      intro k hk
      simpa [A', mul_assoc] using hr₀ k hk
    · push Not at htwo
      by_cases hex : ∃ i₀ : Fin (n + 1), A.val i₀ 0 ≠ 0
      · obtain ⟨i₀, hi₀⟩ := hex
        refine ⟨1, one_mem _, i₀, ?_⟩
        intro i hi
        simpa using htwo i₀ i hi.symm hi₀
      · push Not at hex
        refine ⟨1, one_mem _, 0, ?_⟩
        intro i _
        simpa using hex i

private lemma reduce_col0 {n : ℕ} (u : Matrix.GeneralLinearGroup (Fin (n + 1)) ℤ) :
    ∃ g ∈ E (n + 1), (g * u).val 0 0 = 1 ∧ ∀ i : Fin n, (g * u).val i.succ 0 = 0 := by
  obtain ⟨g₀, hg₀, i₀, hi₀⟩ := reduce_col0_single _ u rfl
  let A := g₀ * u
  have h1 : ∃ g₁ ∈ E (n + 1), ∀ i : Fin n, (g₁ * A).val i.succ 0 = 0 := by
    by_cases hz : i₀ = 0
    · subst hz
      refine ⟨1, one_mem _, fun i => ?_⟩
      simpa [A] using hi₀ i.succ (Fin.succ_ne_zero i)
    · have h0i : (0 : Fin (n + 1)) ≠ i₀ := Ne.symm hz
      refine ⟨signedSwap 0 i₀ h0i, signedSwap_mem 0 i₀ h0i, fun i => ?_⟩
      change ((signedSwap 0 i₀ h0i).val * A.val) i.succ 0 = 0
      by_cases hsi : i.succ = i₀
      · rw [hsi, signedSwap_mul_apply_snd 0 i₀ h0i]
        rw [hi₀ 0 h0i, neg_zero]
      · rw [signedSwap_mul_apply_of_ne 0 i₀ h0i _ i.succ 0 (Fin.succ_ne_zero i) hsi]
        exact hi₀ i.succ hsi
  obtain ⟨g₁, hg₁, hcol⟩ := h1
  let B := g₁ * A
  have hmul : B.inv 0 0 * B.val 0 0 = 1 := by
    have h := congrFun (congrFun B.inv_val 0) 0
    simp only [Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply_eq] at h
    have hzero : ∑ i : Fin n, B.inv 0 i.succ * B.val i.succ 0 = 0 :=
      Finset.sum_eq_zero fun i _ => by rw [hcol i, mul_zero]
    omega
  have hunit : B.val 0 0 = 1 ∨ B.val 0 0 = -1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hmul with ⟨_, h⟩ | ⟨_, h⟩
    · exact Or.inl h
    · exact Or.inr h
  rcases hunit with hone | hneg
  · exact ⟨g₁ * g₀, mul_mem hg₁ hg₀, by simpa [B, A, mul_assoc] using hone,
      fun i => by simpa [B, A, mul_assoc] using hcol i⟩
  · refine ⟨diagNeg 0 * g₁ * g₀, mul_mem (mul_mem (diagNeg0_mem (Nat.succ_pos n)) hg₁) hg₀, ?_, ?_⟩
    · have : (diagNeg 0 * g₁ * g₀ * u).val = (diagNeg 0).val * B.val := by
        show (diagNeg 0 * g₁ * g₀ * u).val = (diagNeg 0).val * (g₁ * (g₀ * u)).val
        rw [← Units.val_mul]
        congr 1; simp [mul_assoc]
      rw [this, show (diagNeg 0).val = Matrix.diagonal (fun i => if i = 0 then (-1 : ℤ) else 1) from rfl,
          Matrix.diagonal_mul, if_pos rfl, hneg]
      norm_num
    · intro i
      have : (diagNeg 0 * g₁ * g₀ * u).val = (diagNeg 0).val * B.val := by
        show (diagNeg 0 * g₁ * g₀ * u).val = (diagNeg 0).val * (g₁ * (g₀ * u)).val
        rw [← Units.val_mul]
        congr 1; simp [mul_assoc]
      rw [this, show (diagNeg 0).val = Matrix.diagonal (fun i => if i = 0 then (-1 : ℤ) else 1) from rfl,
          Matrix.diagonal_mul, if_neg (Fin.succ_ne_zero i), one_mul, hcol i]

private lemma clear_row0_aux {n : ℕ} (A : Matrix.GeneralLinearGroup (Fin (n + 1)) ℤ)
    (h00 : A.val 0 0 = 1) (hcol : ∀ i : Fin n, A.val i.succ 0 = 0) :
    ∀ m : ℕ, m ≤ n →
      ∃ h ∈ E (n + 1),
        (A * h).val 0 0 = 1 ∧
        (∀ i : Fin n, (A * h).val i.succ 0 = 0) ∧
        (∀ j : Fin n, j.val < m → (A * h).val 0 j.succ = 0) := by
  intro m
  induction m with
  | zero =>
    intro _
    exact ⟨1, one_mem _, by simpa using h00, fun i => by simpa using hcol i,
      fun _ hj => absurd hj (Nat.not_lt_zero _)⟩
  | succ m ih =>
    intro hm
    obtain ⟨h, hh, hB00, hBcol, hBrow⟩ := ih (Nat.le_of_succ_le hm)
    let B := A * h
    let jm : Fin n := ⟨m, hm⟩
    let T := transvecGL (0 : Fin (n + 1)) jm.succ (Fin.succ_ne_zero jm).symm (-B.val 0 jm.succ)
    have hval_eq : (A * (h * T)).val = B.val * Matrix.transvection 0 jm.succ (-B.val 0 jm.succ) := by
      rw [← mul_assoc, Units.val_mul]
      rfl
    refine ⟨h * T, mul_mem hh (transvecGL_mem _ _ _ _), ?_, ?_, ?_⟩
    · rw [hval_eq, Matrix.mul_transvection_apply_of_ne _ _ _ _ (Fin.succ_ne_zero jm).symm, hB00]
    · intro i
      rw [hval_eq, Matrix.mul_transvection_apply_of_ne _ _ _ _ (Fin.succ_ne_zero jm).symm, hBcol i]
    · intro j hj
      rw [hval_eq]
      by_cases heq : j = jm
      · rw [heq, Matrix.mul_transvection_apply_same, hB00]
        ring
      · have hne : j.succ ≠ jm.succ := (Fin.succ_injective n).ne heq
        rw [Matrix.mul_transvection_apply_of_ne _ _ _ _ hne]
        have hlt : j.val < m := by
          have : j.val ≠ m := fun hval => heq (Fin.ext hval)
          omega
        exact hBrow j hlt

private lemma mem_E : ∀ (n : ℕ) (u : Matrix.GeneralLinearGroup (Fin n) ℤ), u ∈ E n
  | 0, u => by
    have : u = 1 := Units.ext (Matrix.ext fun i => i.elim0)
    rw [this]; exact one_mem _
  | n + 1, u => by
    obtain ⟨g, hg, h00, hcol⟩ := reduce_col0 u
    obtain ⟨h, hh, hB00', hBcol', hBrow⟩ := clear_row0_aux (g * u) h00 hcol n le_rfl
    let B := g * u * h
    have hB00 : B.val 0 0 = 1 := hB00'
    have hBcol : ∀ i : Fin n, B.val i.succ 0 = 0 := hBcol'
    have hrow : ∀ j : Fin n, B.val 0 j.succ = 0 := fun j => hBrow j j.isLt
    have hinv_row : ∀ j : Fin n, B.inv 0 j.succ = 0 := by
      intro j
      have h1 := congrFun (congrFun B.val_inv 0) j.succ
      simp only [Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply_ne (Fin.succ_ne_zero j).symm,
        hB00, one_mul, hrow, zero_mul, Finset.sum_const_zero, add_zero] at h1
      exact h1
    have hinv_col : ∀ i : Fin n, B.inv i.succ 0 = 0 := by
      intro i
      have h1 := congrFun (congrFun B.inv_val i.succ) 0
      simp only [Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply_ne (Fin.succ_ne_zero i),
        hB00, mul_one, hBcol, mul_zero, Finset.sum_const_zero, add_zero] at h1
      exact h1
    let B' : Matrix.GeneralLinearGroup (Fin n) ℤ :=
      { val := Matrix.of fun i j => B.val i.succ j.succ
        inv := Matrix.of fun i j => B.inv i.succ j.succ
        val_inv := by
          ext i j
          have h1 := congrFun (congrFun B.val_inv i.succ) j.succ
          simp only [Matrix.mul_apply, Fin.sum_univ_succ, hBcol i, zero_mul, zero_add] at h1
          simpa [Matrix.mul_apply, Matrix.one_apply, Fin.succ_inj] using h1
        inv_val := by
          ext i j
          have h1 := congrFun (congrFun B.inv_val i.succ) j.succ
          simp only [Matrix.mul_apply, Fin.sum_univ_succ, hinv_col i, zero_mul, zero_add] at h1
          simpa [Matrix.mul_apply, Matrix.one_apply, Fin.succ_inj] using h1 }
    have hB_eq : embGL B' = B := by
      apply Units.ext
      ext i j
      refine Fin.cases ?_ (fun i' => ?_) i <;> refine Fin.cases ?_ (fun j' => ?_) j
      · simpa [embGL, embMat] using hB00.symm
      · simpa [embGL, embMat] using (hrow j').symm
      · simpa [embGL, embMat] using (hBcol i').symm
      · simp [embGL, embMat, B']
    have hB_mem : B ∈ E (n + 1) := by
      rw [← hB_eq]
      exact embGL_mem_E (mem_E n B')
    have hu_eq : u = g⁻¹ * B * h⁻¹ := by simp [B, mul_assoc]
    rw [hu_eq]
    exact mul_mem (mul_mem (inv_mem hg) hB_mem) (inv_mem hh)

/-- Unit 3001: WhiteheadGroup.hasTrivialWhiteheadGroup_of_subsingleton (Vanishing of the Whitehead group for torsion-free groups). Prove exactly this statement; do not change it. -/
theorem proof (G : Type*) [Group G] [Subsingleton G] :
    HasTrivialWhiteheadGroup G := by
  intro n u
  refine ⟨0, ?_⟩
  rw [stabilizeGL_zero]
  have hu := glIntEquiv_mem_closure G (mem_E n ((glIntEquiv G n).symm u))
  simpa using hu

end Thsis.Unit3001
