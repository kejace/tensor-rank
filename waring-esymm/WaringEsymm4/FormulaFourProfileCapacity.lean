module

public import WaringEsymm4.SexticTenGe129
public import Mathlib.Algebra.Order.Antidiag.FinsuppEquiv

/-!
# Formula (4): capacities and downset invariants

The cubic capacity uses all rows, including zero rows. This convention is
necessary in degree two. Labels are ordered by nonincreasing row size.

The source W39 report and Audit 52 are located in
`astra-w39-sigma67-68-78-breakthrough` in this checkout. The W40 report is
in `astra-w40-higher-even-records`.
-/

@[expose] public section
namespace WaringEsymm4.FormulaFourProfileCapacity
open Finset QModule QuinticExact78910 SexticNineGe94
attribute [local instance] Classical.propDecidable
/-- Formula (4) with its ambient variable count made explicit. -/
def generalLoopCapacity (n d : ℕ) (rows loops : List ℕ) : ℕ :=
  let s := rows.length
  if (rows.zip loops).all (fun p => decide (s - 1 + p.2 ≤ p.1)) then
    let c := ((rows.zip loops).map (fun p => p.1 - (s - 1) - p.2)).foldl min (n - s)
    ((List.range (min c (d - 2 * s) + 1)).map fun v =>
      Nat.choose c v * allocations (d - 2 * s - v) loops.sum).sum
  else 0
/-- One independent maximum for a repeated-variable set. -/
def generalRepeatedCapacity (n d : ℕ) (rows : List ℕ) : ℕ :=
  ((loopChoices rows.length).map (generalLoopCapacity n d rows)).foldl max 0
/-- Sum over labelled choices of repeated rows, retaining multiplicities. -/
def generalProfileCapacity (n d : ℕ) (a : List ℕ) : ℕ :=
  ((a.sublists.filter fun rows => !rows.isEmpty && decide (2 * rows.length ≤ d)).map
    (generalRepeatedCapacity n d)).sum
theorem generalProfileCapacity_nine (d : ℕ) (a : List ℕ) :
    generalProfileCapacity 9 d a = SexticNineGe94.profileCapacity d a := by
  rfl
theorem generalProfileCapacity_ten (d : ℕ) (a : List ℕ) :
    generalProfileCapacity 10 d a = SexticTenGe129.profileCapacityTen d a := by
  rfl
/-- The cubic with a distinguished square; the diagonal is a cube. -/
def rowCubic {n : ℕ} (i j : Fin n) : Monomial n :=
  fun k => (if k = i then 2 else 0) + if k = j then 1 else 0
/-- Cubic survivors in a specified row. -/
noncomputable def rowSet {n : ℕ} (L : Set (Monomial n)) (i : Fin n) :
    Finset (Fin n) := by
  exact univ.filter fun j => rowCubic i j ∉ L
/-- Size of a cubic row. -/
noncomputable def rowSize {n : ℕ} (L : Set (Monomial n)) (i : Fin n) : ℕ :=
  (rowSet L i).card
/-- Whether the diagonal cubic survives. -/
def hasLoop {n : ℕ} (L : Set (Monomial n)) (i : Fin n) : Prop :=
  rowCubic i i ∉ L
/-- Fixed zero-one loop bit of the ideal, independent of a monomial. -/
noncomputable def loopBit {n : ℕ} (L : Set (Monomial n)) (i : Fin n) : ℕ := by
  exact if hasLoop L i then 1 else 0
/-- Variable labels ordered by nonincreasing row size, retaining ties. -/
noncomputable def rowOrder {n : ℕ} (L : Set (Monomial n)) : List (Fin n) :=
  (List.finRange n).mergeSort (fun i j => decide (rowSize L j ≤ rowSize L i))
private theorem rowOrder_nodup {n : ℕ} (L : Set (Monomial n)) : (rowOrder L).Nodup :=
  (List.mergeSort_perm _ _).nodup_iff.mpr (List.nodup_finRange n)
@[simp] private theorem mem_rowOrder {n : ℕ} (L : Set (Monomial n)) (i : Fin n) :
    i ∈ rowOrder L := by simp [rowOrder]
/-- The sorted full profile, retaining zero rows. -/
noncomputable def rowProfile {n : ℕ} (L : Set (Monomial n)) : List ℕ :=
  (rowOrder L).map (rowSize L)
theorem rowProfile_length {n : ℕ} (L : Set (Monomial n)) :
    (rowProfile L).length = n := by simp [rowProfile, rowOrder]
