import Statements.Thesis.Erdos575

open Filter
open Thesis.Erdos575 Thesis.Erdos575.Erdos575

namespace Thsis.Unit2917

/-- `K_{1,2}`, centred at `0`. -/
def P3 : SimpleGraph (Fin 3) := SimpleGraph.fromRel fun a _ => a = 0

/-- The matching on `Fin n`: `a ~ b` when `a ≠ b` and `a / 2 = b / 2`. -/
def Mt (n : ℕ) : SimpleGraph (Fin n) := SimpleGraph.fromRel fun a b => a.val / 2 = b.val / 2

/-- The star on `Fin n` centred at `0`. -/
def St (n : ℕ) : SimpleGraph (Fin n) := SimpleGraph.fromRel fun a _ => a.val = 0

lemma P3_adj {a b : Fin 3} : P3.Adj a b ↔ a ≠ b ∧ (a = 0 ∨ b = 0) := by
  simp [P3, SimpleGraph.fromRel_adj]

lemma Mt_adj {n : ℕ} {a b : Fin n} : (Mt n).Adj a b ↔ a ≠ b ∧ a.val / 2 = b.val / 2 := by
  simp only [Mt, SimpleGraph.fromRel_adj]
  constructor
  · rintro ⟨h, h' | h'⟩ <;> exact ⟨h, by omega⟩
  · rintro ⟨h, h'⟩; exact ⟨h, Or.inl h'⟩

lemma St_adj {n : ℕ} {a b : Fin n} : (St n).Adj a b ↔ a ≠ b ∧ (a.val = 0 ∨ b.val = 0) := by
  simp only [St, SimpleGraph.fromRel_adj]

open Classical in
noncomputable def F : Finset FinGraph := {⟨3, P3⟩, ⟨4, Mt 4⟩}

lemma P3_contained {n : ℕ} {G : SimpleGraph (Fin n)} {a b c : Fin n}
    (hab : G.Adj a b) (hac : G.Adj a c) (hbc : b ≠ c) : P3.IsContained G := by
  have hab' := G.ne_of_adj hab
  have hac' := G.ne_of_adj hac
  refine ⟨⟨⟨![a, b, c], ?_⟩, ?_⟩⟩
  · intro x y h
    rw [P3_adj] at h
    obtain ⟨hne, h0⟩ := h
    fin_cases x <;> fin_cases y <;> simp_all [G.adj_comm]
  · intro x y h
    fin_cases x <;> fin_cases y <;> simp_all [eq_comm]

lemma M2_contained {n : ℕ} {G : SimpleGraph (Fin n)} {a b c d : Fin n}
    (hab : G.Adj a b) (hcd : G.Adj c d) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) : (Mt 4).IsContained G := by
  have hab' := G.ne_of_adj hab
  have hcd' := G.ne_of_adj hcd
  refine ⟨⟨⟨![a, b, c, d], ?_⟩, ?_⟩⟩
  · intro x y h
    rw [Mt_adj] at h
    obtain ⟨hne, hq⟩ := h
    fin_cases x <;> fin_cases y <;> simp_all [G.adj_comm]
  · intro x y h
    fin_cases x <;> fin_cases y <;> simp_all [eq_comm]

lemma ncard_le_one {n : ℕ} (G : SimpleGraph (Fin n)) (hG : ∀ H ∈ F, ¬ H.2.IsContained G) :
    G.edgeSet.ncard ≤ 1 := by
  have h1 : ¬ P3.IsContained G := hG ⟨3, P3⟩ (by simp [F])
  have h2 : ¬ (Mt 4).IsContained G := hG ⟨4, Mt 4⟩ (by simp [F])
  by_contra hlt
  push Not at hlt
  obtain ⟨e₁, he₁, e₂, he₂, hne⟩ := (Set.one_lt_ncard).1 hlt
  induction e₁ using Sym2.ind with
  | h u v =>
  induction e₂ using Sym2.ind with
  | h x y =>
  rw [SimpleGraph.mem_edgeSet] at he₁ he₂
  by_cases hux : u = x
  · subst hux
    exact h1 (P3_contained he₁ he₂ (by rintro rfl; exact hne rfl))
  by_cases huy : u = y
  · subst huy
    exact h1 (P3_contained he₁ he₂.symm (by rintro rfl; exact hne Sym2.eq_swap))
  by_cases hvx : v = x
  · subst hvx
    exact h1 (P3_contained he₁.symm he₂ (by rintro rfl; exact hne Sym2.eq_swap))
  by_cases hvy : v = y
  · subst hvy
    exact h1 (P3_contained he₁.symm he₂.symm (by rintro rfl; exact hne rfl))
  exact h2 (M2_contained he₁ he₂ hux huy hvx hvy)

