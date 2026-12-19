import FormalConjectures.Wikipedia.AlbertCyclicityProblem

/-!
# Unit 2951: `AlbertCyclicityProblem.degree_two_isCyclicDivisionAlgebra`

Proves that every 4-dimensional central division algebra `D` over a field `K` (of arbitrary
characteristic) contains a cyclic quadratic Galois subfield `L = AdjoinRoot f` for a separable
irreducible quadratic `f = X² + bX + c ∈ K[X]`.
-/

open AlbertCyclicityProblem Polynomial

namespace Thsis.Unit2951

private lemma linearIndependent_one_self {K D : Type} [Field K] [DivisionRing D] [Algebra K D]
    {y : D} (hy : y ∉ Set.range (algebraMap K D)) :
    LinearIndependent K ![ (1 : D), y ] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    Algebra.smul_def, mul_one] at hg
  by_cases hg1 : g 1 = 0
  · rw [hg1, map_zero, zero_mul, add_zero] at hg
    have hg0 : g 0 = 0 := (map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp hg
    intro i; fin_cases i <;> assumption
  · exfalso
    have hmul : algebraMap K D (g 1) * y = algebraMap K D (-g 0) := by
      rw [map_neg]
      exact eq_neg_of_add_eq_zero_right hg
    have h1_ne : algebraMap K D (g 1) ≠ 0 := fun h =>
      hg1 ((map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp h)
    have hy_eq : y = algebraMap K D ((g 1)⁻¹ * (-g 0)) := by
      rw [map_mul, map_inv₀]
      calc y = (algebraMap K D (g 1))⁻¹ * (algebraMap K D (g 1) * y) := by
            rw [← mul_assoc, inv_mul_cancel₀ h1_ne, one_mul]
        _ = (algebraMap K D (g 1))⁻¹ * algebraMap K D (-g 0) := by rw [hmul]
    exact hy ⟨_, hy_eq.symm⟩

private lemma exists_quadratic_of_not_mem_range {K D : Type} [Field K] [DivisionRing D]
    [Algebra K D] [Algebra.IsCentral K D] [FiniteDimensional K D]
    (hdim : Module.finrank K D = 4) {y : D} (hy : y ∉ Set.range (algebraMap K D)) :
    ∃ b c : K, y ^ 2 + algebraMap K D b * y + algebraMap K D c = 0 := by
  classical
  let A : Subalgebra K D := (Polynomial.aeval y : K[X] →ₐ[K] D).range
  have hA_comm : ∀ a b : A, a * b = b * a := by
    rintro ⟨_, p, rfl⟩ ⟨_, q, rfl⟩
    apply Subtype.ext
    change aeval y p * aeval y q = aeval y q * aeval y p
    rw [← map_mul, mul_comm, map_mul]
  letI : CommRing A := { (inferInstance : Ring A) with mul_comm := hA_comm }
  have hA_fin : FiniteDimensional K A := Submodule.finiteDimensional_of_le (le_top : A.toSubmodule ≤ ⊤)
  have hA_inv : ∀ a : A, a ≠ 0 → ∃ b : A, a * b = 1 := by
    intro a ha
    let lm : A →ₗ[K] A :=
      { toFun := fun x => a * x
        map_add' := fun x z => mul_add a x z
        map_smul' := fun r x => by
          apply Subtype.ext
          change a.1 * (r • x.1) = r • (a.1 * x.1)
          rw [Algebra.smul_def, Algebra.smul_def, ← mul_assoc, ← mul_assoc, Algebra.commutes] }
    have hinj : Function.Injective lm := by
      intro x z hxz
      apply Subtype.ext
      have h0 : a.1 * (x.1 - z.1) = 0 := by
        have hv := congrArg Subtype.val hxz
        change a.1 * x.1 = a.1 * z.1 at hv
        rw [mul_sub, sub_eq_zero]
        exact hv
      have ha1 : a.1 ≠ 0 := fun h => ha (Subtype.ext h)
      exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left ha1)
    exact (LinearMap.injective_iff_surjective.mp hinj) 1
  letI : Field A :=
    { (inferInstance : CommRing A) with
      exists_pair_ne := ⟨0, 1, fun h => zero_ne_one (congrArg Subtype.val h)⟩
      inv := fun a => if h : a = 0 then 0 else (hA_inv a h).choose
      inv_zero := by simp
      mul_inv_cancel := fun a ha => by
        simp only [ha, ↓reduceDIte]
        exact (hA_inv a ha).choose_spec
      nnqsmul := _
      qsmul := _ }
  letI : Module A D :=
    { smul := fun a d => a.1 * d
      one_smul := fun d => one_mul d
      mul_smul := fun a b d => mul_assoc a.1 b.1 d
      smul_zero := fun a => mul_zero a.1
      smul_add := fun a d₁ d₂ => mul_add a.1 d₁ d₂
      add_smul := fun a b d => add_mul a.1 b.1 d
      zero_smul := fun d => zero_mul d }
  letI : IsScalarTower K A D := ⟨fun r a d => by
    change (r • a.1) * d = r • (a.1 * d)
    exact smul_mul_assoc r a.1 d⟩
  have hdim_dvd : Module.finrank K A ∣ 4 := by
    rw [← hdim]
    exact ⟨Module.finrank A D, (Module.finrank_mul_finrank K A D).symm⟩
  have h1_mem : (1 : D) ∈ A := ⟨1, map_one _⟩
  have hy_mem : y ∈ A := ⟨X, aeval_X y⟩
  have hli_A : LinearIndependent K ![(⟨1, h1_mem⟩ : A), ⟨y, hy_mem⟩] := by
    have hli := linearIndependent_one_self (K := K) hy
    refine LinearIndependent.of_comp A.toSubmodule.subtype ?_
    convert hli using 1
    funext i; fin_cases i <;> rfl
  have hA_ge2 : 2 ≤ Module.finrank K A := by
    simpa using hli_A.fintype_card_le_finrank
  have hA_ne4 : Module.finrank K A ≠ 4 := by
    intro h4
    have htop : A.toSubmodule = ⊤ :=
      Submodule.eq_top_of_finrank_eq (show Module.finrank K A = Module.finrank K D by rw [h4, hdim])
    have hy_center : y ∈ Subalgebra.center K D := by
      rw [Subalgebra.mem_center_iff]
      intro d
      have hd : d ∈ A := by
        change d ∈ A.toSubmodule
        rw [htop]; trivial
      exact congrArg Subtype.val (hA_comm ⟨d, hd⟩ ⟨y, hy_mem⟩)
    rw [Algebra.IsCentral.center_eq_bot (K := K) (D := D)] at hy_center
    exact hy hy_center
  have hA_eq2 : Module.finrank K A = 2 := by
    have hle4 : Module.finrank K A ≤ 4 := Nat.le_of_dvd (by decide) hdim_dvd
    have hne3 : Module.finrank K A ≠ 3 := by
      intro h3; rw [h3] at hdim_dvd; norm_num at hdim_dvd
    omega
  have hy2_mem : y ^ 2 ∈ A := ⟨X ^ 2, by simp⟩
  have hnot_li : ¬ LinearIndependent K ![(⟨1, h1_mem⟩ : A), ⟨y, hy_mem⟩, ⟨y ^ 2, hy2_mem⟩] := by
    intro hli
    have hle := hli.fintype_card_le_finrank
    simp [hA_eq2] at hle
  rw [Fintype.linearIndependent_iff] at hnot_li
  push Not at hnot_li
  obtain ⟨g, hsum, i, hgi⟩ := hnot_li
  have hsumD : algebraMap K D (g 0) * 1 + algebraMap K D (g 1) * y +
      algebraMap K D (g 2) * y ^ 2 = 0 := by
    rw [Fin.sum_univ_three] at hsum
    have hv := congrArg (Subtype.val : A → D) hsum
    simp only [Subalgebra.coe_add, Subalgebra.coe_zero, SetLike.val_smul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons, Algebra.smul_def] at hv
    exact hv
  have hg2 : g 2 ≠ 0 := by
    intro hg2_zero
    rw [hg2_zero, map_zero, zero_mul, add_zero] at hsumD
    have hpair : g 0 = 0 ∧ g 1 = 0 := by
      by_cases hg1 : g 1 = 0
      · rw [hg1, map_zero, zero_mul, add_zero, mul_one] at hsumD
        exact ⟨(map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp hsumD, hg1⟩
      · exfalso
        have h1_ne : algebraMap K D (g 1) ≠ 0 := fun h =>
          hg1 ((map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp h)
        have hmul : algebraMap K D (g 1) * y = algebraMap K D (-g 0) := by
          rw [map_neg]; rw [mul_one] at hsumD; exact eq_neg_of_add_eq_zero_right hsumD
        exact hy ⟨(g 1)⁻¹ * (-g 0), by
          rw [map_mul, map_inv₀]
          calc (algebraMap K D (g 1))⁻¹ * algebraMap K D (-g 0)
              = (algebraMap K D (g 1))⁻¹ * (algebraMap K D (g 1) * y) := by rw [hmul]
            _ = y := by rw [← mul_assoc, inv_mul_cancel₀ h1_ne, one_mul]⟩
    fin_cases i
    · exact hgi hpair.1
    · exact hgi hpair.2
    · exact hgi hg2_zero
  refine ⟨(g 2)⁻¹ * g 1, (g 2)⁻¹ * g 0, ?_⟩
  have hinv_ne : algebraMap K D (g 2) ≠ 0 := fun h =>
    hg2 ((map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp h)
  have hmul := congrArg ((algebraMap K D (g 2))⁻¹ * ·) hsumD
  simp only [mul_add, mul_zero, ← mul_assoc, inv_mul_cancel₀ hinv_ne, one_mul, mul_one] at hmul
  simp only [map_mul, map_inv₀]
  calc y ^ 2 + (algebraMap K D (g 2))⁻¹ * algebraMap K D (g 1) * y +
        (algebraMap K D (g 2))⁻¹ * algebraMap K D (g 0)
      = (algebraMap K D (g 2))⁻¹ * algebraMap K D (g 0) +
        (algebraMap K D (g 2))⁻¹ * algebraMap K D (g 1) * y + y ^ 2 := by abel
    _ = 0 := hmul

private lemma quadratic_natDegree {K : Type} [Field K] (b c : K) :
    (X ^ 2 + C b * X + C c : K[X]).natDegree = 2 := by
  have h1 : (X ^ 2 : K[X]).natDegree = 2 := natDegree_X_pow 2
  have h2 : (C b * X + C c : K[X]).natDegree < 2 := by
    refine lt_of_le_of_lt (natDegree_add_le _ _) ?_
    have ha : (C b * X : K[X]).natDegree ≤ 1 := by
      calc (C b * X : K[X]).natDegree
          ≤ (C b : K[X]).natDegree + (X : K[X]).natDegree := natDegree_mul_le
        _ ≤ 0 + 1 := Nat.add_le_add (by simp) natDegree_X_le
        _ = 1 := rfl
    have hb : (C c : K[X]).natDegree ≤ 0 := by simp
    omega
  rw [add_assoc, natDegree_add_eq_left_of_natDegree_lt (by omega), h1]

private lemma quadratic_monic {K : Type} [Field K] (b c : K) :
    (X ^ 2 + C b * X + C c : K[X]).Monic := by
  have h2 : (C b * X + C c : K[X]).degree < (X ^ 2 : K[X]).degree := by
    rw [degree_X_pow]
    refine lt_of_le_of_lt (degree_add_le _ _) ?_
    simp only [max_lt_iff]
    constructor
    · calc (C b * X : K[X]).degree
          ≤ (C b : K[X]).degree + (X : K[X]).degree := degree_mul_le _ _
        _ ≤ 0 + 1 := add_le_add degree_C_le degree_X_le
        _ < 2 := by norm_num
    · exact lt_of_le_of_lt degree_C_le (by norm_num)
  rw [add_assoc]
  exact (monic_X_pow 2).add_of_left h2

private lemma quadratic_irreducible {K D : Type} [Field K] [DivisionRing D] [Algebra K D]
    {y : D} (hy : y ∉ Set.range (algebraMap K D)) {b c : K}
    (heq : y ^ 2 + algebraMap K D b * y + algebraMap K D c = 0) :
    Irreducible (X ^ 2 + C b * X + C c : K[X]) := by
  set f : K[X] := X ^ 2 + C b * X + C c
  have hdeg : f.natDegree = 2 := quadratic_natDegree b c
  have hmon : f.Monic := quadratic_monic b c
  have hroot : aeval y f = 0 := by
    simpa [f, map_add, map_mul, map_pow, aeval_X, aeval_C] using heq
  refine ⟨fun hunit => by have := natDegree_eq_zero_of_isUnit hunit; omega, ?_⟩
  intro p q hpq
  have hp0 : p ≠ 0 := fun h => hmon.ne_zero (by rw [hpq, h, zero_mul])
  have hq0 : q ≠ 0 := fun h => hmon.ne_zero (by rw [hpq, h, mul_zero])
  have hsum_deg : p.natDegree + q.natDegree = 2 := by
    rw [← natDegree_mul hp0 hq0, ← hpq, hdeg]
  by_cases hp_deg : p.natDegree = 0
  · left
    exact isUnit_iff_degree_eq_zero.mpr (by rw [degree_eq_natDegree hp0, hp_deg]; rfl)
  · by_cases hq_deg : q.natDegree = 0
    · right
      exact isUnit_iff_degree_eq_zero.mpr (by rw [degree_eq_natDegree hq0, hq_deg]; rfl)
    · exfalso
      have hp1 : p.natDegree = 1 := by omega
      have hq1 : q.natDegree = 1 := by omega
      have hmul : aeval y p * aeval y q = 0 := by
        rw [← map_mul, ← hpq, hroot]
      have hlin_absurd : ∀ r : K[X], r.natDegree = 1 → aeval y r = 0 → False := by
        intro r hr hr0
        have hr_ne : r ≠ 0 := fun hz => by rw [hz, natDegree_zero] at hr; omega
        have hr_eq : r = C (r.coeff 1) * X + C (r.coeff 0) := eq_X_add_C_of_natDegree_le_one hr.le
        have hlc : r.coeff 1 ≠ 0 := by
          intro h0
          have := leadingCoeff_ne_zero.mpr hr_ne
          rw [leadingCoeff, hr] at this
          exact this h0
        rw [hr_eq] at hr0
        simp only [map_add, map_mul, aeval_C, aeval_X] at hr0
        have hlc_D : algebraMap K D (r.coeff 1) ≠ 0 := fun h =>
          hlc ((map_eq_zero_iff (algebraMap K D) (algebraMap K D).injective).mp h)
        have hy_eq : y = algebraMap K D ((r.coeff 1)⁻¹ * (-r.coeff 0)) := by
          rw [map_mul, map_inv₀, map_neg]
          have h1 : algebraMap K D (r.coeff 1) * y = -algebraMap K D (r.coeff 0) :=
            eq_neg_of_add_eq_zero_left hr0
          calc y = (algebraMap K D (r.coeff 1))⁻¹ * (algebraMap K D (r.coeff 1) * y) := by
                rw [← mul_assoc, inv_mul_cancel₀ hlc_D, one_mul]
            _ = (algebraMap K D (r.coeff 1))⁻¹ * (-algebraMap K D (r.coeff 0)) := by rw [h1]
        exact hy ⟨_, hy_eq.symm⟩
      rcases mul_eq_zero.mp hmul with hp_zero | hq_zero
      · exact hlin_absurd p hp1 hp_zero
      · exact hlin_absurd q hq1 hq_zero

private lemma separable_of_irreducible_deriv_ne_zero {K : Type} [Field K] {f : K[X]}
    (hf : Irreducible f) (hd : f.derivative ≠ 0) : f.Separable := by
  classical
  unfold Polynomial.Separable
  have hgcd_u : IsUnit (EuclideanDomain.gcd f f.derivative) := by
    by_contra hgcd_nu
    have hdiv : EuclideanDomain.gcd f f.derivative ∣ f := EuclideanDomain.gcd_dvd_left _ _
    have hdiv_d : EuclideanDomain.gcd f f.derivative ∣ f.derivative := EuclideanDomain.gcd_dvd_right _ _
    have hassoc : Associated f (EuclideanDomain.gcd f f.derivative) :=
      (hf.dvd_iff.mp hdiv).resolve_left hgcd_nu
    have hf_dvd_d : f ∣ f.derivative := hassoc.dvd.trans hdiv_d
    have hle : f.natDegree ≤ f.derivative.natDegree := natDegree_le_of_dvd hf_dvd_d hd
    have hlt : f.derivative.natDegree < f.natDegree :=
      natDegree_derivative_lt (fun h0 => by rw [derivative_of_natDegree_zero h0] at hd; exact hd rfl)
    omega
  exact isCoprime_of_dvd f f.derivative (fun h => hd h.2) (fun _ hnu _ hgf hgd =>
    hnu (isUnit_of_dvd_unit (EuclideanDomain.dvd_gcd hgf hgd) hgcd_u))

private lemma exists_separable_quadratic {K D : Type} [Field K] [DivisionRing D] [Algebra K D]
    [Algebra.IsCentral K D] [FiniteDimensional K D] (hdim : Module.finrank K D = 4) :
    ∃ (y : D) (b c : K),
      y ∉ Set.range (algebraMap K D) ∧
      y ^ 2 + algebraMap K D b * y + algebraMap K D c = 0 ∧
      (X ^ 2 + C b * X + C c : K[X]).Separable := by
  have hex_x : ∃ x : D, x ∉ Set.range (algebraMap K D) := by
    by_contra hall
    push Not at hall
    have htop : LinearMap.range (Algebra.linearMap K D) = ⊤ :=
      eq_top_iff.mpr fun x _ => hall x
    have hle1 : Module.finrank K (LinearMap.range (Algebra.linearMap K D)) ≤ 1 := by
      have := LinearMap.finrank_range_le (Algebra.linearMap K D)
      simpa [Module.finrank_self] using this
    rw [htop, finrank_top, hdim] at hle1
    omega
  obtain ⟨x, hx⟩ := hex_x
  obtain ⟨b₀, c₀, hx_eq⟩ := exists_quadratic_of_not_mem_range hdim hx
  have hderiv : ∀ b c : K, (X ^ 2 + C b * X + C c : K[X]).derivative = C (2 : K) * X + C b := by
    intro b c
    simp [derivative_add, derivative_mul, map_ofNat]
    norm_num
  by_cases h2 : (2 : K) ≠ 0
  · refine ⟨x, b₀, c₀, hx, hx_eq, ?_⟩
    refine separable_of_irreducible_deriv_ne_zero (quadratic_irreducible hx hx_eq) ?_
    rw [hderiv]
    intro h0
    have hc1 := congrArg (fun p : K[X] => p.coeff 1) h0
    simp at hc1
    exact h2 hc1
  · push Not at h2
    by_cases hb0 : b₀ ≠ 0
    · refine ⟨x, b₀, c₀, hx, hx_eq, ?_⟩
      refine separable_of_irreducible_deriv_ne_zero (quadratic_irreducible hx hx_eq) ?_
      rw [hderiv, h2, map_zero, zero_mul, zero_add]
      exact C_ne_zero.mpr hb0
    · push Not at hb0
      have hx2 : x ^ 2 = algebraMap K D (-c₀) := by
        rw [hb0, map_zero, zero_mul, add_zero] at hx_eq
        rw [map_neg]
        exact eq_neg_of_add_eq_zero_left hx_eq
      have h2D : (2 : D) = 0 := by
        rw [← map_ofNat (algebraMap K D) 2, h2, map_zero]
      have hadd_self : ∀ a : D, a + a = 0 := fun a => by
        calc a + a = (1 + 1 : D) * a := by rw [add_mul, one_mul]
          _ = 0 * a := by rw [show (1 + 1 : D) = (2 : D) by norm_num, h2D]
          _ = 0 := zero_mul a
      have hneg_eq : ∀ a : D, -a = a := fun a => by
        have h : -a + a = 0 := neg_add_cancel a
        have h' : a + a = 0 := hadd_self a
        exact add_right_cancel (h.trans h'.symm)
      have hx_ne0 : x ≠ 0 := fun h0 => hx ⟨0, by simp [h0]⟩
      have hx_not_center : x ∉ Subalgebra.center K D := by
        rw [Algebra.IsCentral.center_eq_bot (K := K) (D := D)]
        exact hx
      have hex_z : ∃ z : D, z * x ≠ x * z := by
        by_contra hall
        push Not at hall
        exact hx_not_center (Subalgebra.mem_center_iff.mpr hall)
      obtain ⟨z, hzx⟩ := hex_z
      let w : D := x * z + z * x
      have hw_ne0 : w ≠ 0 := by
        intro hw0
        apply hzx
        calc z * x = -(x * z) := eq_neg_of_add_eq_zero_right hw0
          _ = x * z := hneg_eq _
      have hxw : x * w = w * x := by
        dsimp [w]
        rw [mul_add, add_mul, ← mul_assoc, ← sq, hx2, mul_assoc,
            Algebra.commutes (-c₀) z, ← hx2, sq, mul_assoc, add_comm]
      have hwinvx : w⁻¹ * x = x * w⁻¹ := by
        calc w⁻¹ * x = w⁻¹ * (x * w) * w⁻¹ := by
              rw [mul_assoc, mul_assoc, mul_inv_cancel₀ hw_ne0, mul_one]
          _ = w⁻¹ * (w * x) * w⁻¹ := by rw [hxw]
          _ = x * w⁻¹ := by rw [← mul_assoc, inv_mul_cancel₀ hw_ne0, one_mul]
      let y : D := w⁻¹ * (x * z)
      have hcomm_xy : x * y + y * x = x := by
        dsimp [y]
        have h1 : x * (w⁻¹ * (x * z)) = w⁻¹ * (x * (x * z)) := by
          rw [← mul_assoc, ← hwinvx, mul_assoc]
        have h2 : w⁻¹ * (x * z) * x = w⁻¹ * (x * (z * x)) := by
          rw [mul_assoc, mul_assoc]
        rw [h1, h2, ← mul_add, ← mul_add]
        change w⁻¹ * (x * w) = x
        rw [hxw, ← mul_assoc, inv_mul_cancel₀ hw_ne0, one_mul]
      have hconj_y : x * y * x⁻¹ = y + 1 := by
        have h1 : x * y = y * x + x := by
          calc x * y = (x * y + y * x) + y * x := by
                rw [add_assoc, hadd_self, add_zero]
            _ = x + y * x := by rw [hcomm_xy]
            _ = y * x + x := add_comm _ _
        rw [h1, add_mul, mul_assoc, mul_inv_cancel₀ hx_ne0, mul_one]
      have hy_not_mem : y ∉ Set.range (algebraMap K D) := by
        rintro ⟨k, hk⟩
        have hcy : x * y * x⁻¹ = y := by
          rw [← hk, ← Algebra.commutes k x, mul_assoc, mul_inv_cancel₀ hx_ne0, mul_one]
        rw [hconj_y] at hcy
        have h10 : (1 : D) = 0 := by
          have := congrArg (fun t => t - y) hcy
          simp at this
        exact one_ne_zero h10
      obtain ⟨b, c, hy_eq⟩ := exists_quadratic_of_not_mem_range hdim hy_not_mem
      have hb_ne0 : b ≠ 0 := by
        intro hb0'
        rw [hb0', map_zero, zero_mul, add_zero] at hy_eq
        have hconj_sq : x * y ^ 2 * x⁻¹ = y ^ 2 + 1 := by
          calc x * y ^ 2 * x⁻¹ = (x * y * x⁻¹) * (x * y * x⁻¹) := by
                simp only [sq, mul_assoc, inv_mul_cancel_left₀ hx_ne0]
            _ = (y + 1) * (y + 1) := by rw [hconj_y]
            _ = y ^ 2 + (y + y) + 1 := by noncomm_ring
            _ = y ^ 2 + 1 := by rw [hadd_self, add_zero]
        have hconj_eq : x * (y ^ 2 + algebraMap K D c) * x⁻¹ = 0 := by
          rw [hy_eq, mul_zero, zero_mul]
        rw [mul_add, add_mul, hconj_sq, ← Algebra.commutes c x, mul_assoc,
            mul_inv_cancel₀ hx_ne0, mul_one] at hconj_eq
        have h10 : (1 : D) = 0 := by
          calc (1 : D) = (y ^ 2 + algebraMap K D c) + 1 := by rw [hy_eq, zero_add]
            _ = y ^ 2 + 1 + algebraMap K D c := by abel
            _ = 0 := hconj_eq
        exact one_ne_zero h10
      refine ⟨y, b, c, hy_not_mem, hy_eq, ?_⟩
      refine separable_of_irreducible_deriv_ne_zero (quadratic_irreducible hy_not_mem hy_eq) ?_
      rw [hderiv, h2, map_zero, zero_mul, zero_add]
      exact C_ne_zero.mpr hb_ne0

/-- Unit 2951: AlbertCyclicityProblem.degree_two_isCyclicDivisionAlgebra (Albert's cyclicity problem for prime-degree division algebras). Prove exactly this statement; do not change it. -/
theorem proof (K D : Type) [Field K] [DivisionRing D] [Algebra K D]
    [Algebra.IsCentral K D] [FiniteDimensional K D]
    (hdim : Module.finrank K D = 4) :
    IsCyclicDivisionAlgebra K D := by
  obtain ⟨y, b, c, hy, hy_eq, hf_sep⟩ := exists_separable_quadratic hdim
  let f : K[X] := X ^ 2 + C b * X + C c
  have hf_irred : Irreducible f := quadratic_irreducible hy hy_eq
  have hf_deg : f.natDegree = 2 := quadratic_natDegree b c
  have hf_ne : f ≠ 0 := hf_irred.ne_zero
  letI : Fact (Irreducible f) := ⟨hf_irred⟩
  let L : Type := AdjoinRoot f
  let hPB : PowerBasis K L := AdjoinRoot.powerBasis hf_ne
  have : FiniteDimensional K L := Module.Finite.of_basis hPB.basis
  have hfinrank : Module.finrank K L = 2 := by
    rw [hPB.finrank]
    exact (AdjoinRoot.powerBasis_dim hf_ne).trans hf_deg
  have hroot_y : aeval y f = 0 := by
    simpa [f, map_add, map_mul, map_pow, aeval_X, aeval_C] using hy_eq
  let emb : L →ₐ[K] D :=
    Ideal.Quotient.liftₐ (Ideal.span {f}) (aeval y) fun p hp => by
      obtain ⟨q, rfl⟩ := Ideal.mem_span_singleton.mp hp
      rw [map_mul, hroot_y, zero_mul]
  let α : L := AdjoinRoot.root f
  let β : L := -(algebraMap K L b) - α
  have hα_root : α ^ 2 + algebraMap K L b * α + algebraMap K L c = 0 := by
    have h := AdjoinRoot.eval₂_root f
    change eval₂ (algebraMap K L) α f = 0 at h
    simpa [f, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C] using h
  have hfact : f.map (algebraMap K L) = (X - C α) * (X - C β) := by
    have hsum : α + β = -(algebraMap K L b) := by dsimp [β]; ring
    have hprod : α * β = algebraMap K L c := by
      dsimp [β]
      linear_combination -hα_root
    have hmap : f.map (algebraMap K L) =
        X ^ 2 + C (algebraMap K L b) * X + C (algebraMap K L c) := by
      simp [f, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow]
    rw [hmap]
    calc X ^ 2 + C (algebraMap K L b) * X + C (algebraMap K L c)
        = X ^ 2 - C (α + β) * X + C (α * β) := by
          rw [hsum, hprod, map_neg]; ring
      _ = (X - C α) * (X - C β) := by simp [map_add, map_mul]; ring
  have hsplits : (f.map (algebraMap K L)).Splits := by
    rw [hfact]
    exact Splits.mul (Splits.X_sub_C α) (Splits.X_sub_C β)
  have hadj_top : Algebra.adjoin K (f.rootSet L) = ⊤ := by
    rw [eq_top_iff]
    intro z _
    have hα_mem : α ∈ f.rootSet L := by
      rw [mem_rootSet_of_ne hf_ne]
      simpa [f, α, map_add, map_mul, map_pow, aeval_X, aeval_C] using hα_root
    induction z using AdjoinRoot.induction_on with
    | ih p =>
      have heq : AdjoinRoot.mk f p = aeval α p := (AdjoinRoot.aeval_eq p).symm
      rw [heq]
      refine Algebra.adjoin_mono (Set.singleton_subset_iff.mpr hα_mem) ?_
      exact Polynomial.aeval_mem_adjoin_singleton K α
  have : f.IsSplittingField K L := ⟨hsplits, hadj_top⟩
  have : IsGalois K L := IsGalois.of_separable_splitting_field hf_sep
  have hcard : Nat.card (L ≃ₐ[K] L) = 2 := by
    rw [IsGalois.card_aut_eq_finrank, hfinrank]
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hcyc : IsCyclic (L ≃ₐ[K] L) := isCyclic_of_prime_card hcard
  exact ⟨L, inferInstance, inferInstance, inferInstance, ⟨emb⟩, inferInstance, hcyc,
    by rw [hfinrank, hdim]; norm_num⟩

end Thsis.Unit2951
