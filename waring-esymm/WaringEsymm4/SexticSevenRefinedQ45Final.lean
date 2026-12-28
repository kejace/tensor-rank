module

public import WaringEsymm4.SexticSevenRefinedQ45Theorem

@[expose] public section
namespace WaringEsymm4.SexticSevenRefinedQ45Final
open Finset QModule FormulaFourProfileCapacity BorderApolarity
open SexticSevenPinchUnconditional SexticSevenRefinedQ45Growth
open SexticSevenRefinedQ45Sealed SexticSevenRefinedQ45Theorem SexticSevenGrowthBounds SexticSevenGe46Theorem
private def shape (d : ℕ) (i : Fin 7) (s : Finset (Fin 6)) : Monomial 7 :=
  i.insertNth (d - s.card) (fun u => if u ∈ s then 1 else 0)
private theorem representation {m : Monomial 7} {i : Fin 7} {d : ℕ}
    (hd : degree m = d) (hr : repeatedSet m = {i}) :
    ∃ s : Finset (Fin 6), s.card + 2 ≤ d ∧ m = shape d i s := by
  classical
  let s := univ.filter fun u : Fin 6 => m (i.succAbove u) = 1
  have hi : 2 ≤ m i := by
    have : i ∈ repeatedSet m := by rw [hr]; simp
    exact (mem_filter.mp this).2
  have hsmall (u : Fin 6) : m (i.succAbove u) < 2 := by
    by_contra h
    have : i.succAbove u ∈ repeatedSet m := mem_filter.mpr ⟨mem_univ _, by omega⟩
    rw [hr, mem_singleton] at this
    exact Fin.succAbove_ne i u this
  have he (u : Fin 6) : m (i.succAbove u) = if u ∈ s then 1 else 0 := by
    simp only [s, mem_filter, mem_univ, true_and]
    have := hsmall u; split_ifs <;> omega
  have hs : d = s.card + m i := by
    rw [← hd, degree, Fin.sum_univ_succAbove m i]; simp_rw [he]; simp [Nat.add_comm]
  refine ⟨s, by omega, Fin.eq_insertNth_iff.mpr ⟨by omega, ?_⟩⟩
  exact funext he
private theorem shape_properties (i : Fin 7) : ∀ d : Fin 2, ∀ s : Finset (Fin 6), s.card ≤ d.val + 2 →
      degree (shape (d.val + 4) i s) = d.val + 4 ∧ repeatedSet (shape (d.val + 4) i s) = {i} := by
  fin_cases i <;> decide +kernel
private theorem shape_injective (d : ℕ) (i : Fin 7) : Function.Injective (shape d i) := by
  classical
  intro s t h; ext u
  have he := congrFun h (i.succAbove u)
  simp only [shape, Fin.insertNth_apply_succAbove] at he
  split_ifs at he <;> simp_all
private theorem shape_le (i : Fin 7) {s t : Finset (Fin 6)}
    (hst : t ⊆ s) (hc : s.card ≤ t.card + 1) : shape 4 i t ≤ shape 5 i s := by
  classical
  apply Fin.insertNth_le_iff.mpr; constructor
  · simp only [shape, Fin.insertNth_apply_same]
    omega
  · intro u
    simp only [shape, Fin.insertNth_apply_succAbove]
    split_ifs with ht hs
    · rfl
    · exact False.elim (hs (hst ht))
    · omega
    · rfl
private noncomputable def supports (L : Set (Monomial 7)) (d : ℕ) (i : Fin 7) : Finset (Finset (Fin 6)) := by
  classical
  exact univ.filter fun s => s.card + 2 ≤ d ∧ shape d i s ∉ L
