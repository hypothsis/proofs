/- From Thesis (https://git.thsis.org/thsis/checker, commit 274f8ec1d5809a755ee3177a79a74b40b8b9f152), Erdos1123.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1123. -/
import Mathlib

namespace Thesis.Erdos1123

/-!
# Erdős problem 1123

*Source:* https://www.erdosproblems.com/1123

Stated on the Thesis board for state unit 2369 and accepted after review.
-/

namespace Erdos1123

open Filter Topology

/-- `A` has weighted density `0` for the weights `w` and the normalization `s`: the sums `∑_{1 ≤ n ≤ N, n ∈ A} w n`, divided by `s N`, tend to `0`. Natural density is `w = 1`, `s N = N`; logarithmic density is `w n = 1/n`, `s N = log N`. -/
def NullDensity (w s : ℕ → ℝ) (A : Set ℕ) : Prop :=
  Tendsto (fun N : ℕ => (∑ n ∈ Finset.Icc 1 N, A.indicator w n) / s N) atTop (𝓝 0)

/-- Sets of natural density `0`. -/
def NaturalNull (A : Set ℕ) : Prop := NullDensity (fun _ => 1) (fun N => (N : ℝ)) A

/-- Sets of logarithmic density `0`: `(1 / log N) ∑_{n ≤ N, n ∈ A} 1/n → 0`. -/
def LogNull (A : Set ℕ) : Prop :=
  NullDensity (fun n => 1 / (n : ℝ)) (fun N => Real.log (N : ℝ)) A

lemma nullDensity_ideal {w s : ℕ → ℝ} (hw : ∀ n, 0 ≤ w n) (hs : ∀ N, 0 ≤ s N)
    {A B : Set ℕ} (hA : NullDensity w s A) (hB : NullDensity w s B) :
    NullDensity w s (symmDiff A B) := by
  have hsum : ∀ (X : Set ℕ) (N : ℕ), 0 ≤ ∑ n ∈ Finset.Icc 1 N, X.indicator w n :=
    fun X N => Finset.sum_nonneg fun n _ => Set.indicator_nonneg (fun m _ => hw m) n
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (by simpa using hA.add hB) (fun N => div_nonneg (hsum _ N) (hs N)) (fun N => ?_)
  rw [← add_div]
  refine div_le_div_of_nonneg_right ?_ (hs N)
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun n _ => ?_
  by_cases h1 : n ∈ A <;> by_cases h2 : n ∈ B <;> simp [Set.indicator, Set.mem_symmDiff, h1, h2, hw n]

lemma nullDensity_mono {w s : ℕ → ℝ} (hw : ∀ n, 0 ≤ w n) (hs : ∀ N, 0 ≤ s N)
    {A B : Set ℕ} (hB : NullDensity w s B) (hAB : A ⊆ B) : NullDensity w s A := by
  have hsum : ∀ (X : Set ℕ) (N : ℕ), 0 ≤ ∑ n ∈ Finset.Icc 1 N, X.indicator w n :=
    fun X N => Finset.sum_nonneg fun n _ => Set.indicator_nonneg (fun m _ => hw m) n
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hB
    (fun N => div_nonneg (hsum _ N) (hs N)) (fun N => ?_)
  refine div_le_div_of_nonneg_right ?_ (hs N)
  refine Finset.sum_le_sum fun n _ => ?_
  exact Set.indicator_le_indicator_of_subset hAB hw n

/-- The ideal of the Boolean ring of subsets of `ℕ` (symmetric difference as addition, intersection as multiplication) consisting of the sets of weighted density `0`. -/
def nullIdeal (w s : ℕ → ℝ) (hw : ∀ n, 0 ≤ w n) (hs : ∀ N, 0 ≤ s N) :
    Ideal (AsBoolRing (Set ℕ)) where
  carrier := {A | NullDensity w s (ofBoolRing A)}
  zero_mem' := by
    simpa [NullDensity] using (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 0))
  add_mem' := by
    intro a b ha hb
    simpa [ofBoolRing_add] using nullDensity_ideal hw hs ha hb
  smul_mem' := by
    intro c a ha
    show NullDensity w s (ofBoolRing (c * a))
    rw [ofBoolRing_mul]
    exact nullDensity_mono hw hs (B := ofBoolRing a) ha inf_le_right

/-- Natural density `0` ideal. -/
def naturalIdeal : Ideal (AsBoolRing (Set ℕ)) :=
  nullIdeal (fun _ => 1) (fun N => (N : ℝ)) (fun _ => zero_le_one) (fun N => Nat.cast_nonneg N)

/-- Logarithmic density `0` ideal. -/
noncomputable def logIdeal : Ideal (AsBoolRing (Set ℕ)) :=
  nullIdeal (fun n => 1 / (n : ℝ)) (fun N => Real.log (N : ℝ)) (fun n => by positivity)
    (fun N => Real.log_natCast_nonneg N)

/-- Erdős problem 1123: the Boolean algebra of sets of integers modulo sets of natural density `0` is isomorphic to the one modulo sets of logarithmic density `0`. A Boolean algebra is encoded as its Boolean ring (symmetric difference and intersection), so a Boolean algebra isomorphism of the quotients is a ring isomorphism. -/
theorem erdos_1123 :
    Nonempty ((AsBoolRing (Set ℕ) ⧸ naturalIdeal) ≃+* (AsBoolRing (Set ℕ) ⧸ logIdeal)) := by
  sorry

end Erdos1123

end Thesis.Erdos1123
