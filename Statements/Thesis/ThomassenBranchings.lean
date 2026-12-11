/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), ThomassenBranchings.lean, under the MIT License. Vendored by Thesis as Thesis.ThomassenBranchings. -/
import Mathlib

namespace Thesis.ThomassenBranchings

/-!
# Thomassen's conjecture on arc-disjoint in- and out-branchings

*References:*
- [Th89] Thomassen, C., *Configurations in graphs of large minimum degree, connectivity, or chromatic number*. Annals of the New York Academy of Sciences 555 (1989), 402–412.
- [BJ91] Bang-Jensen, J., *Edge-disjoint in- and out-branchings in tournaments and related path problems*. Journal of Combinatorial Theory, Series B 51 (1991), 1–23.
- [BJG09] Bang-Jensen, J. and Gutin, G., *Digraphs: Theory, Algorithms and Applications*, 2nd ed. Springer (2009).
- [Open Problem Garden](https://www.openproblemgarden.org/op/arc_disjoint_out_branching_and_in_branching)

A digraph is modeled by its arc relation `adj` on a finite vertex type. An out-branching rooted at `a` is encoded by a parent map `p`: its arcs are `p v → v` for `v ≠ a`, and iterating `p` from any vertex reaches `a`, so every vertex is reached from `a` along these arcs. An in-branching rooted at `b` is encoded by a successor map `q` with arcs `v → q v` for `v ≠ b`, and iterating `q` from any vertex reaches `b`.
-/

namespace ThomassenBranchings

/-- The digraph is `k`-arc-strong: for every nonempty proper vertex set `S`, at least `k` arcs go from `S` to its complement. -/
def IsKArcStrong {V : Type*} [Fintype V] [DecidableEq V] (adj : V → V → Prop) [DecidableRel adj]
    (k : ℕ) : Prop :=
  ∀ S : Finset V, S.Nonempty → S ≠ Finset.univ →
    k ≤ (Finset.univ.filter (fun p : V × V => p.1 ∈ S ∧ p.2 ∉ S ∧ adj p.1 p.2)).card

/--
There is an integer $N$ such that every finite $N$-arc-strong digraph $D$ has, for any two vertices $a$ and $b$, an out-branching rooted at $a$ and an in-branching rooted at $b$ that share no arc. Thomassen conjectured this in 1989; the case $a = b$ is the form most often quoted.

Thomassen showed that deciding whether such a pair exists is NP-complete, in contrast with Edmonds' theorem on disjoint out-branchings. Bang-Jensen proved the conjecture for tournaments; it is open in general, even whether some $N$ exists. The arcs of the out-branching are `(p u, u)` for `u ≠ a` and those of the in-branching are `(w, q w)` for `w ≠ b`; the last condition says no arc is in both.
-/
theorem thomassen_branchings :
    ∃ N : ℕ, ∀ (V : Type) [Fintype V] [DecidableEq V] (adj : V → V → Prop) [DecidableRel adj],
      IsKArcStrong adj N → ∀ a b : V,
        ∃ p q : V → V,
          (∀ v, v ≠ a → adj (p v) v) ∧ (∀ v, ∃ n, p^[n] v = a) ∧
          (∀ v, v ≠ b → adj v (q v)) ∧ (∀ v, ∃ n, q^[n] v = b) ∧
          ∀ u w, u ≠ a → w ≠ b → ¬ (p u = w ∧ q w = u) := by
  sorry

end ThomassenBranchings

end Thesis.ThomassenBranchings
