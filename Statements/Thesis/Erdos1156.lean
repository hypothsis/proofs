/- From Thesis (https://git.thsis.org/thsis/checker, commit 83a6ebf77dfee2787c91d8efb4b52321798a8e40), Erdos1156.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos1156. -/
import Mathlib

namespace Thesis.Erdos1156

/-!
# Erdős problem 1156

*Source:* https://www.erdosproblems.com/1156

Stated on the Thesis board for state unit 2378 and accepted after review.
-/

namespace Erdos1156

open Filter

/-- The probability that $G_n\sim G(n,1/2)$ has property $P$. Every edge of the complete graph on the labelled vertex set $\{0,\ldots,n-1\}$ is present independently with probability $1/2$, so each of the $2^{\binom n2}$ simple graphs on these vertices has probability $2^{-\binom n2}$, and $\mathbb P(G_n\text{ has }P)$ is the number of simple graphs with $P$ divided by the number of all simple graphs on $n$ labelled vertices. -/
noncomputable def gnpHalfProb (n : ℕ) (P : SimpleGraph (Fin n) → Prop) : ℝ :=
  (Nat.card {G : SimpleGraph (Fin n) // P G} : ℝ) / (Nat.card (SimpleGraph (Fin n)) : ℝ)

/-- The chromatic number $\chi(G)$ as a natural number: Mathlib's `chromaticNumber` takes values in `ℕ∞`, and for a graph on $n$ vertices it is at most $n$, so `toNat` loses nothing. -/
noncomputable def chi {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ :=
  G.chromaticNumber.toNat

/-- There is a diverging function $\omega:\mathbb N\to(0,\infty)$, $\omega(n)\to\infty$, such that for every function $f:\mathbb N\to\mathbb R$ $$\mathbb P\bigl(|\chi(G_n)-f(n)|<\omega(n)\bigr)<\tfrac12$$ for all sufficiently large $n$ (the threshold may depend on $f$), where $G_n\sim G(n,1/2)$. -/
theorem erdos_1156 :
    ∃ ω : ℕ → ℝ, (∀ n, 0 < ω n) ∧ Tendsto ω atTop atTop ∧
      ∀ f : ℕ → ℝ, ∀ᶠ n in atTop,
        gnpHalfProb n (fun G => |(chi G : ℝ) - f n| < ω n) < 1 / 2 := by
  sorry

end Erdos1156

end Thesis.Erdos1156