lemma ex_F_le_one (n : ℕ) : ex n F ≤ 1 := by
  apply csSup_le'
  rintro m ⟨G, hG, rfl⟩
  exact ncard_le_one G hG

lemma bdd (n : ℕ) (F' : Finset FinGraph) :
    BddAbove {m : ℕ | ∃ G : SimpleGraph (Fin n), (∀ H ∈ F', ¬ H.2.IsContained G) ∧
      G.edgeSet.ncard = m} := by
  refine ⟨Nat.card (Sym2 (Fin n)), ?_⟩
  rintro m ⟨G, -, rfl⟩
  calc G.edgeSet.ncard ≤ (Set.univ : Set (Sym2 (Fin n))).ncard :=
        Set.ncard_le_ncard (Set.subset_univ _)
    _ = Nat.card (Sym2 (Fin n)) := Set.ncard_univ _

lemma P3_not_in_Mt (n : ℕ) : ¬ P3.IsContained (Mt n) := by
  rintro ⟨f⟩
  have h1 : (Mt n).Adj (f 0) (f 1) := f.toHom.map_adj (by rw [P3_adj]; decide)
  have h2 : (Mt n).Adj (f 0) (f 2) := f.toHom.map_adj (by rw [P3_adj]; decide)
  have h12 : (f 1).val ≠ (f 2).val := fun h => absurd (f.injective (Fin.ext h)) (by decide)
  rw [Mt_adj] at h1 h2
  have := Fin.val_ne_of_ne h1.1
  have := Fin.val_ne_of_ne h2.1
  omega

lemma M2_not_in_St (n : ℕ) : ¬ (Mt 4).IsContained (St n) := by
  rintro ⟨f⟩
  have h1 : (St n).Adj (f 0) (f 1) := f.toHom.map_adj (by rw [Mt_adj]; decide)
  have h2 : (St n).Adj (f 2) (f 3) := f.toHom.map_adj (by rw [Mt_adj]; decide)
  have hi : ∀ i j : Fin 4, i ≠ j → (f i).val ≠ (f j).val := fun i j hij h =>
    hij (f.injective (Fin.ext h))
  have := hi 0 2 (by decide)
  have := hi 0 3 (by decide)
  have := hi 1 2 (by decide)
  have := hi 1 3 (by decide)
  rw [St_adj] at h1 h2
  rcases h1.2 with h | h <;> rcases h2.2 with h' | h' <;> omega

/-- The matching on `Fin (2 * k)` has at least `k` edges. -/
lemma Mt_edges (k : ℕ) : k ≤ (Mt (2 * k)).edgeSet.ncard := by
  have := Set.ncard_le_ncard_of_injOn (s := (Set.univ : Set (Fin k)))
    (t := (Mt (2 * k)).edgeSet)
    (fun i => s(⟨2 * i.val, by omega⟩, ⟨2 * i.val + 1, by omega⟩))
    (by
      intro i _
      rw [SimpleGraph.mem_edgeSet, Mt_adj]
      refine ⟨fun h => ?_, ?_⟩
      · have := congrArg Fin.val h; simp at this
      · simp only; omega)
    (by
      intro i _ j _ hij
      simp only [Sym2.eq_iff] at hij
      apply Fin.ext
      rcases hij with ⟨h, -⟩ | ⟨h, -⟩
      · have := congrArg Fin.val h; simp at this; omega
      · have := congrArg Fin.val h; simp at this; omega)
  simpa using this

/-- The star on `Fin (k + 1)` has at least `k` edges. -/
lemma St_edges (k : ℕ) : k ≤ (St (k + 1)).edgeSet.ncard := by
  have := Set.ncard_le_ncard_of_injOn (s := (Set.univ : Set (Fin k)))
    (t := (St (k + 1)).edgeSet)
    (fun i => s(⟨0, by omega⟩, ⟨i.val + 1, by omega⟩))
    (by
      intro i _
      rw [SimpleGraph.mem_edgeSet, St_adj]
      refine ⟨fun h => ?_, ?_⟩
      · have := congrArg Fin.val h; simp at this
      · simp)
    (by
      intro i _ j _ hij
      simp only [Sym2.eq_iff] at hij
      apply Fin.ext
      rcases hij with ⟨-, h⟩ | ⟨h, -⟩
      · have := congrArg Fin.val h; simp at this; omega
      · have := congrArg Fin.val h; simp at this)
  simpa using this

lemma ex_P3_ge (k : ℕ) : k ≤ ex (2 * k) {⟨3, P3⟩} := by
  refine le_trans (Mt_edges k) (le_csSup (bdd _ _) ⟨Mt (2 * k), ?_, rfl⟩)
  intro H hH
  simp only [Finset.mem_singleton] at hH
  subst hH
  exact P3_not_in_Mt _

lemma ex_M2_ge (k : ℕ) : k ≤ ex (k + 1) {⟨4, Mt 4⟩} := by
  refine le_trans (St_edges k) (le_csSup (bdd _ _) ⟨St (k + 1), ?_, rfl⟩)
  intro H hH
  simp only [Finset.mem_singleton] at hH
  subst hH
  exact M2_not_in_St _

/-- Erdős 575 is false: for `F = {K_{1,2}, 2K_2}`, `ex(n, F) ≤ 1` while `ex(n, K_{1,2})` and `ex(n, 2K_2)` grow without bound. -/
theorem proof : ¬ (∀ F : Finset FinGraph, (∃ H ∈ F, H.2.Colorable 2) →
      ∃ G ∈ F, G.2.Colorable 2 ∧ ∃ C : ℝ, 0 < C ∧
        ∀ᶠ n : ℕ in atTop, (ex n {G} : ℝ) ≤ C * (ex n F : ℝ)) := by
  intro hall
  have hcol : P3.Colorable 2 := by
    refine ⟨SimpleGraph.Coloring.mk (fun v => if v = 0 then 0 else 1) ?_⟩
    intro a b h
    rw [P3_adj] at h
    rcases h with ⟨hne, h0 | h0⟩ <;> subst h0 <;> simp_all [eq_comm]
  obtain ⟨G, hGF, -, C, hC, hev⟩ := hall F ⟨⟨3, P3⟩, by simp [F], hcol⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  obtain ⟨k, hk⟩ := exists_nat_gt C
  have hF : ∀ n, (ex n F : ℝ) ≤ 1 := fun n => by exact_mod_cast ex_F_le_one n
  have hN0 : (0 : ℝ) ≤ N := by positivity
  simp only [F, Finset.mem_insert, Finset.mem_singleton] at hGF
  rcases hGF with rfl | rfl
  · have h1 := hN (2 * (N + k)) (by omega)
    have h2 : ((N + k : ℕ) : ℝ) ≤ ex (2 * (N + k)) {⟨3, P3⟩} := by exact_mod_cast ex_P3_ge _
    have h3 := hF (2 * (N + k))
    have h4 : C * (ex (2 * (N + k)) F : ℝ) ≤ C := by nlinarith
    push_cast at h2
    linarith
  · have h1 := hN (N + k + 1) (by omega)
    have h2 : ((N + k : ℕ) : ℝ) ≤ ex (N + k + 1) {⟨4, Mt 4⟩} := by exact_mod_cast ex_M2_ge _
    have h3 := hF (N + k + 1)
    have h4 : C * (ex (N + k + 1) F : ℝ) ≤ C := by nlinarith
    push_cast at h2
    linarith

end Thsis.Unit2917
