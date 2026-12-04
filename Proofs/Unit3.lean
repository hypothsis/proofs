import Statements.PutnamBench.Putnam1962A4

open PutnamBench

namespace Thsis.Unit3

/-- Along `x + s * u` with `|s| = 1`, a second derivative bounded by one keeps the first
derivative within `u` of its value at `x`, for `u ∈ [0, L]`. -/
lemma deriv_drift (f : ℝ → ℝ) (hf' : Differentiable ℝ (deriv f)) (x s L : ℝ) (hs : |s| = 1)
    (hb : ∀ u ∈ Set.Icc (0 : ℝ) L, |deriv (deriv f) (x + s * u)| ≤ 1) :
    ∀ u ∈ Set.Icc (0 : ℝ) L, |deriv f (x + s * u) - deriv f x| ≤ u := by
  have hF : ∀ u, HasDerivAt (fun u => deriv f (x + s * u) - deriv f x)
      (deriv (deriv f) (x + s * u) * s) u := by
    intro u
    have hin : HasDerivAt (fun u : ℝ => x + s * u) s u := by
      simpa using ((hasDerivAt_id u).const_mul s).const_add x
    exact ((hf' (x + s * u)).hasDerivAt.comp u hin).sub_const _
  have key := image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (f := fun u => deriv f (x + s * u) - deriv f x)
    (f' := fun u => deriv (deriv f) (x + s * u) * s)
    (B := fun u => u) (B' := fun _ => 1) (a := 0) (b := L)
    (fun u _ => (hF u).continuousAt.continuousWithinAt)
    (fun u _ => (hF u).hasDerivWithinAt)
    (by simp)
    (fun u => hasDerivAt_id u)
    (fun u hu => by
      rw [Real.norm_eq_abs, abs_mul, hs, mul_one]
      exact hb u (Set.Ico_subset_Icc_self hu))
  intro u hu
  simpa [Real.norm_eq_abs] using key hu

/-- The second-order bound: a step of length `L` along `x + s * u` misses the tangent line by at
most `L ^ 2 / 2`. -/
lemma taylor_step (f : ℝ → ℝ) (hf : Differentiable ℝ f) (hf' : Differentiable ℝ (deriv f))
    (x s L : ℝ) (hs : |s| = 1) (hL : 0 ≤ L)
    (hb : ∀ u ∈ Set.Icc (0 : ℝ) L, |deriv (deriv f) (x + s * u)| ≤ 1) :
    |f (x + s * L) - f x - s * L * deriv f x| ≤ L ^ 2 / 2 := by
  have drift := deriv_drift f hf' x s L hs hb
  have hD : ∀ u, HasDerivAt (fun u => f (x + s * u) - f x - s * u * deriv f x)
      (deriv f (x + s * u) * s - s * deriv f x) u := by
    intro u
    have hin : HasDerivAt (fun u : ℝ => x + s * u) s u := by
      simpa using ((hasDerivAt_id u).const_mul s).const_add x
    have hlin : HasDerivAt (fun u : ℝ => s * u * deriv f x) (s * deriv f x) u := by
      simpa using ((hasDerivAt_id u).const_mul s).mul_const (deriv f x)
    exact (((hf (x + s * u)).hasDerivAt.comp u hin).sub_const _).sub hlin
  have hB : ∀ u, HasDerivAt (fun u : ℝ => u ^ 2 / 2) u u := by
    intro u
    simpa using (hasDerivAt_pow 2 u).div_const 2
  have key := image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (f := fun u => f (x + s * u) - f x - s * u * deriv f x)
    (f' := fun u => deriv f (x + s * u) * s - s * deriv f x)
    (B := fun u => u ^ 2 / 2) (B' := fun u => u) (a := 0) (b := L)
    (fun u _ => (hD u).continuousAt.continuousWithinAt)
    (fun u _ => (hD u).hasDerivWithinAt)
    (by simp)
    hB
    (fun u hu => by
      have h := drift u (Set.Ico_subset_Icc_self hu)
      rw [Real.norm_eq_abs, show deriv f (x + s * u) * s - s * deriv f x
          = s * (deriv f (x + s * u) - deriv f x) by ring, abs_mul, hs, one_mul]
      exact h)
  simpa [Real.norm_eq_abs] using key (show L ∈ Set.Icc 0 L from ⟨hL, le_rfl⟩)

theorem proof (f : ℝ → ℝ)
(a b : ℝ)
(hdiff : Differentiable ℝ f ∧ (Differentiable ℝ (deriv f)))
(hfabs : ∀ x ∈ Set.Icc a b, |f x| ≤ 1)
(hfppabs : ∀ x ∈ Set.Icc a b, |(iteratedDeriv 2 f) x| ≤ 1)
(hlen2 : b - a ≥ 2)
: ∀ x ∈ Set.Icc a b, |(iteratedDeriv 1 f) x| ≤ 2 := by
  obtain ⟨hf, hf'⟩ := hdiff
  have h2 : iteratedDeriv 2 f = deriv (deriv f) := by
    rw [iteratedDeriv_succ, iteratedDeriv_one]
  rw [h2] at hfppabs
  intro x hx
  rw [iteratedDeriv_one]
  obtain ⟨hax, hxb⟩ := hx
  -- A window [c, c + 2] inside [a, b] holding x; p and q are the distances from x to its ends.
  set c := min x (b - 2) with hc
  have hc1 : c ≤ x := min_le_left _ _
  have hc2 : c ≤ b - 2 := min_le_right _ _
  have hc3 : a ≤ c := le_min hax (by linarith)
  have hc4 : x ≤ c + 2 := by
    rcases le_total x (b - 2) with h | h
    · rw [hc, min_eq_left h]; linarith
    · rw [hc, min_eq_right h]; linarith
  set p := c + 2 - x with hp
  set q := x - c with hq
  have hp0 : 0 ≤ p := by linarith
  have hq0 : 0 ≤ q := by linarith
  have right := taylor_step f hf hf' x 1 p (by norm_num) hp0
    (fun u hu => hfppabs _ ⟨by linarith [hu.1], by linarith [hu.2]⟩)
  have left := taylor_step f hf hf' x (-1) q (by norm_num) hq0
    (fun u hu => hfppabs _ ⟨by linarith [hu.2], by linarith [hu.1]⟩)
  have end1 := hfabs (x + 1 * p) ⟨by linarith, by linarith⟩
  have end2 := hfabs (x + -1 * q) ⟨by linarith, by linarith⟩
  have hsq : p ^ 2 / 2 + q ^ 2 / 2 ≤ 2 := by nlinarith
  have hsum : 2 * deriv f x
      = (f (x + 1 * p) - f (x + -1 * q))
        - (f (x + 1 * p) - f x - 1 * p * deriv f x)
        + (f (x + -1 * q) - f x - -1 * q * deriv f x) := by
    rw [hp, hq]; ring
  have habs : |2 * deriv f x| ≤ |f (x + 1 * p)| + |f (x + -1 * q)|
      + |f (x + 1 * p) - f x - 1 * p * deriv f x|
      + |f (x + -1 * q) - f x - -1 * q * deriv f x| := by
    rw [hsum]
    have := abs_sub_le (f (x + 1 * p)) 0 (f (x + -1 * q))
    calc _ ≤ |f (x + 1 * p) - f (x + -1 * q)| + |f (x + 1 * p) - f x - 1 * p * deriv f x|
          + |f (x + -1 * q) - f x - -1 * q * deriv f x| :=
          (abs_add_le _ _).trans (add_le_add (abs_sub _ _) le_rfl)
      _ ≤ _ := by
          have := abs_sub (f (x + 1 * p)) (f (x + -1 * q))
          linarith
  rw [abs_mul, abs_two] at habs
  linarith

end Thsis.Unit3
