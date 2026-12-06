/- From CombiBench (https://github.com/MoonshotAI/CombiBench, commit c67e4213597b1477351d9ef5ca37fb622084cc78), lean/CombiBench/imo_2023_p5.lean, under the MIT License (Copyright (c) 2025 Moonshot AI and Project Numina). Vendored by Thesis as CombiBench.Imo2023P5; the problem's wording is left out, as it is not the collection's to license. -/
import Mathlib

namespace CombiBench.Imo2023P5

structure Index (n : ℕ+) where
  row : ℕ
  col : ℕ
  -- counting from 1
  le_row : 1 ≤ row
  row_le : row ≤ n
  -- counting from 1
  le_col : 1 ≤ col
  col_le : col ≤ row

--     x
--   q x
-- p x x
def Index.atBottomLeft {n : ℕ+} (p q : Index n) : Prop :=
  q.row + 1 = p.row ∧ q.col = p.col

--     x
--   q x
-- x p x
def Index.atBottomRight {n : ℕ+} (p q : Index n) : Prop :=
  q.row + 1 = p.row ∧ q.col + 1 = p.col

@[simps]
def triangleGraph (n : ℕ+) : Digraph (Index n) where
  Adj p q :=
    p.atBottomLeft q ∨ p.atBottomRight q ∨
    q.atBottomLeft p ∨ q.atBottomRight p

def triangleRel (n : ℕ+) : SetRel (Index n) (Index n) :=
  {p | p.2.atBottomLeft p.1 ∨ p.2.atBottomRight p.1}

-- each row has one red circle
abbrev JapaneseTriangle (n : ℕ+) := ∀ (i : Fin n), Fin (i + 1)

structure NinjaPath {n : ℕ+} (jt : JapaneseTriangle n) where
  path : RelSeries (triangleRel n)
  length : path.length = n.natPred
  -- the path starts in the top row; together with `triangleRel` this forces
  -- the `i`-th circle to lie in row `i + 1`
  head_row : path.head.row = 1

@[simp]
lemma NinjaPath.path_length_succ {n : ℕ+} {jt : JapaneseTriangle n} (p : NinjaPath jt) :
    p.path.length + 1 = n := by
  simp [p.length]

def NinjaPath.countRed {n : ℕ+} {jt : JapaneseTriangle n} (p : NinjaPath jt) : ℕ :=
  ∑ (i : Fin (p.path.length + 1)),
    if (jt (Fin.cast (by simp) i) : ℕ) + 1 = (p.path i).col
    then 1
    else 0

noncomputable abbrev imo_2023_p5_solution : ℕ+ → ℕ :=
  fun n => ⌊Real.logb 2 n⌋₊ + 1

theorem imo_2023_p5 (n : ℕ+) :
    IsGreatest {k | ∀ (jt : JapaneseTriangle n), ∃ (p : NinjaPath jt), k ≤ p.countRed}
    (imo_2023_p5_solution n) := by sorry

end CombiBench.Imo2023P5