private theorem supports_image (L : Set (Monomial 7)) (i : Fin 7) (d : Fin 2) :
    (supports L (d.val + 4) i).image (shape (d.val + 4) i) =
      (survivors (layer 7 (d.val + 4)) L).filter (fun m => repeatedSet m = {i}) := by
  classical
  ext m; constructor
  · intro hm; obtain ⟨s, hs, rfl⟩ := mem_image.mp hm
    obtain ⟨_, hc, hL⟩ := mem_filter.mp hs
    have hp := shape_properties i d s (by omega)
    exact mem_filter.mpr ⟨mem_filter.mpr ⟨mem_layer.mpr ⟨hp.1, i, by
      have hi : i ∈ repeatedSet (shape (d.val + 4) i s) := by rw [hp.2]; simp
      exact (mem_filter.mp hi).2⟩, hL⟩, hp.2⟩
  · intro hm; obtain ⟨hm, hr⟩ := mem_filter.mp hm
    obtain ⟨hm, hL⟩ := mem_filter.mp hm
    obtain ⟨s, hc, rfl⟩ := representation (mem_layer.mp hm).1 hr
    exact mem_image.mpr ⟨s, mem_filter.mpr ⟨mem_univ _, hc, hL⟩, rfl⟩
private theorem supports_down (L : Set (Monomial 7)) (hL : UpperClosed L)
    (i : Fin 7) {s t : Finset (Fin 6)} (hs : s ∈ supports L 5 i)
    (ht : t ⊆ s) (hc : s.card ≤ t.card + 1) (htc : t.card ≤ 2) : t ∈ supports L 4 i := by
  classical
  refine mem_filter.mpr ⟨mem_univ _, by omega, ?_⟩
  exact fun h => (mem_filter.mp hs).2.2 (hL h (shape_le i ht hc))
private theorem family_bounds (D T : Finset (Finset (Fin 6)))
    (hD : ∀ s ∈ D, s.card ≤ 2) (hT : ∀ s ∈ T, s.card ≤ 3)
    (hdown : ∀ s ∈ T, ∀ t ⊆ s, s.card ≤ t.card + 1 → t.card ≤ 2 → t ∈ D) : T.card ≤ f7 D.card ∧
      T.card ≤ f7Minus D.card + (if ∅ ∈ D then 1 else 0) := by
  classical
  let A := univ.filter fun u : Fin 6 => {u} ∈ D
  let E := D.filter fun s => s.card = 2
  let p : ℕ := if ∅ ∈ D then 1 else 0
  have hzero : (D.filter fun s => s.card = 0) = if ∅ ∈ D then {∅} else ∅ := by
    ext s; simp only [mem_filter, card_eq_zero]
    split_ifs <;> simp_all; grind
  have hone : (D.filter fun s => s.card = 1) = A.image (fun u => {u}) := by
    ext s; simp only [mem_filter, mem_image, A, mem_univ, true_and]
    constructor
    · rintro ⟨hs, hc⟩; obtain ⟨u, rfl⟩ := card_eq_one.mp hc
      exact ⟨u, hs, rfl⟩
    · rintro ⟨u, hu, rfl⟩
      exact ⟨hu, card_singleton _⟩
  have hmass : D.card = p + A.card + E.card := by
    have hf := card_eq_sum_card_fiberwise (s := D) (t := {0, 1, 2})
      (f := fun s => s.card) (by intro s hs; change s.card ∈ ({0, 1, 2} : Finset ℕ); simp only [mem_insert, mem_singleton]; have := hD s hs; omega)
    rw [hf]
    rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
    rw [hzero, hone, card_image_of_injective _ (fun _ _ h => singleton_injective h)]
    split_ifs with h <;> simp [p, h, E, Nat.add_assoc]
  let C := (if ∅ ∈ D then insert ∅ (A.image (fun u => {u})) else ∅) ∪
    internalEdges A E ∪ triangles E
  have hsub : T ⊆ C := by
    intro s hs; have hc := hT s hs; have hd := hdown s hs
    rcases (show s.card = 0 ∨ s.card = 1 ∨ s.card = 2 ∨ s.card = 3 by omega) with hz | ho | he | ht
    · have : s = ∅ := card_eq_zero.mp hz; subst s
      have hem := hd ∅ (Subset.refl _) (by simp) (by simp)
      simp [C, hem]
    · obtain ⟨u, rfl⟩ := card_eq_one.mp ho
      have hem := hd ∅ (empty_subset _) (by simp) (by simp)
      have hu := hd {u} (Subset.refl _) (by simp) (by simp)
      simp [C, hem, A, hu]
    · apply mem_union.mpr (Or.inl (mem_union.mpr (Or.inr ?_)))
      apply mem_inter.mpr
      refine ⟨mem_filter.mpr ⟨hd s (Subset.refl _) (by omega) (by omega), he⟩,
        mem_powersetCard.mpr ⟨?_, he⟩⟩
      intro u hu
      exact mem_filter.mpr ⟨mem_univ _, hd {u} (singleton_subset_iff.mpr hu)
        (by simp; omega) (by simp)⟩
    · apply mem_union.mpr (Or.inr ?_)
      apply mem_filter.mpr
      refine ⟨mem_powersetCard.mpr ⟨subset_univ _, ht⟩, ?_⟩
      intro t hts; obtain ⟨hsub, htc⟩ := mem_powersetCard.mp hts
      exact mem_filter.mpr ⟨hd t hsub (by omega) (by omega), htc⟩
  have hcard : T.card ≤ p * (1 + A.card) + (internalEdges A E).card +
      (triangles E).card := by
    have h := (card_le_card hsub).trans (card_union_le _ _)
    have h' := card_union_le
      (if ∅ ∈ D then insert ∅ (A.image (fun u => {u})) else ∅) (internalEdges A E)
    have hi := card_insert_le (∅ : Finset (Fin 6)) (A.image (fun u => ({u} : Finset (Fin 6))))
    have him := card_image_le (s := A) (f := fun u => ({u} : Finset (Fin 6)))
    dsimp [p]; split_ifs at * <;> simp_all only [card_empty, zero_mul, one_mul] <;> omega
  obtain ⟨hr, hm⟩ := graph_row_envelopes p (by dsimp [p]; split_ifs <;> omega) A E
    (fun s hs => (mem_filter.mp hs).2)
  rw [← hmass] at hr hm
  exact ⟨hcard.trans hr, hcard.trans hm⟩
