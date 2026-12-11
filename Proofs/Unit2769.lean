import Statements.Thesis.Erdos278

open Thesis.Erdos278 Thesis.Erdos278.Erdos278

namespace Thsis.Unit2769

/-- The covered residues in `[0, L)`. -/
def S (A : Finset ℕ) (a : ℕ → ℤ) : Finset ℕ :=
  (Finset.range (period A)).filter
      (fun x : ℕ => ∃ n ∈ A, (x : ℤ) ≡ a n [ZMOD (n : ℤ)])

lemma unionDensity_eq (A : Finset ℕ) (a : ℕ → ℤ) :
    unionDensity A a = (S A a).card / (period A : ℚ) := rfl

lemma dvd_period {A : Finset ℕ} {n : ℕ} (hn : n ∈ A) : n ∣ period A :=
  Finset.dvd_lcm (f := id) hn

lemma period_ne_zero {A : Finset ℕ} (hA : ∀ n ∈ A, 0 < n) : period A ≠ 0 := by
  unfold period
  rw [Ne, Finset.lcm_eq_zero_iff]
  rintro ⟨x, hx, h0⟩
  exact (hA x hx).ne' h0

/-- Choose an element of minimal `p`-adic valuation. -/
noncomputable def pick (p : ℕ) (F : Finset ℕ) : ℕ :=
  if h : F.Nonempty then Classical.choose (F.exists_min_image (fun n => n.factorization p) h)
  else 0

lemma pick_spec (p : ℕ) (F : Finset ℕ) (h : F.Nonempty) :
    pick p F ∈ F ∧ ∀ n ∈ F, (pick p F).factorization p ≤ n.factorization p := by
  unfold pick
  rw [dif_pos h]
  exact Classical.choose_spec (F.exists_min_image (fun n => n.factorization p) h)

