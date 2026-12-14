import FormalConjectures.WrittenOnTheWallII.GraphConjecture137

open SimpleGraph
open WrittenOnTheWallII.GraphConjecture137

namespace Thsis.Unit3139

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- `H` is connected on `s` in the cut sense: every proper nonempty part of `s` has an edge
of `H` leaving it inside `s`. -/
def Conn (H : SimpleGraph α) (s : Finset α) : Prop :=
  ∀ T ⊆ s, T.Nonempty → (s \ T).Nonempty → ∃ x ∈ T, ∃ y ∈ s \ T, H.Adj x y

/-- `H` has an induced path on four vertices `a - b - c - d` inside `s`. -/
def HasP4 (H : SimpleGraph α) (s : Finset α) : Prop :=
  ∃ a ∈ s, ∃ b ∈ s, ∃ c ∈ s, ∃ d ∈ s, H.Adj a b ∧ H.Adj b c ∧ H.Adj c d ∧
    ¬ H.Adj a c ∧ ¬ H.Adj b d ∧ ¬ H.Adj a d

lemma hasP4_of_compl (H : SimpleGraph α) (s : Finset α) (h : HasP4 Hᶜ s) : HasP4 H s := by
  obtain ⟨a, ha, b, hb, c, hc, d, hd, hab, hbc, hcd, hac, hbd, had⟩ := h
  rw [compl_adj] at hab hbc hcd hac hbd had
  have hac' : a ≠ c := by
    rintro rfl; exact had ⟨hcd.1, hcd.2⟩
  have hbd' : b ≠ d := by
    rintro rfl; exact had ⟨hab.1, hab.2⟩
  have had' : a ≠ d := by
    rintro rfl; exact hac ⟨hcd.1.symm, fun h => hcd.2 h.symm⟩
  refine ⟨b, hb, d, hd, a, ha, c, hc, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · by_contra h'; exact hbd ⟨hbd', h'⟩
  · by_contra h'; exact had ⟨had', fun h => h' h.symm⟩
  · by_contra h'; exact hac ⟨hac', h'⟩
  · exact fun h => hab.2 h.symm
  · exact fun h => hcd.2 h.symm
  · exact hbc.2

lemma hasP4_mono (H : SimpleGraph α) {s t : Finset α} (hst : s ⊆ t) (h : HasP4 H s) :
    HasP4 H t := by
  obtain ⟨a, ha, b, hb, c, hc, d, hd, rest⟩ := h
  exact ⟨a, hst ha, b, hst hb, c, hst hc, d, hst hd, rest⟩

