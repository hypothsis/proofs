/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2001_p4.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2001P4; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2001P4

open Nat

def f {m : ℕ} (n : Finset.Icc 1 m → ℤ) (x : Equiv.Perm (Finset.Icc 1 m)) : ℤ := ∑ i, x i * n i

theorem imo_2001_p4 (m : ℕ) (h_m_pos: m > 1) (h_m_odd: Odd m) (n : Finset.Icc 1 m → ℤ):
    ∃ a b : Equiv.Perm (Finset.Icc 1 m), a ≠ b ∧ ↑(m !) ∣ (f n a - f n b) := by sorry

end CombiBench.Imo2001P4
