/- From Thesis (https://git.thsis.org/thsis/checker, commit 15632d768f66510d8947d1741f8db92a3c864b99), Erdos8.lean, under the MIT License. Vendored by Thesis as Thesis.Erdos8. -/
import Mathlib

namespace Thesis.Erdos8

/-!
# Erdős problem 8

*Source:* https://www.erdosproblems.com/8

Stated on the Thesis board for state unit 2508 and accepted after review.
-/

namespace Erdos8

/-- The finite set $S$ is the set of moduli of a covering system: every modulus is greater than $1$ (the moduli are distinct because $S$ is a set), and there are residues $a_n$ for $n \in S$ such that every integer $x$ satisfies $x \equiv a_n \pmod{n}$ for at least one $n \in S$. -/
def IsCoveringModuli (S : Finset ℕ) : Prop :=
  (∀ n ∈ S, 1 < n) ∧ ∃ a : ℕ → ℤ, ∀ x : ℤ, ∃ n ∈ S, x ≡ a n [ZMOD (n : ℤ)]

/-- If the positive integers are partitioned into finitely many classes, then at least one of the classes contains the moduli of a covering system, that is, distinct moduli $1 < n_1 < \cdots < n_r$ from that class with residues $a_1, \ldots, a_r$ such that every integer satisfies $x \equiv a_i \pmod{n_i}$ for some $i$. A partition into $k$ classes is a coloring $c$ with $k$ colors; the value of $c$ at $0$ plays no role, since every modulus exceeds $1$. -/
theorem erdos_8 :
    ∀ (k : ℕ) (c : ℕ → Fin k), ∃ j : Fin k, ∃ S : Finset ℕ,
      (∀ n ∈ S, c n = j) ∧ IsCoveringModuli S := by
  sorry

end Erdos8

end Thesis.Erdos8