lemma step (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n) (p : ℕ) (hp : p.Prime) (a : ℕ → ℤ)
    (u w : ℤ)
    (hu0 : ((p ^ (period A).factorization p : ℕ) : ℤ) ∣ u)
    (hu1 : u ≡ 1 [ZMOD ((period A / p ^ (period A).factorization p : ℕ) : ℤ)])
    (hw1 : w ≡ 1 [ZMOD ((p ^ (period A).factorization p : ℕ) : ℤ)])
    (hw0 : ((period A / p ^ (period A).factorization p : ℕ) : ℤ) ∣ w) :
    (S A (fun n => a n * u)).card ≤ (S A a).card := by
  set L := period A with hLdef
  have hL0 : L ≠ 0 := period_ne_zero hA
  have hLpos : (0 : ℤ) < (L : ℤ) := by exact_mod_cast Nat.pos_of_ne_zero hL0
  set q := p ^ L.factorization p with hq
  set m := L / p ^ L.factorization p with hm
  have hmL : (m : ℤ) ∣ (L : ℤ) := by exact_mod_cast Nat.ordCompl_dvd L p
  -- the set of active moduli
  let N : ℕ → Finset ℕ := fun x =>
    A.filter (fun n => (x : ℤ) ≡ a n [ZMOD ((n / p ^ n.factorization p : ℕ) : ℤ)])
  let s : ℕ → ℤ := fun x => a (pick p (N x)) * w
  let φ : ℕ → ℕ := fun x => (((x : ℤ) + s x) % (L : ℤ)).toNat
  have hmn : ∀ n ∈ A, ((n / p ^ n.factorization p : ℕ) : ℤ) ∣ (m : ℤ) := by
    intro n hn
    exact_mod_cast Nat.ordCompl_dvd_ordCompl_of_dvd (dvd_period hn) p
  have hqn : ∀ n ∈ A, ((p ^ n.factorization p : ℕ) : ℤ) ∣ (q : ℤ) := by
    intro n hn
    exact_mod_cast Nat.ordProj_dvd_ordProj_of_dvd hL0 (dvd_period hn) p
  -- N x depends only on x mod m
  have hN : ∀ x y : ℕ, (x : ℤ) ≡ (y : ℤ) [ZMOD (m : ℤ)] → N x = N y := by
    intro x y hxy
    apply Finset.filter_congr
    intro n hn
    have h' := hxy.of_dvd (hmn n hn)
    constructor
    · intro h; exact h'.symm.trans h
    · intro h; exact h'.trans h
  have hsm : ∀ x, s x ≡ 0 [ZMOD (m : ℤ)] := by
    intro x
    exact Int.modEq_zero_iff_dvd.mpr (Dvd.dvd.mul_left hw0 _)
  apply Finset.card_le_card_of_injOn φ
  · -- maps into S A a
    intro x hx
    simp only [S, Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hx
    obtain ⟨hxL, n0, hn0, hx0⟩ := hx
    have hn0N : n0 ∈ N x := by
      simp only [N, Finset.mem_filter]
      refine ⟨hn0, ?_⟩
      have h1 := hx0.of_dvd (show ((n0 / p ^ n0.factorization p : ℕ) : ℤ) ∣ (n0 : ℤ) by
        exact_mod_cast Nat.ordCompl_dvd n0 p)
      have h2 : a n0 * u ≡ a n0 * 1 [ZMOD ((n0 / p ^ n0.factorization p : ℕ) : ℤ)] :=
        Int.ModEq.mul_left _ (hu1.of_dvd (hmn n0 hn0))
      simpa using h1.trans h2
    obtain ⟨hpm, hmin⟩ := pick_spec p (N x) ⟨n0, hn0N⟩
    set ns := pick p (N x) with hns
    have hnsA : ns ∈ A := (Finset.mem_filter.mp hpm).1
    have hnsx : (x : ℤ) ≡ a ns [ZMOD ((ns / p ^ ns.factorization p : ℕ) : ℤ)] :=
      (Finset.mem_filter.mp hpm).2
    have hns_le : ns.factorization p ≤ n0.factorization p := hmin n0 hn0N
    simp only [S, Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq]
    have hnn : 0 ≤ ((x : ℤ) + s x) % (L : ℤ) := Int.emod_nonneg _ hLpos.ne'
    have hlt : ((x : ℤ) + s x) % (L : ℤ) < L := Int.emod_lt_of_pos _ hLpos
    have hφ : ((φ x : ℕ) : ℤ) = ((x : ℤ) + s x) % (L : ℤ) := Int.toNat_of_nonneg hnn
    refine ⟨by omega, ns, hnsA, ?_⟩
    rw [hφ]
    have hnsL : (ns : ℤ) ∣ (L : ℤ) := by exact_mod_cast dvd_period hnsA
    refine (Int.mod_modEq _ _).of_dvd hnsL |>.trans ?_
    -- split ns into its p-part and p'-part
    have hns0 : ns ≠ 0 := (hA ns hnsA).ne'
    have hsplit : ((p ^ ns.factorization p : ℕ) : ℤ) * ((ns / p ^ ns.factorization p : ℕ) : ℤ)
        = (ns : ℤ) := by exact_mod_cast Nat.ordProj_mul_ordCompl_eq_self ns p
    rw [← hsplit, ← Int.modEq_and_modEq_iff_modEq_mul]
    · constructor
      · -- modulo the p-part
        have hq0 : ((p ^ ns.factorization p : ℕ) : ℤ) ∣ ((p ^ n0.factorization p : ℕ) : ℤ) := by
          exact_mod_cast pow_dvd_pow p hns_le
        have hxq : (x : ℤ) ≡ 0 [ZMOD ((p ^ ns.factorization p : ℕ) : ℤ)] := by
          have h1 := hx0.of_dvd (show ((p ^ n0.factorization p : ℕ) : ℤ) ∣ (n0 : ℤ) by
            exact_mod_cast Nat.ordProj_dvd n0 p)
          have h2 : a n0 * u ≡ 0 [ZMOD ((p ^ n0.factorization p : ℕ) : ℤ)] :=
            Int.modEq_zero_iff_dvd.mpr (Dvd.dvd.mul_left ((hqn n0 hn0).trans hu0) _)
          exact (h1.trans h2).of_dvd hq0
        have hsq : s x ≡ a ns [ZMOD ((p ^ ns.factorization p : ℕ) : ℤ)] := by
          have := Int.ModEq.mul_left (a ns) (hw1.of_dvd (hqn ns hnsA))
          simpa [s, ← hns] using this
        simpa using hxq.add hsq
      · -- modulo the p'-part
        have hs0 : s x ≡ 0 [ZMOD ((ns / p ^ ns.factorization p : ℕ) : ℤ)] :=
          (hsm x).of_dvd (hmn ns hnsA)
        simpa using hnsx.add hs0
    · simp only [Int.natAbs_natCast]
      exact Nat.Coprime.pow_left _ (Nat.coprime_ordCompl hp hns0)
  · -- injective
    intro x hx y hy hxy
    simp only [S, Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at hx hy
    have hnnx : 0 ≤ ((x : ℤ) + s x) % (L : ℤ) := Int.emod_nonneg _ hLpos.ne'
    have hnny : 0 ≤ ((y : ℤ) + s y) % (L : ℤ) := Int.emod_nonneg _ hLpos.ne'
    have h1 : ((x : ℤ) + s x) ≡ ((y : ℤ) + s y) [ZMOD (L : ℤ)] := by
      have := congrArg (fun k : ℕ => (k : ℤ)) hxy
      simp only [φ, Int.toNat_of_nonneg hnnx, Int.toNat_of_nonneg hnny] at this
      exact this
    have h2 : (x : ℤ) ≡ (y : ℤ) [ZMOD (m : ℤ)] := by
      have h3 := h1.of_dvd hmL
      have h5 : (x : ℤ) + s x ≡ (x : ℤ) [ZMOD (m : ℤ)] := by
        simpa using (Int.ModEq.refl (x : ℤ)).add (hsm x)
      have h6 : (y : ℤ) + s y ≡ (y : ℤ) [ZMOD (m : ℤ)] := by
        simpa using (Int.ModEq.refl (y : ℤ)).add (hsm y)
      exact h5.symm.trans (h3.trans h6)
    have hs : s x = s y := by simp only [s, hN x y h2]
    rw [hs] at h1
    have h7 := Int.ModEq.add_right_cancel' (s y) h1
    have hx' : (x : ℤ) < L := by exact_mod_cast hx.1
    have hy' : (y : ℤ) < L := by exact_mod_cast hy.1
    have : (x : ℤ) = y := by
      unfold Int.ModEq at h7
      rwa [Int.emod_eq_of_lt (by positivity) hx', Int.emod_eq_of_lt (by positivity) hy'] at h7
    exact_mod_cast this

lemma exists_uw (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n) (p : ℕ) (hp : p.Prime) :
    ∃ u w : ℤ, ((p ^ (period A).factorization p : ℕ) : ℤ) ∣ u ∧
      u ≡ 1 [ZMOD ((period A / p ^ (period A).factorization p : ℕ) : ℤ)] ∧
      w ≡ 1 [ZMOD ((p ^ (period A).factorization p : ℕ) : ℤ)] ∧
      ((period A / p ^ (period A).factorization p : ℕ) : ℤ) ∣ w := by
  have hL0 : period A ≠ 0 := period_ne_zero hA
  have hcop : Nat.Coprime (p ^ (period A).factorization p)
      (period A / p ^ (period A).factorization p) :=
    (Nat.coprime_ordCompl hp hL0).pow_left _
  have hic := Nat.isCoprime_iff_coprime.mpr hcop
  obtain ⟨α, β, hab⟩ := hic
  refine ⟨α * _, β * _, dvd_mul_left _ _, ?_, ?_, dvd_mul_left _ _⟩
  · exact (Int.modEq_iff_dvd.mpr ⟨-β, by linarith⟩).symm
  · exact (Int.modEq_iff_dvd.mpr ⟨-α, by linarith⟩).symm

lemma iter (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n) (F : Finset ℕ) (hF : ∀ p ∈ F, p.Prime) :
    ∃ U : ℤ, (∀ p ∈ F, ((p ^ (period A).factorization p : ℕ) : ℤ) ∣ U) ∧
      ∀ a : ℕ → ℤ, (S A (fun n => a n * U)).card ≤ (S A a).card := by
  induction F using Finset.induction_on with
  | empty => exact ⟨1, by simp, fun a => by simp⟩
  | @insert p F hpF ih =>
    obtain ⟨U, hU, hUa⟩ := ih (fun r hr => hF r (Finset.mem_insert_of_mem hr))
    have hp := hF p (Finset.mem_insert_self p F)
    obtain ⟨u, w, hu0, hu1, hw1, hw0⟩ := exists_uw A hA p hp
    refine ⟨U * u, ?_, ?_⟩
    · intro r hr
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact Dvd.dvd.mul_left hu0 _
      · exact Dvd.dvd.mul_right (hU r hr) _
    · intro a
      have := step A hA p hp (fun n => a n * U) u w hu0 hu1 hw1 hw0
      simp only [mul_assoc] at this
      exact this.trans (hUa a)

theorem proof :
    ∀ A : Finset ℕ, (∀ n ∈ A, 0 < n) →
      ∃ c : ℤ, ∀ a : ℕ → ℤ, (∀ n ∈ A, 0 ≤ a n ∧ a n < (n : ℤ)) →
        unionDensity A (fun n => c % (n : ℤ)) ≤ unionDensity A a := by
  intro A hA
  refine ⟨0, fun a _ => ?_⟩
  obtain ⟨U, hU, hUa⟩ := iter A hA (period A).primeFactors
    (fun p hp => Nat.prime_of_mem_primeFactors hp)
  have hL0 := period_ne_zero hA
  have hLU : ((period A : ℕ) : ℤ) ∣ U := by
    rcases eq_or_ne U 0 with h | h
    · rw [h]; exact dvd_zero _
    · rw [Int.natCast_dvd]
      have hU0 : U.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr h
      rw [← Nat.factorization_prime_le_iff_dvd hL0 hU0]
      intro p hp
      by_cases hpL : p ∈ (period A).primeFactors
      · have := hU p hpL
        rw [Int.natCast_dvd] at this
        exact (hp.pow_dvd_iff_le_factorization hU0).mp this
      · have hnd : ¬ p ∣ period A := fun hd =>
          hpL (Nat.mem_primeFactors.mpr ⟨hp, hd, hL0⟩)
        rw [Nat.factorization_eq_zero_of_not_dvd hnd]
        exact Nat.zero_le _
  have hS : S A (fun n => a n * U) = S A (fun n => (0 : ℤ) % (n : ℤ)) := by
    unfold S
    apply Finset.filter_congr
    intro x _
    constructor
    · rintro ⟨n, hn, h⟩
      refine ⟨n, hn, h.trans ?_⟩
      have h0 : a n * U ≡ 0 [ZMOD (n : ℤ)] := Int.modEq_zero_iff_dvd.mpr
        (Dvd.dvd.mul_left ((Int.natCast_dvd_natCast.mpr (dvd_period hn)).trans hLU) _)
      simpa using h0
    · rintro ⟨n, hn, h⟩
      refine ⟨n, hn, h.trans ?_⟩
      have h0 : a n * U ≡ 0 [ZMOD (n : ℤ)] := Int.modEq_zero_iff_dvd.mpr
        (Dvd.dvd.mul_left ((Int.natCast_dvd_natCast.mpr (dvd_period hn)).trans hLU) _)
      simpa using h0.symm
  rw [unionDensity_eq, unionDensity_eq, ← hS]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast hUa a

end Thsis.Unit2769
