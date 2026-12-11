/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), LoeblKomlosSos.lean, under the MIT License. Vendored by Thesis as Thesis.LoeblKomlosSos. -/
import Mathlib

namespace Thesis.LoeblKomlosSos

/-!
# The Loebl–Komlós–Sós conjecture

*References:*
- [EFLS95] Erdős, P., Füredi, Z., Loebl, M. and Sós, V. T., *Discrepancy of trees*. Studia Scientiarum Mathematicarum Hungarica 30 (1995), 47–57.
- [Zh11] Zhao, Y., *Proof of the $(n/2-n/2-n/2)$ conjecture for large $n$*. Electronic Journal of Combinatorics 18 (2011), P27.
- [HKPSS17] Hladký, J., Komlós, J., Piguet, D., Simonovits, M., Stein, M. and Szemerédi, E., *The approximate Loebl–Komlós–Sós conjecture I–IV*. SIAM Journal on Discrete Mathematics 31 (2017).
-/

namespace LoeblKomlosSos

/--
Let $G$ be a finite graph on $n \ge 1$ vertices in which at least $n/2$ vertices have degree at least $k$. Then $G$ contains every tree with $k$ edges as a subgraph. Loebl, Komlós and Sós conjectured this (it appears in the 1995 paper of Erdős, Füredi, Loebl and Sós).

The case $k = n/2$ is Loebl's $(n/2 - n/2 - n/2)$ conjecture, proved for large $n$ by Zhao. Hladký, Komlós, Piguet, Simonovits, Stein and Szemerédi proved an approximate version for large $k$; the exact conjecture is open. "At least $n/2$ vertices" is written `n ≤ 2 * (number of vertices of degree ≥ k)`, and "contains $T$" is `T.IsContained G`, an injective homomorphism from $T$ into $G$. The hypothesis $n \ge 1$ excludes the empty graph, which satisfies the degree condition but contains no tree.
-/
theorem loebl_komlos_sos (V W : Type) [Fintype V] [Nonempty V] [Fintype W] (G : SimpleGraph V)
    [DecidableRel G.Adj] (T : SimpleGraph W) (hT : T.IsTree) (k : ℕ) (hk : Fintype.card W = k + 1)
    (hdeg : Fintype.card V ≤ 2 * (Finset.univ.filter fun v => k ≤ G.degree v).card) :
    T.IsContained G := by
  sorry

end LoeblKomlosSos

end Thesis.LoeblKomlosSos
