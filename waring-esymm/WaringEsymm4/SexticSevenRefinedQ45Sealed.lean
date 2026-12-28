module

public import WaringEsymm4.SexticSevenRefinedQ45Growth

/-!
Structural bounds and the sorted quartic profile for the refined growth table.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenRefinedQ45Sealed

open Finset QModule FormulaFourProfileCapacity
open SexticSevenPinchUnconditional SexticSevenRefinedQ45Growth
open SexticSevenGrowthBounds BorderApolarity

private theorem unique_repeat_degree {m : Monomial 7} {i : Fin 7}
    (hr : repeatedSet m = {i}) :
    degree m = m i + (singleSet m).card := by
  classical
  have hi : 2 ≤ m i := by
    have h : i ∈ repeatedSet m := by rw [hr]; simp
    exact (mem_filter.mp h).2
  have he (j : Fin 7) :
      m j = (if j = i then m i else 0) + if j ∈ singleSet m then 1 else 0 := by
    have hj : 2 ≤ m j ↔ j = i := by
      have h := Finset.ext_iff.mp hr j
      simpa [repeatedSet] using h
    by_cases hji : j = i
    · subst j
      simp [singleSet, show m i ≠ 1 by omega]
    · have hsmall : m j < 2 := by omega
      simp only [hji, ite_false, zero_add, singleSet, mem_filter, mem_univ, true_and]
      split_ifs <;> omega
  calc
    degree m = ∑ j, ((if j = i then m i else 0) +
        if j ∈ singleSet m then 1 else 0) := sum_congr rfl (fun j _ => he j)
    _ = m i + (singleSet m).card := by simp [sum_add_distrib]

private theorem unique_repeat_injective {m u : Monomial 7} {i : Fin 7}
    (hm : repeatedSet m = {i}) (hu : repeatedSet u = {i})
    (hd : degree m = degree u) (hs : singleSet m = singleSet u) : m = u := by
  have hmi := unique_repeat_degree hm
  have hui := unique_repeat_degree hu
  have hc := congrArg Finset.card hs
  funext j
  by_cases hj : j = i
  · subst j
    omega
  · have hmj : ¬ 2 ≤ m j := by
      intro h
      have hmem : j ∈ repeatedSet m := mem_filter.mpr ⟨mem_univ _, h⟩
      rw [hm, mem_singleton] at hmem
      exact hj hmem
    have huj : ¬ 2 ≤ u j := by
      intro h
      have hmem : j ∈ repeatedSet u := mem_filter.mpr ⟨mem_univ _, h⟩
      rw [hu, mem_singleton] at hmem
      exact hj hmem
    have he := Finset.ext_iff.mp hs j
    simp only [singleSet, mem_filter, mem_univ, true_and] at he
    omega

private def rowSupports (i : Fin 7) : Finset (Finset (Fin 7)) :=
  ((univ.erase i).powerset).filter (fun s => s.card ≤ 2)

private theorem rowSupports_card (i : Fin 7) : (rowSupports i).card = 22 := by
  fin_cases i <;> decide +kernel

/-- A quartic with one repeated variable is determined by its singletons. -/
theorem quarticRow_card_le (L : Set (Monomial 7)) (i : Fin 7) :
    (quarticRow L i).card ≤ 22 := by
  classical
  rw [← rowSupports_card i]
  apply card_le_card_of_injOn singleSet
  · intro m hm
    obtain ⟨hm, hr⟩ := mem_filter.mp hm
    have hd := (mem_layer.mp (mem_filter.mp hm).1).1
    have hi : 2 ≤ m i := by
      have h : i ∈ repeatedSet m := by rw [hr]; simp
      exact (mem_filter.mp h).2
    have he := unique_repeat_degree hr
    apply mem_filter.mpr
    refine ⟨mem_powerset.mpr ?_, by omega⟩
    intro j hj
    have hj1 := (mem_filter.mp hj).2
    exact mem_erase.mpr ⟨by intro h; subst j; omega, mem_univ _⟩
  · intro m hm u hu hs
    obtain ⟨hm, hrm⟩ := mem_filter.mp hm
    obtain ⟨hu, hru⟩ := mem_filter.mp hu
    have hmd := (mem_layer.mp (mem_filter.mp hm).1).1
    have hud := (mem_layer.mp (mem_filter.mp hu).1).1
    exact unique_repeat_injective hrm hru (hmd.trans hud.symm) hs

