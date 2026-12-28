module

public import WaringEsymm4.GeneralLogBorderBoundFinal

/-!
Squarefree initial degeneration of the sum with Q.

The construction preserves the squarefree Hilbert function, proves downward
closure, and gives terminal vanishing for the exact-Hilbert data extracted
from a hypothetical counterexample. The general Macaulay growth theorem and
the terminal coefficient estimate remain open here; Theorem A is not asserted.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open BorderApolarity

/-- The sum with the square ideal remains a truncated graded ideal. -/
theorem gradedIdeal_sup_Q {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) :
    IsGradedIdeal (fun m => I m ⊔ Q (K := ℂ) n m.val) := by
  intro m hm i p hp
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hp
  rw [map_add]
  exact Submodule.add_mem _ (Submodule.mem_sup_left (hI m hm i a ha))
    (Submodule.mem_sup_right (Q_mulCoordinate i b hb))

/-- Squarefree standard exponents of the quotient by I + Q. -/
noncomputable def squarefreeStandard {n m : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n m)) : Finset (OrderedExp n m) := by
  classical
  exact Finset.univ \ leadingIndices (I ⊔ Q (K := ℂ) n m)

/-- The standard exponents of I + Q really are squarefree. -/
theorem squarefreeStandard_squarefree {n m : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n m))
    {a : OrderedExp n m} (ha : a ∈ squarefreeStandard I) : isSquarefreeExp a := by
  classical
  by_contra h
  have hQ : a ∈ Q_monoms n m := by simp [Q_monoms, h]
  have hlead : a ∈ leadingIndices (Q (K := ℂ) n m) := by
    simpa [Q] using hQ
  exact (Finset.mem_sdiff.mp ha).2 (leadingIndices_mono le_sup_right hlead)

/-- The squarefree survivor count is the dimension of the squarefree quotient. -/
theorem squarefreeStandard_card {n m : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    (squarefreeStandard I).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ (I ⊔ Q (K := ℂ) n m)) := by
  classical
  have h := (I ⊔ Q (K := ℂ) n m).finrank_quotient_add_finrank
  rw [squarefreeStandard, Finset.card_sdiff_of_subset (Finset.subset_univ _),
    leadingMonomials_card_eq_finrank]
  simpa using (Nat.eq_sub_of_add_eq h).symm

/-- Exact sequence, expressed entirely in terms of the two initial counts. -/
theorem squarefreeStandard_card_add_Q {n m : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    Module.finrank ℂ (Q (K := ℂ) n m ⧸ coordinateIntersection I (Q_monoms n m)) +
      (squarefreeStandard I).card = Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ I) := by
  rw [squarefreeStandard_card]
  exact coordinate_quotient_dimension_identity I (Q_monoms n m)

/-- Multiplication compatibility for the initial ideal of I + Q. -/
theorem squarefree_initial_mul {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) (m : Fin (D + 1)) (hm : m.val + 1 ≤ D)
    (i : Fin n) (a : OrderedExp n m.val)
    (ha : a ∈ leadingIndices (I m ⊔ Q (K := ℂ) n m.val)) :
    mulExponent i a ∈ leadingIndices
      (I ⟨m.val + 1, by omega⟩ ⊔ Q (K := ℂ) n (m.val + 1)) := by
  exact (initial_monomial_ideal _ (gradedIdeal_sup_Q I hI)).2 m hm i a ha

/-- The squarefree exponent attached to a subset, including the empty subset. -/
def faceExponent {n : ℕ} (s : Finset (Fin n)) : OrderedExp n s.card :=
  ⟨fun i => ⟨if i ∈ s then 1 else 0, by
    split_ifs with hi
    · have := Finset.card_pos.mpr ⟨i, hi⟩; omega
    · omega⟩, by simp⟩

/-- The support of a squarefree exponent. -/
def exponentFace {n m : ℕ} (a : OrderedExp n m) : Finset (Fin n) :=
  Finset.univ.filter (fun i => (a.1 i : ℕ) = 1)