/-- The key step: `s` minus `v` splits into `A` and `B`, completely joined in `H`; `v` has an
`H`-neighbour in `A` and a non-neighbour in `B`; and the complement is connected on `s`. -/
lemma key (H : SimpleGraph α) (s A B : Finset α) (v : α) (hv : v ∈ s)
    (hA : A ⊆ s.erase v) (hBs : B ⊆ s) (hsplit : ∀ y ∈ s, y ≠ v → y ∉ A → y ∈ B)
    (hcomp : ∀ a ∈ A, ∀ b ∈ B, H.Adj a b)
    (hx : ∃ x ∈ A, H.Adj v x) (hb : ∃ b ∈ B, ¬ H.Adj v b)
    (hconnc : Conn Hᶜ s) : HasP4 H s := by
  classical
  obtain ⟨x, hxA, hvx⟩ := hx
  obtain ⟨b, hbB, hvb⟩ := hb
  by_cases hpair : ∃ y ∈ A, H.Adj v y ∧ ∃ a ∈ A, ¬ H.Adj v a ∧ ¬ H.Adj y a
  · obtain ⟨y, hyA, hvy, a, haA, hva, hya⟩ := hpair
    exact ⟨v, hv, y, (Finset.mem_of_mem_erase (hA hyA)), b, hBs hbB, a,
      (Finset.mem_of_mem_erase (hA haA)), hvy, hcomp y hyA b hbB,
      (hcomp a haA b hbB).symm, hvb, hya, hva⟩
  · push_neg at hpair
    exfalso
    set A1 := A.filter (fun y => H.Adj v y) with hA1
    have hA1s : A1 ⊆ s := fun y hy =>
      Finset.mem_of_mem_erase (hA (Finset.mem_filter.mp hy).1)
    have hA1ne : A1.Nonempty := ⟨x, Finset.mem_filter.mpr ⟨hxA, hvx⟩⟩
    have hvA : v ∉ A := fun h => by simpa using hA h
    have hrest : (s \ A1).Nonempty :=
      ⟨v, Finset.mem_sdiff.mpr ⟨hv, fun h => hvA (Finset.mem_filter.mp h).1⟩⟩
    obtain ⟨x', hx', y, hy, hadj⟩ := hconnc A1 hA1s hA1ne hrest
    rw [compl_adj] at hadj
    obtain ⟨hx'A, hvx'⟩ := Finset.mem_filter.mp hx'
    obtain ⟨hys, hyA1⟩ := Finset.mem_sdiff.mp hy
    by_cases hyv : y = v
    · subst hyv; exact hadj.2 hvx'.symm
    by_cases hyA : y ∈ A
    · have hvy : ¬ H.Adj v y := fun h => hyA1 (Finset.mem_filter.mpr ⟨hyA, h⟩)
      exact hadj.2 (hpair x' hx'A hvx' y hyA hvy)
    · exact hadj.2 (hcomp x' hx'A y (hsplit y hys hyv hyA))

/-- One step of the induction: if the complement is disconnected on `s.erase v` while `H` and its
complement are connected on `s`, then `H` has an induced `P₄` in `s`. -/
lemma step (H : SimpleGraph α) (s : Finset α) (v : α) (hv : v ∈ s)
    (hnc : ¬ Conn Hᶜ (s.erase v)) (hc : Conn H s) (hcc : Conn Hᶜ s) : HasP4 H s := by
  classical
  unfold Conn at hnc
  push_neg at hnc
  obtain ⟨A, hA, hAne, hBne, hno⟩ := hnc
  set B := s.erase v \ A with hBdef
  have hBs : B ⊆ s := fun y hy => Finset.mem_of_mem_erase (Finset.mem_sdiff.mp hy).1
  have hcomp : ∀ a ∈ A, ∀ b ∈ B, H.Adj a b := by
    intro a ha b hb
    have h1 := hno a ha b hb
    rw [compl_adj] at h1
    push_neg at h1
    apply h1
    rintro rfl
    exact (Finset.mem_sdiff.mp hb).2 ha
  have hvA : v ∉ A := fun h => by simpa using hA h
  have hvB : v ∉ B := fun h => by simpa using (Finset.mem_sdiff.mp h).1
  have hAB : A ⊆ s.erase v \ B := by
    intro a ha
    exact Finset.mem_sdiff.mpr ⟨hA ha, fun h => (Finset.mem_sdiff.mp h).2 ha⟩
  have hBA : B ⊆ s.erase v := fun y hy => (Finset.mem_sdiff.mp hy).1
  -- a neighbour of `v`
  obtain ⟨v', hv', x, hx, hvx⟩ := hc {v} (by simpa using hv) (by simp)
    ⟨Classical.choose hAne, Finset.mem_sdiff.mpr ⟨Finset.mem_of_mem_erase
      (hA (Classical.choose_spec hAne)), by
        simp only [Finset.mem_singleton]
        intro h; exact hvA (h ▸ Classical.choose_spec hAne)⟩⟩
  rw [Finset.mem_singleton] at hv'
  subst v'
  obtain ⟨hxs, hxv⟩ := Finset.mem_sdiff.mp hx
  rw [Finset.mem_singleton] at hxv
  -- non-neighbours of `v` in each side
  have nonnb : ∀ (P Q : Finset α), P ⊆ s.erase v → Q ⊆ s → v ∉ P →
      (∀ p ∈ P, ∀ q ∈ Q, H.Adj p q) → (∀ y ∈ s, y ≠ v → y ∉ P → y ∈ Q) → P.Nonempty →
      ∃ p ∈ P, ¬ H.Adj v p := by
    intro P Q hP hQ hvP hPQ hsp hPne
    have hPs : P ⊆ s := fun y hy => Finset.mem_of_mem_erase (hP hy)
    obtain ⟨p, hp, y, hy, hpy⟩ := hcc P hPs hPne ⟨v, Finset.mem_sdiff.mpr ⟨hv, hvP⟩⟩
    rw [compl_adj] at hpy
    obtain ⟨hys, hyP⟩ := Finset.mem_sdiff.mp hy
    by_cases hyv : y = v
    · subst hyv; exact ⟨p, hp, fun h => hpy.2 h.symm⟩
    · exact absurd (hPQ p hp y (hsp y hys hyv hyP)) hpy.2
  have hsplitAB : ∀ y ∈ s, y ≠ v → y ∉ A → y ∈ B := fun y hy hyv hyA =>
    Finset.mem_sdiff.mpr ⟨Finset.mem_erase.mpr ⟨hyv, hy⟩, hyA⟩
  have hsplitBA : ∀ y ∈ s, y ≠ v → y ∉ B → y ∈ A := by
    intro y hy hyv hyB
    by_contra hyA
    exact hyB (hsplitAB y hy hyv hyA)
  have hcompBA : ∀ b ∈ B, ∀ a ∈ A, H.Adj b a := fun b hb a ha => (hcomp a ha b hb).symm
  have hAs : A ⊆ s := fun y hy => Finset.mem_of_mem_erase (hA hy)
  by_cases hxA : x ∈ A
  · exact key H s A B v hv hA hBs hsplitAB hcomp ⟨x, hxA, hvx⟩
      (nonnb B A hBA hAs hvB hcompBA hsplitBA hBne) hcc
  · have hxB : x ∈ B := hsplitAB x hxs hxv hxA
    exact key H s B A v hv hBA hAs hsplitBA hcompBA ⟨x, hxB, hvx⟩
      (nonnb A B hA hBs hvA hcomp hsplitAB hAne) hcc

/-- Seinsche: a graph that is connected and has a connected complement on at least two
vertices has an induced `P₄`. -/
theorem seinsche : ∀ (k : ℕ) (H : SimpleGraph α) (s : Finset α), s.card = k → 2 ≤ k →
    Conn H s → Conn Hᶜ s → HasP4 H s := by
  classical
  intro k
  induction k with
  | zero => intro H s _ hk; omega
  | succ k ih =>
    intro H s hcard hk hc hcc
    have hsne : s.Nonempty := by
      rw [← Finset.card_pos]; omega
    obtain ⟨v, hv⟩ := hsne
    have hcard' : (s.erase v).card = k := by
      rw [Finset.card_erase_of_mem hv]; omega
    by_cases hk2 : k = 1
    · exfalso
      have hne : (s \ {v}).Nonempty := by
        rw [← Finset.card_pos, Finset.card_sdiff_of_subset (by simpa using hv)]
        simp; omega
      obtain ⟨v1, hv1, y1, hy1, h1⟩ := hc {v} (by simpa using hv) (by simp) hne
      obtain ⟨v2, hv2, y2, hy2, h2⟩ := hcc {v} (by simpa using hv) (by simp) hne
      rw [Finset.mem_singleton] at hv1 hv2
      subst v1; subst v2
      have hy1' : y1 ∈ s.erase v := by
        rw [Finset.mem_sdiff, Finset.mem_singleton] at hy1
        exact Finset.mem_erase.mpr ⟨hy1.2, hy1.1⟩
      have hy2' : y2 ∈ s.erase v := by
        rw [Finset.mem_sdiff, Finset.mem_singleton] at hy2
        exact Finset.mem_erase.mpr ⟨hy2.2, hy2.1⟩
      have : y1 = y2 := Finset.card_le_one.mp (by omega) y1 hy1' y2 hy2'
      subst this
      exact ((compl_adj _ _ _).mp h2).2 h1
    · have hk' : 2 ≤ k := by omega
      by_cases c1 : Conn H (s.erase v)
      · by_cases c2 : Conn Hᶜ (s.erase v)
        · exact hasP4_mono H (Finset.erase_subset v s) (ih H (s.erase v) hcard' hk' c1 c2)
        · exact step H s v hv c2 hc hcc
      · have c1' : ¬ Conn Hᶜᶜ (s.erase v) := by rwa [compl_compl]
        have hc' : Conn Hᶜᶜ s := by rwa [compl_compl]
        exact hasP4_of_compl H s (step Hᶜ s v hv c1' hcc hc')

lemma conn_of_preconnected (H : SimpleGraph α) (h : H.Preconnected) :
    Conn H Finset.univ := by
  intro T _ hT hU
  obtain ⟨x, hx⟩ := hT
  obtain ⟨y, hy⟩ := hU
  obtain ⟨p⟩ := h x y
  have hyT : y ∉ (T : Set α) := by
    simpa using (Finset.mem_sdiff.mp hy).2
  obtain ⟨d, -, hd1, hd2⟩ := p.exists_boundary_dart (T : Set α) (by simpa using hx) hyT
  exact ⟨d.fst, by simpa using hd1, d.snd,
    Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, by simpa using hd2⟩, d.adj⟩

lemma path_ge_four (G : SimpleGraph α) (h : HasP4 G Finset.univ) : 4 ≤ G.path := by
  obtain ⟨a, -, b, -, c, -, d, -, hab, hbc, hcd, hac, hbd, had⟩ := h
  have hac' : a ≠ c := by rintro rfl; exact had hcd
  have hbd' : b ≠ d := by rintro rfl; exact had hab
  have had' : a ≠ d := by rintro rfl; exact hac hcd.symm
  have hca : ¬ G.Adj c a := fun h => hac h.symm
  have hdb : ¬ G.Adj d b := fun h => hbd h.symm
  have hda : ¬ G.Adj d a := fun h => had h.symm
  have hl : G.isInducedPath [a, b, c, d] := by
    refine ⟨?_, ?_⟩
    · simp [hab.ne, hac', had', hbc.ne, hbd', hcd.ne]
    · intro i j
      fin_cases i <;> fin_cases j <;>
        simp [hab, hbc, hcd, hab.symm, hbc.symm, hcd.symm, hac, hbd, had, hca, hdb, hda]
  have := length_le_path_of_isInducedPath G [a, b, c, d] hl
  simpa using this

lemma path_ge_two (G : SimpleGraph α) {x y : α} (hxy : G.Adj x y) : 2 ≤ G.path := by
  have hl : G.isInducedPath [x, y] := by
    refine ⟨?_, ?_⟩
    · simpa using hxy.ne
    · intro i j
      fin_cases i <;> fin_cases j <;> simp [hxy, hxy.symm]
  have := length_le_path_of_isInducedPath G [x, y] hl
  simpa using this

/-- Unit 3139: WrittenOnTheWallII.GraphConjecture137.conjecture137 (Written on the Wall II - Conjecture 137). Prove exactly this statement; do not change it. -/
theorem proof [Nontrivial α] (G : SimpleGraph α) (h : G.Connected) :
    (4 : ℝ) / Gᶜ.pathCoverNumber ≤ G.path := by
  classical
  have hconn : Conn G Finset.univ := conn_of_preconnected G h.preconnected
  -- an edge of `G`
  obtain ⟨u, w, huw⟩ := exists_pair_ne α
  obtain ⟨x, -, y, -, hxy⟩ := hconn {u} (Finset.subset_univ _) (by simp)
    ⟨w, by simp [huw.symm]⟩
  have h2 : (2 : ℝ) ≤ G.path := by exact_mod_cast path_ge_two G hxy
  have hpath0 : (0 : ℝ) ≤ G.path := by positivity
  rcases Nat.lt_or_ge (Gᶜ.pathCoverNumber) 2 with hp | hp
  · rcases Nat.lt_or_ge (Gᶜ.pathCoverNumber) 1 with hp0 | hp1
    · have : Gᶜ.pathCoverNumber = 0 := by omega
      rw [this]; simpa using hpath0
    · have h1 : Gᶜ.pathCoverNumber = 1 := by omega
      -- the complement has a single covering path, so it is connected
      have hmem : 1 ∈ { k | ∃ P : Finset (Finset α), P.card = k ∧ IsPathCover Gᶜ P } := by
        have hne : { k | ∃ P : Finset (Finset α), P.card = k ∧ IsPathCover Gᶜ P }.Nonempty := by
          by_contra hemp
          rw [Set.not_nonempty_iff_eq_empty] at hemp
          have : Gᶜ.pathCoverNumber = 0 := by
            unfold pathCoverNumber; rw [hemp]; exact Nat.sInf_empty
          omega
        have := Nat.sInf_mem hne
        unfold pathCoverNumber at h1
        rwa [h1] at this
      obtain ⟨P, hPcard, hdisj, hcov, hpaths⟩ := hmem
      obtain ⟨S, rfl⟩ := Finset.card_eq_one.mp hPcard
      obtain ⟨a, b, p, -, hS⟩ := hpaths S (Finset.mem_singleton_self S)
      have hsupp : ∀ z : α, z ∈ p.support := by
        intro z
        have hz := hcov (Finset.mem_univ z)
        simp only [Finset.singleton_biUnion, id] at hz
        rw [hS] at hz
        simpa using hz
      have hpre : Gᶜ.Preconnected := by
        intro z1 z2
        have r1 : Gᶜ.Reachable a z1 := ⟨p.takeUntil z1 (hsupp z1)⟩
        have r2 : Gᶜ.Reachable a z2 := ⟨p.takeUntil z2 (hsupp z2)⟩
        exact r1.symm.trans r2
      have hP4 := seinsche (Fintype.card α) G Finset.univ Finset.card_univ
        Fintype.one_lt_card hconn (conn_of_preconnected Gᶜ hpre)
      have h4 : (4 : ℝ) ≤ G.path := by exact_mod_cast path_ge_four G hP4
      rw [h1]; simpa using h4
  · have hp' : (2 : ℝ) ≤ Gᶜ.pathCoverNumber := by exact_mod_cast hp
    calc (4 : ℝ) / Gᶜ.pathCoverNumber ≤ 4 / 2 :=
          div_le_div_of_nonneg_left (by norm_num) (by norm_num) hp'
      _ = 2 := by norm_num
      _ ≤ G.path := h2

end Thsis.Unit3139