/-- A surviving double square is fixed by its two repeated variables. -/
theorem quarticPairs_card_le (L : Set (Monomial 7)) :
    (quarticPairs L).card ≤ 21 := by
  classical
  have hb : (quarticPairs L).card ≤
      ((univ : Finset (Fin 7)).powersetCard 2).card := by
    apply card_le_card_of_injOn repeatedSet
    · intro m hm
      exact mem_powersetCard.mpr ⟨subset_univ _, (mem_filter.mp hm).2⟩
    · intro m hm u hu he
      obtain ⟨hm, hcm⟩ := mem_filter.mp hm
      obtain ⟨hu, hcu⟩ := mem_filter.mp hu
      have hmd := (mem_layer.mp (mem_filter.mp hm).1).1
      have hud := (mem_layer.mp (mem_filter.mp hu).1).1
      have hem : squareOn (repeatedSet m) = m :=
        eq_of_le_of_degree_eq (squareOn_repeatedSet_le m)
          (by rw [degree_squareOn, hcm, hmd])
      have heu : squareOn (repeatedSet u) = u :=
        eq_of_le_of_degree_eq (squareOn_repeatedSet_le u)
          (by rw [degree_squareOn, hcu, hud])
      rw [← hem, ← heu, he]
  norm_num at hb
  exact hb

/-- The actual quartic row sizes, before sorting. -/
noncomputable def quarticSizes (L : Set (Monomial 7)) : List ℕ :=
  (List.finRange 7).map (fun i => (quarticRow L i).card)

/-- Sorting retains all seven rows, including empty rows. -/
noncomputable def quarticProfile (L : Set (Monomial 7)) : List ℕ :=
  (quarticSizes L).mergeSort (fun a b => decide (a ≥ b))

theorem quarticProfile_perm (L : Set (Monomial 7)) :
    (quarticProfile L).Perm (quarticSizes L) :=
  List.mergeSort_perm _ _

theorem quarticProfile_length (L : Set (Monomial 7)) :
    (quarticProfile L).length = 7 := by
  simp [quarticProfile, quarticSizes]

theorem quarticProfile_sorted (L : Set (Monomial 7)) :
    (quarticProfile L).Pairwise (· ≥ ·) := by
  have h := List.pairwise_mergeSort
    (le := fun a b : ℕ => decide (a ≥ b))
    (by intro a b c hab hbc; simp only [decide_eq_true_eq] at *; omega)
    (by intro a b; simp only [Bool.or_eq_true, decide_eq_true_eq]; omega)
    (quarticSizes L)
  simpa only [quarticProfile, decide_eq_true_eq] using h

theorem quarticProfile_top (L : Set (Monomial 7)) :
    ∀ x ∈ quarticProfile L, x ≤ 22 := by
  intro x hx
  have hx' := (quarticProfile_perm L).mem_iff.mp hx
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx'
  exact quarticRow_card_le L i

theorem quarticProfile_sum (L : Set (Monomial 7)) :
    (quarticProfile L).sum = ∑ i, (quarticRow L i).card := by
  rw [(quarticProfile_perm L).sum_eq]
  simp only [quarticSizes, ← List.ofFn_eq_map, List.sum_ofFn]

theorem quarticProfile_mass (L : Set (Monomial 7)) :
    (quarticPairs L).card + (quarticProfile L).sum =
      (survivors (layer 7 4) L).card := by
  rw [quarticProfile_sum]
  exact quartic_mass_partition L

/-- The numerical certificate applies to the actual sorted quartic profile. -/
theorem quarticProfile_upper_le_table (L : Set (Monomial 7))
    (hhi : (survivors (layer 7 4) L).card ≤ 24) :
    profileUpper (quarticPairs L).card (quarticProfile L) ≤
      SexticSevenFullRowPinchCore.q45Max7 (survivors (layer 7 4) L).card := by
  exact profile_upper_le_table _ _ _ hhi (quarticPairs_card_le L)
    (quarticProfile_mass L) (quarticProfile_length L) (quarticProfile_top L)
    (quarticProfile_sorted L)

def pairSource (i j k : Fin 7) : Monomial 7 :=
  fun x => (if x = i then 2 else 0) + (if x = j then 2 else 0) +
    if x = k then 1 else 0

