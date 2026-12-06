/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2003_p1.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2003P1; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2003P1

def S := Finset.Icc 1 1000000

theorem imo_2003_p1 (A : Finset S) (hA: A.card = 101):
    ∃ x : Function.Embedding (Fin 100) S,
    ∀ i j, i ≠ j → Disjoint { a.1 + (x i).1 | a ∈ A } { a.1 + (x j).1 | a ∈ A } := by sorry

end CombiBench.Imo2003P1
