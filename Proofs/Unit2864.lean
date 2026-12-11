import Statements.Thesis.Erdos791

open Thesis.Erdos791 Thesis.Erdos791.Erdos791

namespace Thsis.Unit2864

/-- A basis for `[0, 7k²]` with at most `5k + 2` elements: the blocks `[0, k]`,
`{0, k, …, (2k-1)k}`, `{2k² + j(k+1) : j < k}` and `[4k², 4k² + k]`. -/
def Ak (k : ℕ) : Finset ℕ :=
  Finset.range (k + 1) ∪ (Finset.range (2 * k)).image (fun i => i * k) ∪
    (Finset.range k).image (fun j => 2 * k * k + j * (k + 1)) ∪
    (Finset.range (k + 1)).image (fun r => 4 * k * k + r)

lemma card_Ak (k : ℕ) : (Ak k).card ≤ 5 * k + 2 := by
  unfold Ak
  have a1 := Finset.card_union_le (Finset.range (k + 1) ∪ (Finset.range (2 * k)).image (fun i => i * k) ∪
    (Finset.range k).image (fun j => 2 * k * k + j * (k + 1)))
    ((Finset.range (k + 1)).image (fun r => 4 * k * k + r))
  have a2 := Finset.card_union_le (Finset.range (k + 1) ∪ (Finset.range (2 * k)).image (fun i => i * k))
    ((Finset.range k).image (fun j => 2 * k * k + j * (k + 1)))
  have a3 := Finset.card_union_le (Finset.range (k + 1)) ((Finset.range (2 * k)).image (fun i => i * k))
  have b1 : ((Finset.range (2 * k)).image (fun i => i * k)).card ≤ 2 * k :=
    Finset.card_image_le.trans (by simp)
  have b2 : ((Finset.range k).image (fun j => 2 * k * k + j * (k + 1))).card ≤ k :=
    Finset.card_image_le.trans (by simp)
  have b3 : ((Finset.range (k + 1)).image (fun r => 4 * k * k + r)).card ≤ k + 1 :=
    Finset.card_image_le.trans (by simp)
  have b4 : (Finset.range (k + 1)).card = k + 1 := by simp
  omega

lemma memI {k r : ℕ} (h : r < k + 1) : r ∈ Ak k := by
  unfold Ak; simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range]
  exact Or.inl (Or.inl (Or.inl h))

lemma memH {k i : ℕ} (h : i < 2 * k) : i * k ∈ Ak k := by
  unfold Ak; simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range]
  exact Or.inl (Or.inl (Or.inr ⟨i, h, rfl⟩))

lemma memD {k j : ℕ} (h : j < k) : 2 * k * k + j * (k + 1) ∈ Ak k := by
  unfold Ak; simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range]
  exact Or.inl (Or.inr ⟨j, h, rfl⟩)

lemma memI2 {k r : ℕ} (h : r < k + 1) : 4 * k * k + r ∈ Ak k := by
  unfold Ak; simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range]
  exact Or.inr ⟨r, h, rfl⟩

