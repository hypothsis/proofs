/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2013_p6.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2013P6; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2013P6

open Equiv Fintype Finset

def IsBeautiful {n} (e : Perm (Fin (n + 1))) : Prop :=
  ∀ ⦃a b⦄, a < b → ∀ ⦃c⦄, b < c → ∀ ⦃d⦄, c < d → a.val + d.val = b.val + c.val →
    -- a bc d
    e a < e b ∧ e b < e d ∧ e a < e c ∧ e c < e d ∨
    -- d bc a
    e d < e b ∧ e b < e a ∧ e d < e c ∧ e c < e a ∨
    -- b ad c
    e b < e a ∧ e a < e c ∧ e b < e d ∧ e d < e c ∨
    -- c ad b
    e c < e a ∧ e a < e b ∧ e c < e d ∧ e d < e b ∨
    -- ad bc
    e a < e b ∧ e a < e c ∧ e d < e b ∧ e d < e c ∨
    -- bc ad
    e b < e a ∧ e c < e a ∧ e b < e d ∧ e c < e d

instance {n} : DecidablePred (IsBeautiful (n := n)) := by unfold IsBeautiful; infer_instance

def M (n : ℕ) : ℕ := #{e : Perm (Fin (n + 1)) | IsBeautiful e} / (n + 1)

def N (n : ℕ) : ℕ := #{xy ∈ .Icc 1 n ×ˢ .Icc 1 n | xy.1 + xy.2 ≤ n ∧ xy.1.gcd xy.2 = 1}

theorem imo_2013_p6 (n : ℕ) (hn : n ≥ 3) : M n = N n + 1 := by sorry

end CombiBench.Imo2013P6