private def pairTarget (i j k : Fin 7) : Monomial 7 :=
  let drop := if k = i then j else if k = j then i else
    if k < i ∨ j < k then j else i
  fun x => pairSource i j k x - if x = drop then 1 else 0

private theorem pairTarget_properties (i j : Fin 7) : ∀ k : Fin 7, i < j →
    degree (pairTarget i j k) = 4 ∧
    (repeatedSet (pairTarget i j k)).card = 1 ∧
    (singleSet (pairTarget i j k)).Nonempty ∧
    pairTarget i j k ≤ pairSource i j k := by
  fin_cases i <;> fin_cases j <;> decide +kernel

private def pairDecoder (m : Monomial 7) : Monomial 7 :=
  let r := ((List.finRange 7).filter (fun x => decide (2 ≤ m x))).head?.getD 0
  let s := (List.finRange 7).filter (fun x => decide (m x = 1))
  let lo := s.head?.getD 0
  let hi := s.getLast?.getD 0
  let drop := if s.length = 1 ∨ r < lo ∨ hi < r then lo else hi
  fun x => m x + if x = drop then 1 else 0

private theorem pairTarget_decode (i j : Fin 7) : ∀ k : Fin 7, i < j →
    pairDecoder (pairTarget i j k) = pairSource i j k := by
  fin_cases i <;> fin_cases j <;> decide +kernel

private theorem degree_one_representation (r : Monomial 7) (hd : degree r = 1) :
    ∃ k : Fin 7, r = fun x => if x = k then 1 else 0 := by
  classical
  have hs : 0 < ∑ x, r x := by change 0 < degree r; omega
  obtain ⟨k, _, hk⟩ := sum_pos_iff.mp hs
  have he := sum_erase_add (univ : Finset (Fin 7)) r (mem_univ k)
  change _ + r k = degree r at he
  have hk1 : r k = 1 := by omega
  have hz : ∑ x ∈ (univ : Finset (Fin 7)).erase k, r x = 0 := by
    omega
  refine ⟨k, ?_⟩
  funext x
  by_cases hx : x = k
  · subst x
    simp [hk1]
  · have hb := single_le_sum (f := r) (fun y _ => Nat.zero_le (r y))
      (mem_erase.mpr ⟨hx, mem_univ x⟩)
    rw [hz] at hb
    simp [hx, Nat.eq_zero_of_le_zero hb]

/-- The 147 double-repeat quintic shapes have an ordered pair and one extra unit. -/
theorem quinticPairs_representation (L : Set (Monomial 7))
    {m : Monomial 7} (hm : m ∈ quinticPairs L) :
    ∃ i j k : Fin 7, i < j ∧ m = pairSource i j k := by
  classical
  obtain ⟨hm, hc⟩ := mem_filter.mp hm
  have hd := (mem_layer.mp (mem_filter.mp hm).1).1
  obtain ⟨i, j, hij, hr⟩ := card_eq_two.mp hc
  have hle := squareOn_repeatedSet_le m
  let r : Monomial 7 := fun x => m x - squareOn (repeatedSet m) x
  have hrd : degree r = 1 := by
    unfold degree r
    rw [sum_tsub_distrib _ (fun x _ => hle x)]
    change degree m - degree (squareOn (repeatedSet m)) = 1
    rw [hd, degree_squareOn, hc]
  obtain ⟨k, hk⟩ := degree_one_representation r hrd
  have he : m = pairSource i j k := by
    funext x
    have hx := congrFun hk x
    have hl := hle x
    simp only [r] at hx
    rw [hr] at hx hl
    simp only [squareOn, mem_insert, mem_singleton] at hx hl
    simp only [pairSource]
    split_ifs at * <;> omega
  rcases lt_or_gt_of_ne hij with h | h
  · exact ⟨i, j, k, h, he⟩
  · refine ⟨j, i, k, h, he.trans ?_⟩
    funext x
    simp only [pairSource, Nat.add_comm]

/-- Quartic survivors with one repeated variable and a nonempty single support. -/
noncomputable def nonpureQuartics (L : Set (Monomial 7)) : Finset (Monomial 7) := by
  classical
  exact (survivors (layer 7 4) L).filter fun m =>
    (repeatedSet m).card = 1 ∧ (singleSet m).Nonempty