/-- Squarefree exponents have support of the specified degree. -/
theorem exponentFace_card {n m : ℕ} (a : OrderedExp n m)
    (ha : isSquarefreeExp a) : (exponentFace a).card = m := by
  have he : ∀ i, (if (a.1 i : ℕ) = 1 then 1 else 0) = (a.1 i : ℕ) := by
    intro i
    have := ha i
    split_ifs <;> omega
  unfold exponentFace
  rw [Finset.card_eq_sum_ones, Finset.sum_filter]
  simp_rw [he]
  exact a.2

/-- Exponent supports distinguish squarefree monomials. -/
theorem exponentFace_inj {n m : ℕ} {a b : OrderedExp n m}
    (ha : isSquarefreeExp a) (hb : isSquarefreeExp b)
    (h : exponentFace a = exponentFace b) : a = b := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  have he : (a.1 i : ℕ) = 1 ↔ (b.1 i : ℕ) = 1 := by
    simpa [exponentFace] using Finset.ext_iff.mp h i
  have := ha i
  have := hb i
  omega

/-- Surviving subset faces of the squarefree quotient, cut off at D. -/
noncomputable def squarefreeFaces {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (d : ℕ) : Finset (Finset (Fin n)) := by
  classical
  exact (Finset.univ.powersetCard d).filter fun s =>
    ∃ h : s.card ≤ D, faceExponent s ∈ squarefreeStandard (I ⟨s.card, by omega⟩)

/-- Membership in the subset family records its degree and its actual initial survivor. -/
theorem mem_squarefreeFaces {n D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (s : Finset (Fin n)) : s ∈ squarefreeFaces I d ↔ s.card = d ∧
      ∃ h : s.card ≤ D, faceExponent s ∈ squarefreeStandard (I ⟨s.card, by omega⟩) := by
  classical
  simp [squarefreeFaces, Finset.mem_powersetCard]

/-- All faces have the degree used to index their layer. -/
theorem squarefreeFaces_sized {n D d : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    {s : Finset (Fin n)} (hs : s ∈ squarefreeFaces I d) : s.card = d :=
  ((mem_squarefreeFaces I s).mp hs).1

/-- Initial squarefree faces remain initial when a fresh vertex is inserted. -/
theorem initial_face_insert {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) (s : Finset (Fin n)) (i : Fin n) (hi : i ∉ s)
    (ht : (insert i s).card ≤ D) (hs : s.card ≤ D)
    (ha : faceExponent s ∈ leadingIndices (I ⟨s.card, by omega⟩ ⊔ Q n s.card)) :
    faceExponent (insert i s) ∈ leadingIndices
      (I ⟨(insert i s).card, by omega⟩ ⊔ Q n (insert i s).card) := by
  classical
  have hc := Finset.card_insert_of_notMem hi
  have hmul := squarefree_initial_mul I hI ⟨s.card, by omega⟩
    (show s.card + 1 ≤ D by omega) i (faceExponent s) ha
  suffices ∀ (d : ℕ) (hd : d ≤ D) (b : OrderedExp n d),
      d = s.card + 1 →
      (∀ j, (b.1 j : ℕ) = if j ∈ insert i s then 1 else 0) →
      b ∈ leadingIndices (I ⟨d, by omega⟩ ⊔ Q n d) from
    this _ ht _ hc (fun _ => rfl)
  intro d hd b hdeg hb
  subst d
  have he : b = mulExponent i (faceExponent s) := by
    apply Subtype.ext
    funext j
    apply Fin.ext
    rw [hb j]
    by_cases hj : j = i
    · subst j; simp [mulExponent, faceExponent, hi]
    · simp [mulExponent, faceExponent, hj]
  rw [he]
  exact hmul

/-- Initial faces are upward closed under inclusion within the truncation. -/
theorem initial_face_subset {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) (s t : Finset (Fin n)) (hst : s ⊆ t)
    (ht : t.card ≤ D) (hs : s.card ≤ D)
    (ha : faceExponent s ∈ leadingIndices (I ⟨s.card, by omega⟩ ⊔ Q n s.card)) :
    faceExponent t ∈ leadingIndices (I ⟨t.card, by omega⟩ ⊔ Q n t.card) := by
  classical
  induction t using Finset.strongInductionOn with
  | _ t ih =>
    by_cases heq : s = t
    · subst t; exact ha
    have hnot : ¬t ⊆ s := fun h => heq (Finset.Subset.antisymm hst h)
    obtain ⟨i, hit, his⟩ := Finset.not_subset.mp hnot
    have herase : s ⊆ t.erase i := Finset.subset_erase.mpr ⟨hst, his⟩
    have hbound : (t.erase i).card ≤ D :=
      (Finset.card_le_card (Finset.erase_subset i t)).trans ht
    have hlead := ih _ (Finset.erase_ssubset hit) herase hbound ha
    have hi : i ∉ t.erase i := Finset.notMem_erase _ _
    have hfull : (insert i (t.erase i)).card ≤ D := by simpa [hit] using ht
    have hex : ∃ h : (insert i (t.erase i)).card ≤ D,
        faceExponent (insert i (t.erase i)) ∈ leadingIndices
          (I ⟨(insert i (t.erase i)).card, Nat.lt_succ_of_le h⟩ ⊔
            Q n (insert i (t.erase i)).card) :=
      ⟨hfull, initial_face_insert I hI (t.erase i) i hi hfull hbound hlead⟩
    rw [Finset.insert_erase hit] at hex
    exact hex.choose_spec

/-- Surviving squarefree faces form a downward closed family. -/
theorem squarefreeFaces_downward {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I) (d : ℕ) (s : Finset (Fin n))
    (hs : s ∈ squarefreeFaces I d) (u : Finset (Fin n)) (hus : u ⊆ s) :
    u ∈ squarefreeFaces I u.card := by
  classical
  obtain ⟨_, hD, hsurv⟩ := (mem_squarefreeFaces I s).mp hs
  have huD : u.card ≤ D := (Finset.card_le_card hus).trans hD
  apply (mem_squarefreeFaces I u).mpr
  refine ⟨rfl, huD, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, ?_⟩⟩
  intro hu
  exact (Finset.mem_sdiff.mp hsurv).2 (initial_face_subset I hI u s hus hD huD hu)

/-- Compare the subset and exponent descriptions without fixing a degree transport. -/
theorem squarefreeFaces_mem_exponent {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (D + 1)) (s : Finset (Fin n)) (a : OrderedExp n m.val)
    (hcard : s.card = m.val)
    (ha : ∀ j, (a.1 j : ℕ) = if j ∈ s then 1 else 0) :
    s ∈ squarefreeFaces I m.val ↔ a ∈ squarefreeStandard (I m) := by
  rcases m with ⟨m, hm⟩
  dsimp only at *
  subst m
  have he : a = faceExponent s := by
    apply Subtype.ext
    funext j
    exact Fin.ext (ha j)
  subst a
  rw [mem_squarefreeFaces]
  simp only [true_and]
  constructor
  · rintro ⟨_, h⟩; exact h
  · intro h; exact ⟨by omega, h⟩

/-- Passing between squarefree exponents and subsets preserves the survivor count. -/
theorem squarefreeFaces_card {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (D + 1)) :
    (squarefreeFaces I m.val).card = (squarefreeStandard (I m)).card := by
  classical
  symm
  rcases m with ⟨m, hm⟩
  apply Finset.card_bij (fun a _ => exponentFace a)
  · intro a ha
    have hsf := squarefreeStandard_squarefree _ ha
    apply (squarefreeFaces_mem_exponent I ⟨m, hm⟩ (exponentFace a) a
      (exponentFace_card a hsf) ?_).mpr ha
    intro j
    have := hsf j
    simp only [exponentFace, Finset.mem_filter, Finset.mem_univ, true_and]
    split_ifs <;> omega
  · intro a ha b hb hab
    exact exponentFace_inj (squarefreeStandard_squarefree _ ha)
      (squarefreeStandard_squarefree _ hb) hab
  · intro s hs
    have hc := squarefreeFaces_sized I hs
    dsimp only at hc
    subst m
    obtain ⟨_, hbound, hsurv⟩ := (mem_squarefreeFaces I s).mp hs
    refine ⟨faceExponent s, hsurv, ?_⟩
    ext j
    simp [exponentFace, faceExponent]

/-- The subset family computes the squarefree quotient Hilbert function exactly. -/
theorem squarefreeFaces_card_finrank {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (D + 1)) :
    (squarefreeFaces I m.val).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ (I m ⊔ Q n m.val)) := by
  rw [squarefreeFaces_card, squarefreeStandard_card]

/-- The two actual quotient Hilbert functions add to the full Hilbert function. -/
theorem squarefreeFaces_card_add_Q {n D : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (m : Fin (D + 1)) :
    Module.finrank ℂ (Q (K := ℂ) n m.val ⧸
        coordinateIntersection (I m) (Q_monoms n m.val)) +
      (squarefreeFaces I m.val).card =
        Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) := by
  rw [squarefreeFaces_card]
  exact squarefreeStandard_card_add_Q (I m)

/-- The full quotient cap bounds all subset layers through the truncation. -/
theorem squarefreeFaces_cap {n D r : ℕ}
    (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hcap : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r) :
    ∀ d, d ≤ D → (squarefreeFaces I d).card ≤ r := by
  intro d hd
  have h := squarefreeFaces_card_add_Q I ⟨d, by omega⟩
  have hc := hcap ⟨d, by omega⟩
  dsimp only at h hc
  omega

/-- The actual squarefree quotient vanishes at the logarithmic truncation. -/
theorem squarefreeFaces_log_terminal_empty {k n r : ℕ} (hk : 1 ≤ k) (hn : 2 ≤ n)
    (I : (m : Fin (4 * k * Nat.clog 2 n + 1)) →
      Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hcap : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hr : r ≤ n ^ (2 * k)) :
    squarefreeFaces I (4 * k * Nat.clog 2 n) = ∅ := by
  exact no_faces_at_log_truncation hk hn (squarefreeFaces I)
    (squarefreeFaces_downward I hI) (fun _ _ hs => squarefreeFaces_sized I hs)
    (squarefreeFaces_cap I hcap) hr

/-- At the terminal degree the Q quotient accounts for the full Hilbert value.
This conclusion does not require a separate saturation hypothesis. -/
theorem log_terminal_Q_finrank_eq {k n r : ℕ} (hk : 1 ≤ k) (hn : 2 ≤ n)
    (I : (m : Fin (4 * k * Nat.clog 2 n + 1)) →
      Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hcap : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hr : r ≤ n ^ (2 * k)) :
    let m : Fin (4 * k * Nat.clog 2 n + 1) := ⟨4 * k * Nat.clog 2 n, by omega⟩
    Module.finrank ℂ (Q (K := ℂ) n m.val ⧸
        coordinateIntersection (I m) (Q_monoms n m.val)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) := by
  have h := squarefreeFaces_card_add_Q I ⟨4 * k * Nat.clog 2 n, by omega⟩
  rw [squarefreeFaces_log_terminal_empty hk hn I hI hcap hr,
    Finset.card_empty, Nat.add_zero] at h
  exact h

/-- A coarse power cap suffices for the squarefree nilpotence argument. -/
theorem log_counterexample_power_cap {k n r : ℕ} (hk : 3 ≤ k)
    (hn : 2 * k ^ 2 ≤ n) (hr : r < Nat.choose n k + generalLogBonus k n) :
    r ≤ n ^ (2 * k) := by
  have hn2 : 2 ≤ n := by nlinarith
  have hkn : 2 * k ≤ n := by nlinarith
  have hlog : Nat.clog 2 n ≤ n :=
    Nat.clog_le_of_le_pow (Nat.lt_pow_self (by decide : 1 < 2)).le
  have hmul := Nat.mul_le_mul_left k hlog
  have hdiv := Nat.div_le_self (k * Nat.clog 2 n) 16
  have htop : k - 2 + k * Nat.clog 2 n / 16 ≤ n ^ 2 := by
    have hp := Nat.mul_le_mul_right n hkn
    have hnk := Nat.mul_le_mul_left k (show 1 ≤ n by omega)
    nlinarith [Nat.sub_le k 2]
  have hbonus : generalLogBonus k n ≤ n ^ (2 * (k - 2)) := by
    calc
      generalLogBonus k n ≤ (k - 2 + k * Nat.clog 2 n / 16) ^ (k - 2) :=
        Nat.choose_le_pow _ _
      _ ≤ (n ^ 2) ^ (k - 2) := Nat.pow_le_pow_left htop _
      _ = n ^ (2 * (k - 2)) := (pow_mul _ _ _).symm
  have hN : Nat.choose n k ≤ n ^ (2 * k - 1) :=
    (Nat.choose_le_pow _ _).trans (Nat.pow_le_pow_right (by omega) (by omega))
  have hB : generalLogBonus k n ≤ n ^ (2 * k - 1) :=
    hbonus.trans (Nat.pow_le_pow_right (by omega) (by omega))
  have he : 2 * k = (2 * k - 1) + 1 := by omega
  rw [he, pow_succ]
  nlinarith

/-- A hypothetical counterexample supplies the actual squarefree degeneration,
with no auxiliary assumptions on growth or on the initial squarefree ideal.
The terminal value is stated as the exact minimum furnished by border apolarity. -/
theorem exists_log_squarefree_degeneration {k n r : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k ^ 2 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k) r
      (MvPolynomial.esymm (Fin n) ℂ (2 * k)))
    (hr : r < Nat.choose n k + generalLogBonus k n) :
    let D := 4 * k * Nat.clog 2 n
    ∃ (I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
      (L : (m : Fin (D + 1)) → Finset (OrderedExp n m.val)),
      IsGradedIdeal I ∧
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) =
        min r (Fintype.card (OrderedExp n m.val))) ∧
      (∀ m, L m ⊆ Q_monoms n m.val) ∧
      (∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin n)
        (a : OrderedExp n m.val), a ∈ L m →
        mulExponent i a ∈ L ⟨m.val + 1, by omega⟩) ∧
      (∀ m, (Q_monoms n m.val \ L m).card =
        Module.finrank ℂ (Q (K := ℂ) n m.val ⧸
          coordinateIntersection (I m) (Q_monoms n m.val))) ∧
      (∀ m, (Q_monoms n m.val \ L m).card + (squarefreeFaces I m.val).card =
        min r (Fintype.card (OrderedExp n m.val))) ∧
      (∀ d, ∀ s ∈ squarefreeFaces I d, ∀ u ⊆ s,
        u ∈ squarefreeFaces I u.card) ∧
      (∀ d, ∀ s ∈ squarefreeFaces I d, s.card = d) ∧
      (∀ d, d ≤ D → (squarefreeFaces I d).card ≤ r) ∧
      squarefreeFaces I D = ∅ ∧
      (Q_monoms n D \ L ⟨D, by omega⟩).card =
        min r (Fintype.card (OrderedExp n D)) ∧
      ∃ m : Fin (D + 1), m.val = k ∧
        (Q_monoms n m.val \ L m).card < generalLogBonus k n := by
  let D := 4 * k * Nat.clog 2 n
  obtain ⟨I, L, hI, hdim, hLQ, hLmul, hM, hsplit, hsmall⟩ :=
    exists_log_initial_Q_with_small_middle hk hn hb hr
  have hcap : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r :=
    fun m => (hdim m).le.trans (Nat.min_le_left _ _)
  have hfaces : squarefreeFaces I D = ∅ :=
    squarefreeFaces_log_terminal_empty (by omega) (by nlinarith) I hI hcap
      (log_counterexample_power_cap hk hn hr)
  have hsplit' (m : Fin (D + 1)) :
      (Q_monoms n m.val \ L m).card + (squarefreeFaces I m.val).card =
        min r (Fintype.card (OrderedExp n m.val)) := by
    rw [squarefreeFaces_card_finrank]
    exact hsplit m
  refine ⟨I, L, hI, hdim, hLQ, hLmul, hM, hsplit',
    squarefreeFaces_downward I hI, fun _ _ hs => squarefreeFaces_sized I hs,
    squarefreeFaces_cap I hcap, hfaces, ?_, hsmall⟩
  have ht := hsplit' ⟨D, by omega⟩
  dsimp only at ht
  rwa [hfaces, Finset.card_empty, Nat.add_zero] at ht


end WaringEsymm4.LogBorder
