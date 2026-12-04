import Statements.PutnamBench.Putnam1962B2

open MeasureTheory
open PutnamBench

namespace Thsis.Unit6

/-- Unit 6: PutnamBench.putnam_1962_b2 (Putnam 1962 B2). Prove exactly this statement; do not change it. -/
theorem proof : ∃ f : ℝ → Set ℕ+, ∀ a b : ℝ, a < b → f a ⊂ f b := by
  let q : ℕ+ → ℚ := fun n => (Denumerable.eqv ℚ).symm n.natPred
  refine ⟨fun a => {n : ℕ+ | ((q n : ℚ) : ℝ) < a}, fun a b hab => ?_⟩
  have hsub : {n : ℕ+ | ((q n : ℚ) : ℝ) < a} ⊆ {n : ℕ+ | ((q n : ℚ) : ℝ) < b} :=
    fun n hn => lt_trans hn hab
  obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
  have hq : q (Denumerable.eqv ℚ r).succPNat = r := by
    show (Denumerable.eqv ℚ).symm (Denumerable.eqv ℚ r).succPNat.natPred = r
    rw [Nat.natPred_succPNat, Equiv.symm_apply_apply]
  refine (Set.ssubset_iff_of_subset hsub).mpr ⟨(Denumerable.eqv ℚ r).succPNat, ?_, ?_⟩
  · show ((q _ : ℚ) : ℝ) < b
    rw [hq]
    exact hrb
  · show ¬ ((q _ : ℚ) : ℝ) < a
    rw [hq]
    exact not_lt.mpr har.le

end Thsis.Unit6

