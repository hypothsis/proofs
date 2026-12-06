/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/brualdi_ch11_59.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.BrualdiCh1159; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.BrualdiCh1159

open SimpleGraph

theorem brualdi_ch11_59 {V : Type*} [Fintype V] [DecidableEq V]
    (T : SimpleGraph V) (hT : IsTree T) (e : Sym2 V) (he : e ∈ T.edgeSet) :
    ∃ (T1 T2 : SimpleGraph V), IsTree T1 ∧ IsTree T2 ∧
    T1.edgeSet ∪ T2.edgeSet = T.edgeSet \ {e} ∧
    Disjoint (T1.support) (T2.support) := by sorry

end CombiBench.BrualdiCh1159