private theorem shape_singletons (i : Fin 7) : ∀ s : Finset (Fin 6), s.card ≤ 2 →
      ((singleSet (shape 4 i s)).Nonempty ↔ s.Nonempty) := by
  fin_cases i <;> decide +kernel
private theorem concrete_rows (L : Set (Monomial 7)) (hL : UpperClosed L) (i : Fin 7) :
    (quinticRow L i).card ≤ f7 (quarticRow L i).card ∧
      (quinticRow L i).card ≤ f7Minus (quarticRow L i).card + quarticPureCount L i := by
  classical
  have h4 : (supports L 4 i).card = (quarticRow L i).card := by
    rw [← card_image_of_injective _ (shape_injective 4 i)]; exact congrArg Finset.card (show _ = quarticRow L i from supports_image L i 0)
  have h5 : (supports L 5 i).card = (quinticRow L i).card := by
    rw [← card_image_of_injective _ (shape_injective 5 i)]; exact congrArg Finset.card (show _ = quinticRow L i from supports_image L i 1)
  have hp : quarticPureCount L i = if ∅ ∈ supports L 4 i then 1 else 0 := by
    have hf : ((supports L 4 i).image (shape 4 i)).filter
        (fun m => ¬ (singleSet m).Nonempty) =
        ((supports L 4 i).filter (fun s => s = ∅)).image (shape 4 i) := by
      rw [filter_image]; congr 1; ext s; simp only [mem_filter]
      constructor
      · rintro ⟨hs, hn⟩
        exact ⟨hs, not_nonempty_iff_eq_empty.mp
          (hn ∘ (shape_singletons i s (by have := (mem_filter.mp hs).2.1; omega)).2)⟩
      · rintro ⟨hs, rfl⟩
        exact ⟨hs, by simpa only [shape_singletons i ∅ (by simp)] using Finset.not_nonempty_empty⟩
    have hz : (supports L 4 i).filter (fun s => s = ∅) =
        if ∅ ∈ supports L 4 i then {∅} else ∅ := by
      ext s; split_ifs <;> simp_all; grind
    change (((quarticRow L i).filter _).card) = _
    change (((survivors (layer 7 4) L).filter (fun m => repeatedSet m = {i})).filter
      (fun m => ¬ (singleSet m).Nonempty)).card = _
    have himage : (supports L 4 i).image (shape 4 i) = quarticRow L i := supports_image L i 0
    change ((quarticRow L i).filter (fun m => ¬ (singleSet m).Nonempty)).card = _
    rw [← himage, hf, hz]
    split_ifs <;> simp
  have h := family_bounds (supports L 4 i) (supports L 5 i)
    (fun s hs => by have := (mem_filter.mp hs).2.1; omega)
    (fun s hs => by have := (mem_filter.mp hs).2.1; omega)
    (fun s hs t ht hc htc => supports_down L hL i hs ht hc htc)
  simpa only [h4, h5, ← hp] using h