theorem rowProfile_sorted {n : ℕ} (L : Set (Monomial n)) :
    (rowProfile L).Pairwise (· ≥ ·) := by
  have h := List.pairwise_mergeSort
    (le := fun i j : Fin n => decide (rowSize L j ≤ rowSize L i))
    (by intro a b c hab hbc; simp only [decide_eq_true_eq] at *; omega)
    (by intro a b; simp only [Bool.or_eq_true, decide_eq_true_eq]; omega) (List.finRange n)
  simpa only [rowProfile, rowOrder, List.pairwise_map, decide_eq_true_eq] using h
/-- Repeated-variable support. -/
def repeatedSet {n : ℕ} (m : Monomial n) : Finset (Fin n) :=
  univ.filter fun i => 2 ≤ m i
/-- Variables carrying at least one extra unit above the base square. -/
def tripleSet {n : ℕ} (m : Monomial n) : Finset (Fin n) :=
  univ.filter fun i => 3 ≤ m i
/-- Variables occurring with exponent exactly one. -/
def singleSet {n : ℕ} (m : Monomial n) : Finset (Fin n) :=
  univ.filter fun i => m i = 1
/-- Fixed allowed locations of extra units for a repeated set. -/
noncomputable def loopSet {n : ℕ} (L : Set (Monomial n))
    (R : Finset (Fin n)) : Finset (Fin n) := by
  exact R.filter (hasLoop L)
/-- Simultaneously allowed external variables. -/
noncomputable def externalSet {n : ℕ} (L : Set (Monomial n))
    (R : Finset (Fin n)) : Finset (Fin n) := by
  exact univ.filter fun j => j ∉ R ∧ ∀ i ∈ R, j ∈ rowSet L i
/-- Complementary formulation of monomial ideal closure. -/
def Downset {n : ℕ} (O : Set (Monomial n)) : Prop :=
  ∀ ⦃m u⦄, m ∈ O → u ≤ m → u ∈ O
theorem upperClosed_iff_downset_compl {n : ℕ} (L : Set (Monomial n)) :
    UpperClosed L ↔ Downset Lᶜ := by
  constructor
  · intro h m u hm hu hmem
    exact hm (h hmem hu)
  · intro h u m hu hum
    by_contra hm
    exact h hm hum hu
theorem divisor_survives {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m u : Monomial n} (hm : m ∉ L) (hu : u ≤ m) : u ∉ L :=
  fun h => hm (hL h hu)
theorem repeated_mem_rowSet {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i j : Fin n} (hi : i ∈ repeatedSet m) (hj : 1 ≤ m j) (hne : j ≠ i) :
    j ∈ rowSet L i := by
  simp only [rowSet, mem_filter, mem_univ, true_and]
  apply divisor_survives hL hm
  have hi' : 2 ≤ m i := (mem_filter.mp hi).2
  intro k
  by_cases hki : k = i
  · subst k
    simpa [rowCubic, Ne.symm hne] using hi'
  · by_cases hkj : k = j
    · subst k
      simpa [rowCubic, hne] using hj
    · simp [rowCubic, hki, hkj]
theorem triple_hasLoop {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ tripleSet m) : hasLoop L i := by
  apply divisor_survives hL hm
  have hi' : 3 ≤ m i := (mem_filter.mp hi).2
  intro k
  by_cases hk : k = i
  · subst k
    simpa [rowCubic] using hi'
  · simp [rowCubic, hk]
theorem loopBit_le_one {n : ℕ} (L : Set (Monomial n)) (i : Fin n) :
    loopBit L i ≤ 1 := by
  unfold loopBit
  split_ifs <;> omega
theorem tripleSet_subset_loopSet {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L) :
    tripleSet m ⊆ loopSet L (repeatedSet m) := by
  intro i hi
  have hi' : 3 ≤ m i := (mem_filter.mp hi).2
  exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _, by omega⟩,
    triple_hasLoop hL hm hi⟩
