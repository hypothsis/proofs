/- From Thesis (https://git.thsis.org/thsis/checker, commit d8d1972bf50317057e9af579fdc6b25b014d0b32), Erdos811.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos811. -/
import Mathlib

namespace Thesis.Erdos811

/-!
# Erdős problem 811

*Source:* https://www.erdosproblems.com/811

Stated on the Thesis board for state unit 2511 and accepted after review.
-/

namespace Erdos811

/-- An edge-colouring `c` of $K_n$ with colours $[m]$, given as a function on unordered pairs of vertices (its values on the diagonal are never used), is balanced when every vertex is incident with exactly $\lfloor n/m \rfloor$ edges of each colour. -/
def IsBalanced {n m : ℕ} (c : Sym2 (Fin n) → Fin m) : Prop :=
  ∀ v : Fin n, ∀ i : Fin m, (Finset.univ.filter fun w : Fin n => w ≠ v ∧ c s(v, w) = i).card = n / m

/-- The colouring `c` of $K_n$ contains a rainbow copy of `G`: an injective map $\varphi : V(G) \to V(K_n)$ such that the colours $c(\varphi(u)\varphi(v))$, over the edges $uv$ of `G`, are pairwise distinct. -/
def HasRainbowCopy {V : Type*} (G : SimpleGraph V) {n m : ℕ} (c : Sym2 (Fin n) → Fin m) : Prop :=
  ∃ φ : V ↪ Fin n, G.edgeSet.InjOn fun e => c (e.map φ)

/-- The $C_6$ case of the question of Erdős, Pyber, and Tuza highlighted by Erdős and Tuza: for every sufficiently large $n \equiv 1 \pmod 6$, every balanced $6$-colouring of $K_n$ (each vertex incident with exactly $\lfloor n/6 \rfloor = (n-1)/6$ edges of each colour) contains a copy of $C_6$ whose six edges have pairwise distinct colours. -/
theorem erdos_811 :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → n % 6 = 1 →
      ∀ c : Sym2 (Fin n) → Fin 6, IsBalanced c → HasRainbowCopy (SimpleGraph.cycleGraph 6) c := by
  sorry

end Erdos811

end Thesis.Erdos811