private def dropTarget (i j k : Fin 7) : Monomial 7 :=
  fun x => pairSource i j k x - if x = j then 1 else 0
private theorem drop_properties (i j : Fin 7) : ∀ k : Fin 7, i ≠ j → k ≠ j →
    degree (dropTarget i j k) = 4 ∧ repeatedSet (dropTarget i j k) = {i} ∧
      dropTarget i j k ≤ pairSource i j k := by
  fin_cases i <;> fin_cases j <;> decide +kernel
private theorem drop_injective (i j : Fin 7) : Function.Injective (dropTarget i j) := by
  revert i j; decide +kernel
private theorem source_swap (i j k : Fin 7) : pairSource i j k = pairSource j i k := by
  funext x; simp only [pairSource, Nat.add_comm]
private theorem fiber_numeric (i j : Fin 7) : ∀ F : Finset (Fin 7), i ≠ j →
    F.card ≤ w7 (F.erase j).card (F.erase i).card := by
  fin_cases i <;> fin_cases j <;> decide +kernel
private theorem weight_mono {a b c d : ℕ} (ha : a ≤ c) (hb : b ≤ d) : w7 a b ≤ w7 c d := by
  unfold w7
  split_ifs <;> omega
private noncomputable def fiber (L : Set (Monomial 7)) (i j : Fin 7) : Finset (Fin 7) := by
  classical
  exact univ.filter fun k => pairSource i j k ∉ L
private theorem fiber_bound (L : Set (Monomial 7)) (hL : UpperClosed L) (i j : Fin 7) (hij : i ≠ j) :
    (fiber L i j).card ≤ w7 (quarticRow L i).card (quarticRow L j).card := by
  classical
  let F := fiber L i j
  have hb (i j : Fin 7) (hij : i ≠ j) :
      ((fiber L i j).erase j).card ≤
        (quarticRow L i).card := by
    apply card_le_card_of_injOn (dropTarget i j)
    · intro k hk; obtain ⟨hkj, hk⟩ := mem_erase.mp hk
      obtain ⟨hd, hr, hle⟩ := drop_properties i j k hij hkj
      apply mem_filter.mpr; refine ⟨?_, hr⟩
      apply mem_filter.mpr; refine ⟨?_, fun h => (mem_filter.mp hk).2 (hL h hle)⟩
      apply mem_layer.mpr; refine ⟨hd, i, ?_⟩
      have : i ∈ repeatedSet (dropTarget i j k) := by rw [hr]; simp
      exact (mem_filter.mp this).2
    · exact fun _ _ _ _ h => drop_injective i j h
  have hi := hb i j hij; have hj := hb j i hij.symm
  simp_rw [fiber, source_swap j i] at hj
  exact (fiber_numeric i j F hij).trans (weight_mono hi hj)
private theorem source_repeats (i j : Fin 7) : ∀ k : Fin 7, i ≠ j → repeatedSet (pairSource i j k) = {i,j} := by
  fin_cases i <;> fin_cases j <;> decide +kernel
