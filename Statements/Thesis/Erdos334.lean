/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos334.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos334. -/
import Mathlib

namespace Thesis.Erdos334

/-!
# Erdős problem 334

*Source:* https://www.erdosproblems.com/334

Stated on the Thesis board for state unit 2420 and accepted after review.
-/

namespace Erdos334

/-- Find the best function $f(n)$ such that every $n$ can be written as $n = a + b$ with $a, b$ both $f(n)$-smooth, that is, divisible by no prime $p > f(n)$. Erdős expected that one can take $f(n) \le n^{o(1)}$ (Green's uniform form: for each fixed $\epsilon > 0$, every $n \le N$ is a sum of two $N^\epsilon$-smooth integers). Stated: for every $\epsilon > 0$ there is $N_0$ such that every $n \ge N_0$ is $n = a + b$ with positive integers $a, b$ whose prime factors are all at most $n^\epsilon$. Here `Nat.smoothNumbers k` is the set of positive integers all of whose prime factors are $< k$, so membership in `Nat.smoothNumbers (⌊n^ε⌋₊ + 1)` means every prime factor is $\le n^\epsilon$. -/
theorem erdos_334 :
    ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
      ∃ a b : ℕ, a + b = n ∧
        a ∈ Nat.smoothNumbers (⌊(n : ℝ) ^ ε⌋₊ + 1) ∧
        b ∈ Nat.smoothNumbers (⌊(n : ℝ) ^ ε⌋₊ + 1) := by
  sorry

end Erdos334

end Thesis.Erdos334
