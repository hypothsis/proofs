/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/brualdi_ch4_9.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.BrualdiCh49; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.BrualdiCh49

def invNum {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  ∑ x ∈ Equiv.Perm.finPairsLT n, if σ x.fst ≤ σ x.snd then 1 else 0

theorem brualdi_ch4_9 (n : ℕ) :
    IsGreatest {k | ∃ σ : Equiv.Perm (Fin n), k = invNum σ} (n * (n - 1) / 2) := by sorry

end CombiBench.BrualdiCh49
