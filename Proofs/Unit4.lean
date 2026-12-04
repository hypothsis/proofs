import Statements.PutnamBench.Putnam1962A6

open PutnamBench

namespace Thsis.Unit4

/-- Unit 4: PutnamBench.putnam_1962_a6 (Putnam 1962 A6). Prove exactly this statement; do not change it. -/
theorem proof (S : Set ℚ)
(hSadd : ∀ a ∈ S, ∀ b ∈ S, a + b ∈ S)
(hSprod : ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S)
(hScond : ∀ r : ℚ, (r ∈ S ∨ -r ∈ S ∨ r = 0) ∧ ¬(r ∈ S ∧ -r ∈ S) ∧ ¬(r ∈ S ∧ r = 0) ∧ ¬(-r ∈ S ∧ r = 0))
: S = { r : ℚ | r > 0 } := by
  have h0 : (0 : ℚ) ∉ S := fun h => (hScond 0).2.2.1 ⟨h, rfl⟩
  have hone : (1 : ℚ) ∈ S := by
    rcases (hScond 1).1 with h | h | h
    · exact h
    · simpa using hSprod _ h _ h
    · norm_num at h
  have hsucc : ∀ n : ℕ, ((n : ℚ) + 1) ∈ S := by
    intro n
    induction n with
    | zero => simpa using hone
    | succ k ih =>
      have := hSadd _ ih _ hone
      push_cast
      exact this
  have hnat : ∀ n : ℕ, 0 < n → (n : ℚ) ∈ S := by
    intro n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hn
    simpa [add_comm] using hsucc k
  have hpos : ∀ r : ℚ, 0 < r → r ∈ S := by
    intro r hr
    by_contra hns
    have hneg : -r ∈ S := by
      rcases (hScond r).1 with h | h | h
      · exact absurd h hns
      · exact h
      · exact absurd h hr.ne'
    have hden : ((r.den : ℕ) : ℚ) ∈ S := hnat _ r.den_pos
    have hnum_pos : 0 < r.num := Rat.num_pos.mpr hr
    have hnumS : ((r.num : ℤ) : ℚ) ∈ S := by
      have h := hnat r.num.toNat (by omega)
      have e : ((r.num.toNat : ℕ) : ℚ) = ((r.num : ℤ) : ℚ) := by
        exact_mod_cast Int.toNat_of_nonneg hnum_pos.le
      rwa [e] at h
    have hnegnum : -((r.num : ℤ) : ℚ) ∈ S := by
      have h := hSprod _ hneg _ hden
      have e : -r * ((r.den : ℕ) : ℚ) = -((r.num : ℤ) : ℚ) := by
        rw [neg_mul, Rat.mul_den_eq_num]
      rwa [e] at h
    exact (hScond _).2.1 ⟨hnumS, hnegnum⟩
  ext r
  simp only [Set.mem_setOf_eq]
  constructor
  · intro hr
    by_contra hle
    push_neg at hle
    rcases hle.lt_or_eq with hlt | heq
    · exact (hScond r).2.1 ⟨hr, hpos _ (neg_pos.mpr hlt)⟩
    · exact h0 (heq ▸ hr)
  · exact hpos r

end Thsis.Unit4