/-- Cyclic assignment on each triple gives the global incidence inequality. -/
private theorem pairLabel_exists (L : Set (Monomial 7)) (m : quinticPairs L) :
    ∃ p : Fin 7 × Fin 7 × Fin 7,
      p.1 < p.2.1 ∧ (m : Monomial 7) = pairSource p.1 p.2.1 p.2.2 := by
  obtain ⟨i, j, k, hij, he⟩ := quinticPairs_representation L m.property
  exact ⟨(i, j, k), hij, he⟩

private noncomputable def pairLabel (L : Set (Monomial 7)) (m : quinticPairs L) :
    Fin 7 × Fin 7 × Fin 7 := Classical.choose (pairLabel_exists L m)

private theorem pairLabel_spec (L : Set (Monomial 7)) (m : quinticPairs L) :
    (pairLabel L m).1 < (pairLabel L m).2.1 ∧
      (m : Monomial 7) = pairSource (pairLabel L m).1 (pairLabel L m).2.1
        (pairLabel L m).2.2 := Classical.choose_spec (pairLabel_exists L m)

set_option maxHeartbeats 600000 in
theorem quinticPairs_card_le_nonpure (L : Set (Monomial 7)) (hL : UpperClosed L) :
    (quinticPairs L).card ≤ (nonpureQuartics L).card := by
  classical
  let i (m : quinticPairs L) := (pairLabel L m).1
  let j (m : quinticPairs L) := (pairLabel L m).2.1
  let k (m : quinticPairs L) := (pairLabel L m).2.2
  have hij (m : quinticPairs L) : i m < j m := (pairLabel_spec L m).1
  have he (m : quinticPairs L) : (m : Monomial 7) = pairSource (i m) (j m) (k m) :=
    (pairLabel_spec L m).2
  let f : quinticPairs L → nonpureQuartics L := fun m =>
    ⟨pairTarget (i m) (j m) (k m), by
      obtain ⟨hd, hr, hs, hle⟩ := pairTarget_properties (i m) (j m) (k m) (hij m)
      obtain ⟨r, hmem⟩ := card_pos.mp (show 0 < (repeatedSet
        (pairTarget (i m) (j m) (k m))).card by omega)
      apply mem_filter.mpr
      refine ⟨quartic_divisor_survives L hL
        (mem_layer.mpr ⟨hd, r, (mem_filter.mp hmem).2⟩)
        (mem_filter.mp m.property).1 ?_, hr, hs⟩
      exact (he m).symm ▸ hle⟩
  apply card_le_card_of_injective (s := quinticPairs L) (t := nonpureQuartics L) (f := f)
  intro m u h
  have ht : pairTarget (i m) (j m) (k m) = pairTarget (i u) (j u) (k u) :=
    congrArg Subtype.val h
  have hd := congrArg pairDecoder ht
  rw [pairTarget_decode _ _ _ (hij m), pairTarget_decode _ _ _ (hij u)] at hd
  exact Subtype.ext ((he m).trans (hd.trans (he u).symm))

/-- The non-pure quartics partition into the seven actual rows. -/
theorem nonpureQuartics_card (L : Set (Monomial 7)) :
    (nonpureQuartics L).card =
      ∑ i, ((quarticRow L i).filter fun m => (singleSet m).Nonempty).card := by
  classical
  have hp := repeated_mass_partition (nonpureQuartics L)
    (fun m hm => Or.inl (mem_filter.mp hm).2.1)
  have hz : ((nonpureQuartics L).filter
      (fun m => (repeatedSet m).card = 2)) = ∅ := by
    apply filter_eq_empty_iff.mpr
    intro m hm
    have hc := (mem_filter.mp hm).2.1
    omega
  rw [hz, card_empty, zero_add] at hp
  rw [← hp]
  apply sum_congr rfl
  intro i _
  apply congrArg Finset.card
  ext m
  simp only [nonpureQuartics, quarticRow, mem_filter]
  constructor
  · rintro ⟨⟨hm, _, hs⟩, hr⟩
    exact ⟨⟨hm, hr⟩, hs⟩
  · rintro ⟨⟨hm, hr⟩, hs⟩
    exact ⟨⟨hm, by rw [hr]; simp, hs⟩, hr⟩

