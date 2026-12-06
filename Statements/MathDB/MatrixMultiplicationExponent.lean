/- From MathDB's Lean statements (https://github.com/mathdb-lean/problems, commit 7df8163222a14368349a6eb38a3d416c56fbf039), problems/346080/AMatrixMultiplicationExponent.lean, under the Apache License 2.0 (Copyright 2026 The mathdb-lean Authors; parts Copyright 2025 The Formal Conjectures Authors, as each file's own notice says). Vendored by Thesis as MathDB.MatrixMultiplicationExponent: the file states the problem as `Problem.Target`, here a theorem left to prove; nothing else changes. -/
import FormalConjecturesUtil

namespace MathDB.MatrixMultiplicationExponent

/-
Copyright 2026 The mathdb-lean Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/


namespace Problem

/-- `TensorRankLE T r`: the three-way array `T` is a sum of at most `r` rank-one tensors
`u ⊗ v ⊗ w`. -/
def TensorRankLE {a b c : ℕ} (T : Fin a → Fin b → Fin c → ℂ) (r : ℕ) : Prop :=
  ∃ (u : Fin r → Fin a → ℂ) (v : Fin r → Fin b → ℂ) (w : Fin r → Fin c → ℂ),
    ∀ i j k, T i j k = ∑ s, u s i * v s j * w s k

/-- The tensor rank of `T`: the least `r` such that `T` is a sum of `r` rank-one tensors.
Every tensor is a sum of `a * b * c` rank-one tensors, so the set is nonempty and the
infimum over `ℕ` is attained. -/
noncomputable def tensorRank {a b c : ℕ} (T : Fin a → Fin b → Fin c → ℂ) : ℕ :=
  sInf {r | TensorRankLE T r}

/-- The matrix multiplication tensor `⟨n, n, n⟩` over `ℂ`. Each of its three indices is a
matrix position, a pair in `Fin n × Fin n` packed into `Fin (n * n)` by `finProdFinEquiv`.
Reading the three positions as `(i, j)`, `(j', k)` and `(k', i')`, the entry is `1` when they
chain -- `j = j'`, `k = k'` and `i' = i` -- and `0` otherwise, so that contracting the tensor
against two matrices `A` and `B` on its first two indices yields the trace form of `A * B`.
Its tensor rank is the bilinear complexity of multiplying two `n × n` matrices. -/
def matrixMultiplicationTensor (n : ℕ) : Fin (n * n) → Fin (n * n) → Fin (n * n) → ℂ :=
  fun p q r =>
    let ij := finProdFinEquiv.symm p
    let jk := finProdFinEquiv.symm q
    let ki := finProdFinEquiv.symm r
    if ij.2 = jk.1 ∧ jk.2 = ki.1 ∧ ki.2 = ij.1 then 1 else 0

/-- The exponent of matrix multiplication `ω` is the infimum of the `τ` with
`rank ⟨n, n, n⟩ = O(n ^ τ)`; since `ω ≥ 2` always holds, `ω = 2` says exactly that for every
`ε > 0` the rank is `O(n ^ (2 + ε))`. Rank here is tensor rank over `ℂ`, which by Strassen
gives the same exponent as arithmetic-circuit complexity. -/
theorem matrix_multiplication_exponent :
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ n : ℕ, 1 ≤ n →
    (tensorRank (matrixMultiplicationTensor n) : ℝ) ≤ C * (n : ℝ) ^ (2 + ε) := by
  sorry
end Problem

end MathDB.MatrixMultiplicationExponent