private theorem concrete_pairs (L : Set (Monomial 7)) (hL : UpperClosed L) :
    (quinticPairs L).card ≤ pairBudget (quarticPairs L).card (quarticProfile L) := by
  classical
  let P := (univ : Finset (Fin 7 × Fin 7)).filter fun p =>
    p.1 < p.2 ∧ squareOn {p.1, p.2} ∉ L
  have hp (p : Fin 7 × Fin 7) (h : p ∈ P) : p.1 < p.2 := (mem_filter.mp h).2.1
  have hcard : P.card = (quarticPairs L).card := by
    apply card_bij (fun p _ => squareOn {p.1, p.2})
    · intro p h; have hn := (hp p h).ne
      apply mem_filter.mpr; constructor
      · apply mem_filter.mpr
        refine ⟨?_, (mem_filter.mp h).2.2⟩
        apply mem_layer.mpr; constructor
        · simp [degree_squareOn, hn]
        · exact ⟨p.1, by simp [squareOn]⟩
      · simp [repeatedSet_squareOn, hn]
    · intro p hp' q hq' he
      have hs := congrArg repeatedSet he; simp only [repeatedSet_squareOn] at hs
      have ha := hp p hp'
      have hb := hp q hq'
      have h1 : p.1 = q.1 ∨ p.1 = q.2 := by
        have : p.1 ∈ ({q.1, q.2} : Finset (Fin 7)) := hs ▸ (by simp)
        simpa using this
      have h2 : p.2 = q.1 ∨ p.2 = q.2 := by
        have : p.2 ∈ ({q.1, q.2} : Finset (Fin 7)) := hs ▸ (by simp)
        simpa using this
      have : p.1 = q.1 ∧ p.2 = q.2 := by rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> omega
      exact Prod.ext this.1 this.2
    · intro m hm; obtain ⟨hm, hc⟩ := mem_filter.mp hm
      obtain ⟨hm, hnL⟩ := mem_filter.mp hm
      obtain ⟨i, j, hij, hr⟩ := card_eq_two.mp hc
      have he : squareOn (repeatedSet m) = m :=
        eq_of_le_of_degree_eq (squareOn_repeatedSet_le m)
          (by rw [degree_squareOn, hc, (mem_layer.mp hm).1])
      rw [hr] at he
      rcases lt_or_gt_of_ne hij with hij | hij
      · exact ⟨(i,j), mem_filter.mpr ⟨mem_univ _, hij, he ▸ hnL⟩, he⟩
      · have he' : squareOn {j,i} = m := by simpa [pair_comm] using he
        exact ⟨(j,i), mem_filter.mpr ⟨mem_univ _, hij, he' ▸ hnL⟩, he'⟩
  let F := fun p : Fin 7 × Fin 7 => fiber L p.1 p.2
  have hsub : quinticPairs L ⊆ P.biUnion (fun p => (F p).image (pairSource p.1 p.2)) := by
    intro m hm; obtain ⟨i,j,k,hij,rfl⟩ := quinticPairs_representation L hm
    have hq := quintic_pair_has_quartic_pair L hL hm
    have hr := source_repeats i j k hij.ne
    have hnL := (mem_filter.mp (mem_filter.mp hm).1).2
    have hsL := (mem_filter.mp (mem_filter.mp hq).1).2
    rw [hr] at hsL
    exact mem_biUnion.mpr ⟨(i,j), mem_filter.mpr ⟨mem_univ _, hij, hsL⟩,
      mem_image.mpr ⟨k, mem_filter.mpr ⟨mem_univ _, hnL⟩, rfl⟩⟩
  have hb := (card_le_card hsub).trans card_biUnion_le
  have hs := sum_le_sum (fun p (h : p ∈ P) =>
    (card_image_le (s := F p) (f := pairSource p.1 p.2)).trans
      (fiber_bound L hL p.1 p.2 (hp p h).ne))
  have ht := quartic_selected_pairs_le_pairBudget L P hp
  rw [hcard] at ht; exact hb.trans (hs.trans ht)
public theorem refined_q45_growth (L : Set (Monomial 7)) (hL : UpperClosed L)
    (hhi : (survivors (layer 7 4) L).card ≤ 24) : (survivors (layer 7 5) L).card ≤
      SexticSevenFullRowPinchCore.q45Max7 (survivors (layer 7 4) L).card := by
  exact refined_q45_growth_of_row_and_pair_bounds L hL hhi
    (fun i => (concrete_rows L hL i).1) (fun i => (concrete_rows L hL i).2)
    (concrete_pairs L hL)
public theorem extracted_refined_q45_growth (S : SaturatedTheoremKData 7 45) :
    moduleDimension S 5 ≤ SexticSevenFullRowPinchCore.q45Max7 (moduleDimension S 4) := by
  exact extracted_growth_of_survivor_bound (fun L hL _ hhi => refined_q45_growth L hL hhi) S
end WaringEsymm4.SexticSevenRefinedQ45Final