/-- Pure powers are the complement of the incidence budget within each row. -/
noncomputable def quarticPureCount (L : Set (Monomial 7)) (i : Fin 7) : ℕ := by
  classical
  exact ((quarticRow L i).filter fun m => ¬ (singleSet m).Nonempty).card

theorem quartic_nonpure_card (L : Set (Monomial 7)) (i : Fin 7) :
    ((quarticRow L i).filter fun m => (singleSet m).Nonempty).card =
      (quarticRow L i).card - quarticPureCount L i := by
  classical
  have h := (quarticRow L i).card_filter_add_card_filter_not
    (fun m => (singleSet m).Nonempty)
  exact Nat.eq_sub_of_add_eq h

theorem quinticPairs_incidence_budget (L : Set (Monomial 7)) (hL : UpperClosed L) :
    (quinticPairs L).card ≤ ∑ i, ((quarticRow L i).card - quarticPureCount L i) := by
  have h := quinticPairs_card_le_nonpure L hL
  simpa only [nonpureQuartics_card, quartic_nonpure_card] using h

theorem quarticPureCount_le_one (L : Set (Monomial 7)) (i : Fin 7) :
    quarticPureCount L i ≤ 1 := by
  classical
  apply card_le_one.mpr
  intro m hm u hu
  obtain ⟨hm, hsm⟩ := mem_filter.mp hm
  obtain ⟨hu, hsu⟩ := mem_filter.mp hu
  obtain ⟨hm, hrm⟩ := mem_filter.mp hm
  obtain ⟨hu, hru⟩ := mem_filter.mp hu
  have hmd := (mem_layer.mp (mem_filter.mp hm).1).1
  have hud := (mem_layer.mp (mem_filter.mp hu).1).1
  exact unique_repeat_injective hrm hru (hmd.trans hud.symm)
    ((not_nonempty_iff_eq_empty.mp hsm).trans (not_nonempty_iff_eq_empty.mp hsu).symm)

theorem quarticPureCount_le_row (L : Set (Monomial 7)) (i : Fin 7) :
    quarticPureCount L i ≤ (quarticRow L i).card := by
  classical
  exact card_le_card (filter_subset _ _)

theorem quarticProfile_map_sum (L : Set (Monomial 7)) (g : ℕ → ℕ) :
    ((quarticProfile L).map g).sum = ∑ i, g (quarticRow L i).card := by
  rw [((quarticProfile_perm L).map g).sum_eq]
  change (((List.finRange 7).map (fun i => (quarticRow L i).card)).map g).sum = _
  rw [List.map_map, ← List.ofFn_eq_map, List.sum_ofFn]
  rfl

/-- Assembly of the table bound from the two row estimates and the pair estimate.
The incidence estimate and the sorted-profile hypotheses are discharged here. -/
theorem refined_q45_growth_of_row_and_pair_bounds
    (L : Set (Monomial 7)) (hL : UpperClosed L)
    (hhi : (survivors (layer 7 4) L).card ≤ 24)
    (hrow : ∀ i, (quinticRow L i).card ≤ f7 (quarticRow L i).card)
    (hminus : ∀ i, (quinticRow L i).card ≤
      f7Minus (quarticRow L i).card + quarticPureCount L i)
    (hpair : (quinticPairs L).card ≤
      pairBudget (quarticPairs L).card (quarticProfile L)) :
    (survivors (layer 7 5) L).card ≤
      SexticSevenFullRowPinchCore.q45Max7 (survivors (layer 7 4) L).card := by
  apply le_trans ?_ (quarticProfile_upper_le_table L hhi)
  have hm := quintic_mass_partition L
  unfold profileUpper
  apply le_min
  · rw [quarticProfile_map_sum]
    have hs := sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin 7))) => hrow i)
    omega
  · rw [quarticProfile_map_sum, quarticProfile_sum]
    have hs := sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin 7))) => hminus i)
    rw [sum_add_distrib] at hs
    have hi := quinticPairs_incidence_budget L hL
    have hp : (∑ i, ((quarticRow L i).card - quarticPureCount L i)) +
        (∑ i, quarticPureCount L i) = ∑ i, (quarticRow L i).card := by
      rw [← sum_add_distrib]
      exact sum_congr rfl (fun i _ => Nat.sub_add_cancel (quarticPureCount_le_row L i))
    omega


end WaringEsymm4.SexticSevenRefinedQ45Sealed