lemma basis (k : ℕ) (hk : 0 < k) : IsBasisFor (7 * k * k) (Ak k) := by
  constructor
  · intro a ha
    unfold Ak at ha
    simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range] at ha
    rcases ha with ((h | ⟨i, hi, rfl⟩) | ⟨j, hj, rfl⟩) | ⟨r, hr, rfl⟩
    · nlinarith
    · nlinarith
    · nlinarith
    · nlinarith
  · intro m hm
    have hk1 : 0 < k + 1 := by omega
    by_cases h1 : m < 2 * k * k
    · -- [0, 2k²): H + I
      have hqr := Nat.div_add_mod' m k
      have hr := Nat.mod_lt m hk
      generalize m / k = q at *
      generalize m % k = r at *
      have hq : q < 2 * k := by nlinarith
      exact ⟨q * k, memH hq, r, memI (by omega), hqr⟩
    by_cases h2 : m < 3 * k * k
    · -- [2k², 3k²): D + I
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show 2 * k * k ≤ m by omega)
      have hqr := Nat.div_add_mod' t (k + 1)
      have hr := Nat.mod_lt t hk1
      generalize t / (k + 1) = j at *
      generalize t % (k + 1) = r at *
      have hj : j < k := by nlinarith
      refine ⟨2 * k * k + j * (k + 1), memD hj, r, memI hr, ?_⟩
      omega
    by_cases h3 : m < 4 * k * k
    · -- [3k², 4k²): H + D
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show 2 * k * k ≤ m by omega)
      have hqr := Nat.div_add_mod' t k
      have hr := Nat.mod_lt t hk
      generalize t / k = q at *
      generalize t % k = r at *
      have hq : q < 2 * k := by nlinarith
      have hq' : k ≤ q := by nlinarith
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show r ≤ q by omega)
      refine ⟨d * k, memH (by omega), 2 * k * k + r * (k + 1), memD hr, ?_⟩
      rw [← hqr]; ring
    by_cases h4 : m < 6 * k * k
    · -- [4k², 6k²): I2 + H
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show 4 * k * k ≤ m by omega)
      have hqr := Nat.div_add_mod' t k
      have hr := Nat.mod_lt t hk
      generalize t / k = q at *
      generalize t % k = r at *
      have hq : q < 2 * k := by nlinarith
      refine ⟨4 * k * k + r, memI2 (by omega), q * k, memH hq, ?_⟩
      omega
    · -- [6k², 7k²]: I2 + D
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le (show 6 * k * k ≤ m by omega)
      have hqr := Nat.div_add_mod' t (k + 1)
      have hr := Nat.mod_lt t hk1
      generalize t / (k + 1) = j at *
      generalize t % (k + 1) = r at *
      have hj : j < k := by nlinarith
      refine ⟨4 * k * k + r, memI2 hr, 2 * k * k + j * (k + 1), memD hj, ?_⟩
      rw [← hqr]; ring

lemma g_le (k : ℕ) (hk : 0 < k) : g (7 * k * k) ≤ 5 * k + 2 := by
  have hmem : (Ak k).card ∈ {c : ℕ | ∃ A : Finset ℕ, IsBasisFor (7 * k * k) A ∧ A.card = c} :=
    ⟨Ak k, basis k hk, rfl⟩
  unfold g
  exact (Nat.sInf_le hmem).trans (card_Ak k)

theorem proof : ¬ (Asymptotics.IsEquivalent Filter.atTop (fun n : ℕ => (g n : ℝ))
      (fun n : ℕ => 2 * Real.sqrt n)) := by
  intro h
  have hz : ∀ᶠ n : ℕ in Filter.atTop, (2 * Real.sqrt n) ≠ 0 := by
    filter_upwards [Filter.eventually_ge_atTop 1] with n hn
    have : (0 : ℝ) < Real.sqrt n := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    positivity
  have ht := (Asymptotics.isEquivalent_iff_tendsto_one hz).mp h
  have hev : ∀ᶠ n : ℕ in Filter.atTop, (0.99 : ℝ) < (g n : ℝ) / (2 * Real.sqrt n) :=
    (tendsto_order.1 ht).1 0.99 (by norm_num)
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hev
  have hk9 : 9 ≤ N + 9 := by omega
  have hk : N ≤ 7 * (N + 9) * (N + 9) := by nlinarith
  have h1 := hN _ hk
  have hg := g_le (N + 9) (by omega)
  generalize N + 9 = k at *
  have hsq : Real.sqrt ((7 * k * k : ℕ) : ℝ) = Real.sqrt 7 * k := by
    push_cast
    rw [show (7 : ℝ) * k * k = 7 * (k : ℝ) ^ 2 by ring, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by positivity)]
  have h7 : (2.64 : ℝ) ≤ Real.sqrt 7 := Real.le_sqrt_of_sq_le (by norm_num)
  have hkpos : (0 : ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  have hk9' : (9 : ℝ) ≤ k := by exact_mod_cast hk9
  rw [hsq, lt_div_iff₀ (by positivity)] at h1
  have hg' : ((g (7 * k * k) : ℕ) : ℝ) ≤ 5 * k + 2 := by exact_mod_cast hg
  nlinarith [mul_le_mul_of_nonneg_right h7 hkpos.le]

end Thsis.Unit2864