theorem singleSet_subset_externalSet {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L) :
    singleSet m ⊆ externalSet L (repeatedSet m) := by
  intro j hj
  have hj' : m j = 1 := (mem_filter.mp hj).2
  apply mem_filter.mpr
  refine ⟨mem_univ _, ?_, ?_⟩
  · simp [repeatedSet, hj']
  · intro i hi
    apply repeated_mem_rowSet hL hm hi (by omega)
    intro h
    subst j
    have hi' := (mem_filter.mp hi).2
    omega
theorem repeated_erase_subset_rowSet {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (repeatedSet m).erase i ⊆ rowSet L i := by
  intro j hj
  obtain ⟨hne, hj⟩ := mem_erase.mp hj
  exact repeated_mem_rowSet hL hm hi (by have h := (mem_filter.mp hj).2; omega) hne
theorem row_inter_repeated {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    rowSet L i ∩ repeatedSet m =
      if hasLoop L i then repeatedSet m else (repeatedSet m).erase i := by
  have hoff := repeated_erase_subset_rowSet hL hm hi
  have hdiag : i ∈ rowSet L i ↔ hasLoop L i := by simp [rowSet, hasLoop]
  ext j
  by_cases hloop : hasLoop L i
  · simp only [hloop, ite_true, mem_inter]
    constructor
    · exact And.right
    · intro hj
      refine ⟨?_, hj⟩
      by_cases hji : j = i
      · subst j
        exact hdiag.mpr hloop
      · exact hoff (mem_erase.mpr ⟨hji, hj⟩)
  · simp only [hloop, ite_false, mem_inter, mem_erase]
    constructor
    · rintro ⟨hr, hj⟩
      refine ⟨?_, hj⟩
      intro hji
      subst j
      exact hloop (hdiag.mp hr)
    · rintro ⟨hji, hj⟩
      exact ⟨hoff (mem_erase.mpr ⟨hji, hj⟩), hj⟩
theorem card_row_inter_repeated {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (rowSet L i ∩ repeatedSet m).card = (repeatedSet m).card - 1 + loopBit L i := by
  have hpos := card_pos.mpr ⟨i, hi⟩
  rw [row_inter_repeated hL hm hi]
  by_cases hloop : hasLoop L i
  · simp only [hloop, ite_true, loopBit]
    omega
  · simp [hloop, loopBit, card_erase_of_mem hi]
theorem row_validity {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (repeatedSet m).card - 1 + loopBit L i ≤ rowSize L i := by
  rw [← card_row_inter_repeated hL hm hi]
  exact card_le_card inter_subset_left
theorem card_row_sdiff_repeated {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (rowSet L i \ repeatedSet m).card =
      rowSize L i - ((repeatedSet m).card - 1) - loopBit L i := by
  rw [card_sdiff, inter_comm, card_row_inter_repeated hL hm hi]
  exact Nat.sub_add_eq _ _ _
theorem card_externalSet_le_row {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (externalSet L (repeatedSet m)).card ≤
      rowSize L i - ((repeatedSet m).card - 1) - loopBit L i := by
  rw [← card_row_sdiff_repeated hL hm hi]
  apply card_le_card
  intro j hj
  obtain ⟨_, hnot, hall⟩ := mem_filter.mp hj
  exact mem_sdiff.mpr ⟨hall i hi, hnot⟩
theorem card_externalSet_le_complement {n : ℕ} (L : Set (Monomial n))
    (R : Finset (Fin n)) : (externalSet L R).card ≤ n - R.card := by
  have hsub : externalSet L R ⊆ univ \ R := by
    intro j hj
    exact mem_sdiff.mpr ⟨mem_univ _, (mem_filter.mp hj).2.1⟩
  have hcard := card_le_card hsub
  simpa [card_sdiff_of_subset (subset_univ R)] using hcard
theorem card_externalSet_le_triple_row {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L)
    {i : Fin n} (hi : i ∈ repeatedSet m) :
    (externalSet L (repeatedSet m)).card ≤ rowSize L i -
      ((repeatedSet m).card - 1) - (if i ∈ tripleSet m then 1 else 0) := by
  have hc := card_externalSet_le_row hL hm hi
  have hb : (if i ∈ tripleSet m then 1 else 0) ≤ loopBit L i := by
    by_cases ht : i ∈ tripleSet m
    · simp [ht, loopBit, triple_hasLoop hL hm ht]
    · simp [ht]
  omega
theorem two_mul_card_repeated_le_degree {n : ℕ} (m : Monomial n) :
    2 * (repeatedSet m).card ≤ degree m := by
  calc
    2 * (repeatedSet m).card = ∑ _i ∈ repeatedSet m, 2 := by simp [Nat.mul_comm]
    _ ≤ ∑ i ∈ repeatedSet m, m i := sum_le_sum fun i hi => (mem_filter.mp hi).2
    _ ≤ ∑ i : Fin n, m i := sum_le_sum_of_subset_of_nonneg (subset_univ _) (by simp)
    _ = degree m := rfl
/-- Extra units above the square baseline, on the ambient variable set. -/
noncomputable def extraVector {n : ℕ} (m : Monomial n) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => m i - 2)
@[simp] theorem extraVector_apply {n : ℕ} (m : Monomial n) (i : Fin n) :
    extraVector m i = m i - 2 := by
  simp [extraVector]
theorem extraVector_support_subset {n : ℕ} {L : Set (Monomial n)}
    (hL : UpperClosed L) {m : Monomial n} (hm : m ∉ L) :
    (extraVector m).support ⊆ loopSet L (repeatedSet m) := by
  intro i hi
  apply tripleSet_subset_loopSet hL hm
  have hne := Finsupp.mem_support_iff.mp hi
  simp only [extraVector_apply] at hne
  exact mem_filter.mpr ⟨mem_univ _, by omega⟩
theorem degree_decomposition {n : ℕ} (m : Monomial n) :
    degree m = 2 * (repeatedSet m).card + (singleSet m).card +
      ∑ i : Fin n, extraVector m i := by
  have hpoint : ∀ i : Fin n, m i = (if i ∈ repeatedSet m then 2 else 0) +
      (if i ∈ singleSet m then 1 else 0) + extraVector m i := by
    intro i
    simp only [repeatedSet, singleSet, mem_filter, mem_univ, true_and, extraVector_apply]
    split_ifs <;> omega
  calc
    degree m = ∑ i : Fin n, ((if i ∈ repeatedSet m then 2 else 0) +
        (if i ∈ singleSet m then 1 else 0) + extraVector m i) :=
      sum_congr rfl (fun i _ => hpoint i)
    _ = 2 * (repeatedSet m).card + (singleSet m).card +
        ∑ i : Fin n, extraVector m i := by
      simp [sum_add_distrib, Nat.mul_comm]
theorem eq_of_repeated_single_extra_eq {n : ℕ} {m u : Monomial n}
    (hR : repeatedSet m = repeatedSet u) (hS : singleSet m = singleSet u)
    (hX : extraVector m = extraVector u) : m = u := by
  funext i
  have hr : (2 ≤ m i) ↔ 2 ≤ u i := by
    have h := Finset.ext_iff.mp hR i
    simpa [repeatedSet] using h
  have hs : (m i = 1) ↔ u i = 1 := by
    have h := Finset.ext_iff.mp hS i
    simpa [singleSet] using h
  have hx := congrArg (fun f : Fin n →₀ ℕ => f i) hX
  simp only [extraVector_apply] at hx
  omega
theorem card_extra_allocations {n : ℕ} (E : Finset (Fin n)) (k : ℕ) :
    (E.finsuppAntidiag k).card = allocations k E.card := by
  by_cases he : E.card = 0
  · have hE := card_eq_zero.mp he
    subst E
    by_cases hk : k = 0
    · subst k
      simp [allocations]
    · simp [allocations, hk, finsuppAntidiag_empty_of_ne_zero hk]
  · rw [card_finsuppAntidiag_nat_eq_choose]
    simp only [allocations, he, ite_false]
    rw [Nat.add_comm E.card k]
    apply Nat.choose_symm_of_eq_add
    omega
theorem sum_extraVector {n : ℕ} (m : Monomial n) (E : Finset (Fin n))
    (hE : (extraVector m).support ⊆ E) :
    ∑ i ∈ E, extraVector m i = ∑ i : Fin n, extraVector m i := by
  apply sum_subset (subset_univ E)
  intro i _ hi
  exact Finsupp.notMem_support_iff.mp (fun hs => hi (hE hs))
/-- Fixed repeated and single sets leave only a stars-and-bars choice.
The loop set is fixed by the ideal, so different triple supports are counted
in this one bound. -/
theorem card_fixed_repeated_single_le_allocations {n d : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (R S : Finset (Fin n)) :
    ((survivors (fullLayer n d) L).filter
      (fun m => repeatedSet m = R ∧ singleSet m = S)).card ≤
      allocations (d - 2 * R.card - S.card) (loopSet L R).card := by
  rw [← card_extra_allocations]
  apply card_le_card_of_injOn extraVector
  · intro m hm
    obtain ⟨hm, hR, hS⟩ := mem_filter.mp hm
    obtain ⟨hd, hsurv⟩ := mem_filter.mp hm
    have hd' := mem_fullLayer.mp hd
    have hsupp := extraVector_support_subset hL hsurv
    rw [hR] at hsupp
    apply mem_finsuppAntidiag.mpr
    refine ⟨?_, hsupp⟩
    rw [sum_extraVector m (loopSet L R) hsupp]
    have hdeg := degree_decomposition m
    rw [hd', hR, hS] at hdeg
    omega
  · intro m hm u hu hX
    obtain ⟨_, hmR, hmS⟩ := mem_filter.mp hm
    obtain ⟨_, huR, huS⟩ := mem_filter.mp hu
    exact eq_of_repeated_single_extra_eq (hmR.trans huR.symm) (hmS.trans huS.symm) hX
/-- The geometric fiber bound, with any upper bound on the number of
simultaneously allowed external variables. There is one allocation factor
for the fixed loop set, including every possible actual triple support. -/
theorem card_repeated_fiber_le_sum {n d : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L) (R : Finset (Fin n))
    (c : ℕ) (hc : (externalSet L R).card ≤ c) :
    ((survivors (fullLayer n d) L).filter (fun m => repeatedSet m = R)).card ≤
      ∑ v ∈ range (min c (d - 2 * R.card) + 1),
        Nat.choose c v * allocations (d - 2 * R.card - v) (loopSet L R).card := by
  let T := (survivors (fullLayer n d) L).filter (fun m => repeatedSet m = R)
  have hmap : (T : Set (Monomial n)).MapsTo (fun m => (singleSet m).card)
      (range (min c (d - 2 * R.card) + 1)) := by
    intro m hm
    obtain ⟨hm, hR⟩ := mem_filter.mp hm
    obtain ⟨hd, hmL⟩ := mem_filter.mp hm
    have hs := card_le_card (singleSet_subset_externalSet hL hmL)
    rw [hR] at hs
    have hg := degree_decomposition m
    rw [mem_fullLayer.mp hd, hR] at hg
    apply mem_range.mpr
    change (singleSet m).card < min c (d - 2 * R.card) + 1
    omega
  change T.card ≤ _
  rw [card_eq_sum_card_fiberwise hmap]
  apply sum_le_sum
  intro v _
  let Tv := T.filter fun m => (singleSet m).card = v
  have hsingle : (Tv : Set (Monomial n)).MapsTo singleSet
      ((externalSet L R).powersetCard v) := by
    intro m hm
    obtain ⟨hmT, hv⟩ := mem_filter.mp hm
    obtain ⟨hm, hR⟩ := mem_filter.mp hmT
    have hmL := (mem_filter.mp hm).2
    apply mem_powersetCard.mpr
    refine ⟨?_, hv⟩
    simpa only [hR] using singleSet_subset_externalSet hL hmL
  change Tv.card ≤ _
  rw [card_eq_sum_card_fiberwise hsingle]
  calc
    _ ≤ ∑ S ∈ (externalSet L R).powersetCard v,
        allocations (d - 2 * R.card - v) (loopSet L R).card := by
      apply sum_le_sum
      intro S hS
      have hSv := (mem_powersetCard.mp hS).2
      have hbound := card_fixed_repeated_single_le_allocations (d := d) L hL R S
      rw [hSv] at hbound
      apply le_trans (card_le_card ?_) hbound
      intro m hm
      obtain ⟨hm, hS⟩ := mem_filter.mp hm
      obtain ⟨hm, _⟩ := mem_filter.mp hm
      obtain ⟨hm, hR⟩ := mem_filter.mp hm
      exact mem_filter.mpr ⟨hm, hR, hS⟩
    _ = Nat.choose (externalSet L R).card v *
        allocations (d - 2 * R.card - v) (loopSet L R).card := by
      simp
    _ ≤ Nat.choose c v * allocations (d - 2 * R.card - v) (loopSet L R).card :=
      Nat.mul_le_mul_right _ (Nat.choose_le_choose v hc)
private theorem le_fold_min (xs : List ℕ) (a b : ℕ) (ha : b ≤ a)
    (hx : ∀ x ∈ xs, b ≤ x) : b ≤ xs.foldl min a := by
  induction xs generalizing a with
  | nil => exact ha
  | cons x xs ih =>
    exact ih (min a x) (le_min ha (hx x (by simp)))
      (fun y hy => hx y (by simp [hy]))
private theorem acc_le_fold_max (xs : List ℕ) (a : ℕ) : a ≤ xs.foldl max a := by
  induction xs generalizing a with
  | nil => exact le_rfl
  | cons x xs ih => exact (le_max_left a x).trans (ih (max a x))
private theorem mem_le_fold_max (xs : List ℕ) (a x : ℕ) (hx : x ∈ xs) :
    x ≤ xs.foldl max a := by
  induction xs generalizing a with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact (le_max_right a x).trans (acc_le_fold_max ys _)
    · exact ih (max a y) hx
private theorem map_loopBit_mem {n : ℕ} (L : Set (Monomial n)) (r : List (Fin n)) :
    r.map (loopBit L) ∈ loopChoices r.length := by
  induction r with
  | nil => simp [loopChoices]
  | cons i r ih =>
    simp only [List.length_cons, loopChoices, List.mem_flatMap]
    refine ⟨r.map (loopBit L), ih, ?_⟩
    have h := loopBit_le_one L i
    have hb : loopBit L i = 0 ∨ loopBit L i = 1 := by omega
    rcases hb with hb | hb <;> simp [hb]

theorem card_monomials_with_repeated_le {n d : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L) (r : List (Fin n)) (hr : r.Nodup) :
    ((survivors (fullLayer n d) L).filter (fun m => repeatedSet m = r.toFinset)).card ≤
      generalRepeatedCapacity n d (r.map (rowSize L)) := by
  let T := (survivors (fullLayer n d) L).filter (fun m => repeatedSet m = r.toFinset)
  by_cases hT : T.Nonempty
  · obtain ⟨m, hm⟩ := hT
    obtain ⟨hm, hR⟩ := mem_filter.mp hm
    have hmL := (mem_filter.mp hm).2
    have hlen : r.toFinset.card = r.length := List.toFinset_card_of_nodup hr
    have hvalid : ∀ i ∈ r, r.length - 1 + loopBit L i ≤ rowSize L i := by
      intro i hi
      have h := row_validity hL hmL (i := i) (by simpa [hR] using hi)
      simpa [hR, hlen] using h
    have hc : (externalSet L r.toFinset).card ≤
        (r.map (fun i => rowSize L i - (r.length - 1) - loopBit L i)).foldl min
          (n - r.length) := by
      apply le_fold_min
      · simpa [hlen] using card_externalSet_le_complement L r.toFinset
      · intro x hx
        obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
        have h := card_externalSet_le_row hL hmL (i := i) (by simpa [hR] using hi)
        simpa [hR, hlen] using h
    have he : (loopSet L r.toFinset).card = (r.map (loopBit L)).sum := by
      rw [← List.sum_toFinset _ hr]
      rw [card_eq_sum_ones, loopSet, sum_filter]
      apply sum_congr rfl
      intro i _
      simp [loopBit]
    have hbound := card_repeated_fiber_le_sum (d := d) L hL r.toFinset _ hc
    rw [hlen, he] at hbound
    have hguard : ((r.map (rowSize L)).zip (r.map (loopBit L))).all
        (fun p => decide (r.length - 1 + p.2 ≤ p.1)) = true := by
      simp only [List.zip_map', List.all_map, List.all_eq_true, Function.comp_apply,
        decide_eq_true_eq]
      exact hvalid
    have hloop : T.card ≤ generalLoopCapacity n d (r.map (rowSize L))
        (r.map (loopBit L)) := by
      unfold generalLoopCapacity
      simp only [List.length_map]
      rw [hguard]
      simpa only [↓reduceIte, List.zip_map', List.map_map, Function.comp_def,
        ← List.sum_toFinset _ List.nodup_range, List.toFinset_range] using hbound
    apply hloop.trans
    apply mem_le_fold_max
    apply List.mem_map.mpr
    refine ⟨r.map (loopBit L), ?_, rfl⟩
    simpa only [List.length_map] using map_loopBit_mem L r
  · have he : T = ∅ := not_nonempty_iff_eq_empty.mp hT
    change T.card ≤ _
    simp [he]

theorem card_monomials_with_repeated_and_triple_le {n d : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L) (r : List (Fin n)) (hr : r.Nodup)
    (E : Finset (Fin n)) (hER : E ⊆ r.toFinset) :
    ((survivors (fullLayer n d) L).filter
      (fun m => repeatedSet m = r.toFinset ∧ tripleSet m = E)).card ≤
      generalLoopCapacity n d (r.map (rowSize L))
        (r.map (fun i => if i ∈ E then 1 else 0)) := by
  let T := (survivors (fullLayer n d) L).filter
    (fun m => repeatedSet m = r.toFinset ∧ tripleSet m = E)
  let bits : Fin n → ℕ := fun i => if i ∈ E then 1 else 0
  let c := (r.map (fun i => rowSize L i - (r.length - 1) - bits i)).foldl min
    (n - r.length)
  have hlen : r.toFinset.card = r.length := List.toFinset_card_of_nodup hr
  by_cases hT : T.Nonempty
  · obtain ⟨m₀, hm₀⟩ := hT
    obtain ⟨hs₀, hR₀, hE₀⟩ := mem_filter.mp hm₀
    have hm₀L := (mem_filter.mp hs₀).2
    have hvalid : ∀ i ∈ r, r.length - 1 + bits i ≤ rowSize L i := by
      intro i hi
      have hiR : i ∈ repeatedSet m₀ := by simpa [hR₀] using hi
      have hv := row_validity hL hm₀L hiR
      have hb : bits i ≤ loopBit L i := by
        by_cases hiE : i ∈ E
        · have ht : i ∈ tripleSet m₀ := by simpa [hE₀] using hiE
          simp [bits, hiE, loopBit, triple_hasLoop hL hm₀L ht]
        · simp [bits, hiE]
      rw [hR₀, hlen] at hv
      omega
    have hc : (externalSet L r.toFinset).card ≤ c := by
      apply le_fold_min
      · simpa [hlen] using card_externalSet_le_complement L r.toFinset
      · intro x hx
        obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
        have hiR : i ∈ repeatedSet m₀ := by simpa [hR₀] using hi
        simpa [hR₀, hE₀, hlen, bits] using card_externalSet_le_triple_row hL hm₀L hiR
    have he : E.card = (r.map bits).sum := by
      rw [← List.sum_toFinset _ hr]
      have hfilter : r.toFinset.filter (fun i => i ∈ E) = E := filter_mem_eq_inter.trans
        (inter_eq_right.mpr hER)
      rw [← hfilter, card_eq_sum_ones, sum_filter]
    have hmap : (T : Set (Monomial n)).MapsTo (fun m => (singleSet m).card)
        (range (min c (d - 2 * r.length) + 1)) := by
      intro m hm
      obtain ⟨hm, hR, _⟩ := mem_filter.mp hm
      obtain ⟨hd, hmL⟩ := mem_filter.mp hm
      have hs := card_le_card (singleSet_subset_externalSet hL hmL)
      rw [hR] at hs
      have hg := degree_decomposition m
      rw [mem_fullLayer.mp hd, hR, hlen] at hg
      apply mem_range.mpr
      change (singleSet m).card < min c (d - 2 * r.length) + 1
      omega
    have hbound : T.card ≤ ∑ v ∈ range (min c (d - 2 * r.length) + 1),
        Nat.choose c v * allocations (d - 2 * r.length - v) E.card := by
      rw [card_eq_sum_card_fiberwise hmap]
      apply sum_le_sum
      intro v _
      have hinj : (T.filter (fun m => (singleSet m).card = v)).card ≤
          (((externalSet L r.toFinset).powersetCard v).product
            (E.finsuppAntidiag (d - 2 * r.length - v))).card := by
        apply card_le_card_of_injOn (fun m => (singleSet m, extraVector m))
        · intro m hm
          obtain ⟨hm, hv⟩ := mem_filter.mp hm
          obtain ⟨hm, hR, hE⟩ := mem_filter.mp hm
          obtain ⟨hd, hmL⟩ := mem_filter.mp hm
          have hsupp : (extraVector m).support ⊆ E := by
            intro i hi
            have hne := Finsupp.mem_support_iff.mp hi
            have ht : i ∈ tripleSet m := by
              simp only [extraVector_apply] at hne
              exact mem_filter.mpr ⟨mem_univ _, by omega⟩
            simpa [hE] using ht
          apply mem_product.mpr
          refine ⟨mem_powersetCard.mpr ⟨?_, hv⟩, mem_finsuppAntidiag.mpr ⟨?_, hsupp⟩⟩
          · simpa [hR] using singleSet_subset_externalSet hL hmL
          · rw [sum_extraVector m E hsupp]
            have hg := degree_decomposition m
            rw [mem_fullLayer.mp hd, hR, hlen, hv] at hg
            omega
        · intro m hm u hu hpair
          have hmR := (mem_filter.mp (mem_filter.mp hm).1).2.1
          have huR := (mem_filter.mp (mem_filter.mp hu).1).2.1
          exact eq_of_repeated_single_extra_eq (hmR.trans huR.symm)
            (congrArg Prod.fst hpair) (congrArg Prod.snd hpair)
      rw [Finset.product_eq_sprod, Finset.card_product, card_powersetCard, card_extra_allocations] at hinj
      exact hinj.trans (Nat.mul_le_mul_right _ (Nat.choose_le_choose v hc))
    rw [he] at hbound
    have hguard : ((r.map (rowSize L)).zip (r.map bits)).all
        (fun p => decide (r.length - 1 + p.2 ≤ p.1)) = true := by
      simp only [List.zip_map', List.all_map, List.all_eq_true, Function.comp_apply,
        decide_eq_true_eq]
      exact hvalid
    change T.card ≤ generalLoopCapacity n d (r.map (rowSize L)) (r.map bits)
    unfold generalLoopCapacity
    simp only [List.length_map]
    rw [hguard]
    simpa only [↓reduceIte, List.zip_map', List.map_map, Function.comp_def,
      ← List.sum_toFinset _ List.nodup_range, List.toFinset_range] using hbound
  · have he : T = ∅ := not_nonempty_iff_eq_empty.mp hT
    change T.card ≤ _
    simp [he]
/-- Canonical labelled list of repeated coordinates. -/
noncomputable def repeatedList {n : ℕ} (L : Set (Monomial n)) (m : Monomial n) : List (Fin n) :=
  (rowOrder L).filter fun i => decide (2 ≤ m i)
private theorem repeatedList_toFinset {n : ℕ} (L : Set (Monomial n)) (m : Monomial n) :
    (repeatedList L m).toFinset = repeatedSet m := by
  ext i
  simp [repeatedList, repeatedSet]

/-- Universal Formula (4) upper bound for the nonsquarefree survivors of
any monomial ideal, in any number of variables and in every degree. -/
theorem card_nonSquarefree_survivors_le_generalProfileCapacity
    {n d : ℕ} (L : Set (Monomial n)) (hL : UpperClosed L) :
    ((survivors (fullLayer n d) L).filter (fun m => ∃ i, 2 ≤ m i)).card ≤
      generalProfileCapacity n d (rowProfile L) := by
  let labels := (rowOrder L).sublists.filter
    fun r => !r.isEmpty && decide (2 * r.length ≤ d)
  have hnodup : labels.Nodup := (rowOrder_nodup L).sublists.filter _
  let T := (survivors (fullLayer n d) L).filter (fun m => ∃ i, 2 ≤ m i)
  have hmap : (T : Set (Monomial n)).MapsTo (repeatedList L) labels.toFinset := by
    intro m hm
    obtain ⟨hm, i, hi⟩ := mem_filter.mp hm
    have hdeg := mem_fullLayer.mp (mem_filter.mp hm).1
    have hne : repeatedList L m ≠ [] := by
      have hmem : i ∈ repeatedList L m := by simp [repeatedList, hi]
      intro he
      simp [he] at hmem
    have hr : (repeatedList L m).Nodup := (rowOrder_nodup L).filter _
    have hlen : (repeatedList L m).length = (repeatedSet m).card := by
      rw [← repeatedList_toFinset L, List.toFinset_card_of_nodup hr]
    have hbound := two_mul_card_repeated_le_degree m
    apply List.mem_toFinset.mpr
    apply List.mem_filter.mpr
    refine ⟨List.mem_sublists.mpr List.filter_sublist, ?_⟩
    simp only [Bool.and_eq_true, Bool.not_eq_true', List.isEmpty_eq_false_iff,
      decide_eq_true_eq]
    exact ⟨hne, by omega⟩
  change T.card ≤ _
  rw [card_eq_sum_card_fiberwise hmap]
  calc
    _ ≤ ∑ r ∈ labels.toFinset, generalRepeatedCapacity n d (r.map (rowSize L)) := by
      apply sum_le_sum
      intro r hr
      have hsub := List.mem_sublists.mp (List.mem_filter.mp (List.mem_toFinset.mp hr)).1
      have hrn := (rowOrder_nodup L).sublist hsub
      apply le_trans (card_le_card ?_) (card_monomials_with_repeated_le L hL r hrn)
      intro m hm
      obtain ⟨hm, he⟩ := mem_filter.mp hm
      obtain ⟨hm, _⟩ := mem_filter.mp hm
      apply mem_filter.mpr
      refine ⟨hm, ?_⟩
      rw [← repeatedList_toFinset L, he]
    _ = generalProfileCapacity n d (rowProfile L) := by
      rw [List.sum_toFinset _ hnodup]
      simp only [generalProfileCapacity, rowProfile,
        List.sublists_map, List.filter_map, List.map_map, Function.comp_def,
        List.length_map, List.isEmpty_map]
      rfl
theorem card_nonSquarefree_survivors_le_profileCapacity_nine
    {d : ℕ} (L : Set (Monomial 9)) (hL : UpperClosed L) :
    ((survivors (fullLayer 9 d) L).filter (fun m => ∃ i, 2 ≤ m i)).card ≤
      SexticNineGe94.profileCapacity d (rowProfile L) := by
  rw [← generalProfileCapacity_nine]
  exact card_nonSquarefree_survivors_le_generalProfileCapacity L hL
theorem card_nonSquarefree_survivors_le_profileCapacity_ten
    {d : ℕ} (L : Set (Monomial 10)) (hL : UpperClosed L) :
    ((survivors (fullLayer 10 d) L).filter (fun m => ∃ i, 2 ≤ m i)).card ≤
      SexticTenGe129.profileCapacityTen d (rowProfile L) := by
  rw [← generalProfileCapacity_ten]
  exact card_nonSquarefree_survivors_le_generalProfileCapacity L hL

end WaringEsymm4.FormulaFourProfileCapacity
