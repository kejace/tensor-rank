module

public import WaringEsymm4.SexticSevenW18Closure

@[expose] public section
namespace WaringEsymm4.SexticSevenW18SealedFinal

open BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds FormulaFourProfileCapacity
open SexticSevenFullRowPinchCore SexticSevenProfile64Kill
open SexticSevenW18ChartData SexticSevenW18Unconditional SexticSevenW18Complete
open SexticSevenW18Final SexticSevenW18Sealed SexticSevenW18Theorem
open SexticSevenW18Closure

set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 200000

/-- Put the two occupied rows first, retaining every original variable label. -/
theorem profile64_row_labels (L : Set (Monomial 7))
    (hp : rowProfile L = [6, 4, 0, 0, 0, 0, 0]) :
    ∃ τ : Equiv.Perm (Fin 7), ∀ i : Fin 7,
      (rowSet L (τ i)).card = if i = 0 then 6 else if i = 1 then 4 else 0 := by
  classical
  have hl : (rowOrder L).length = 7 := by simp [rowOrder]
  let f : Fin 7 → Fin 7 := fun i => (rowOrder L).get ⟨i.val, by omega⟩
  have hf : Function.Injective f := by
    intro i j h
    have hn : (rowOrder L).Nodup :=
      (List.mergeSort_perm _ _).nodup_iff.mpr (List.nodup_finRange 7)
    have he := List.nodup_iff_injective_get.mp hn h
    exact Fin.ext (congrArg (fun k : Fin (rowOrder L).length => k.val) he)
  refine ⟨Equiv.ofBijective f hf.bijective_of_finite, ?_⟩
  intro i
  have he := congrArg (fun xs : List ℕ => xs[i.val]?) hp
  have hi : i.val < (rowOrder L).length := by omega
  simp only [rowProfile, List.getElem?_map, List.getElem?_eq_getElem hi,
    Option.map_some] at he
  change (rowSize L ((rowOrder L)[i.val])) = _
  fin_cases i <;> simpa using he

/-- Symmetric words and bounded homogeneous exponents describe the same layer. -/
noncomputable def wordExponent (d : ℕ) : Sym (Fin 7) d ≃ OrderedExp 7 d where
  toFun m := encodeExponent d (exponent m) (Sym.equivNatSumOfFintype (Fin 7) d m).2
  invFun a := (Sym.equivNatSumOfFintype (Fin 7) d).symm
    ⟨exponentVector a, a.2⟩
  left_inv m := by
    apply (Sym.equivNatSumOfFintype (Fin 7) d).injective
    simp only [Equiv.apply_symm_apply]
    rfl
  right_inv a := by
    apply exponentVector_injective
    change ((Sym.equivNatSumOfFintype (Fin 7) d)
      ((Sym.equivNatSumOfFintype (Fin 7) d).symm ⟨exponentVector a, a.2⟩)).1 = _
    simp

/-- A coordinate permutation also transports the monomial upper ideal. -/
def relabelIdeal (σ : Equiv.Perm (Fin 7)) (L : Set (Monomial 7)) :
    Set (Monomial 7) := {m | (fun i => m (σ i)) ∈ L}

theorem relabelIdeal_upperClosed (σ : Equiv.Perm (Fin 7))
    {L : Set (Monomial 7)} (hL : UpperClosed L) : UpperClosed (relabelIdeal σ L) := by
  intro u v hu huv
  exact hL hu (fun i => huv (σ i))

/-- Relabeling acts on both the repeated label and the target label of a row. -/
theorem relabelIdeal_row (σ : Equiv.Perm (Fin 7)) (L : Set (Monomial 7)) (i j : Fin 7) :
    j ∈ rowSet (relabelIdeal σ L) i ↔ σ.symm j ∈ rowSet L (σ.symm i) := by
  classical
  simp only [rowSet, Finset.mem_filter, Finset.mem_univ, true_and]
  have he : (fun k => rowCubic i j (σ k)) = rowCubic (σ.symm i) (σ.symm j) := by
    funext k
    simp only [rowCubic, ← Equiv.eq_symm_apply]
  change ((fun k => rowCubic i j (σ k)) ∉ L) ↔ _
  rw [he]

/-- Surviving nonsquarefree words in the relabeled layer. -/
noncomputable def survivingWords (L : Set (Monomial 7)) (d : ℕ) :
    Finset (Sym (Fin 7) d) := by
  classical
  exact Finset.univ.filter fun m => (∃ i, 2 ≤ exponent m i) ∧ exponent m ∉ L

theorem survivingWords_image (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7)) (d : ℕ) :
    (survivingWords (relabelIdeal σ (initialQExponents S)) d).image
      (fun m => (permuteExponent σ d).symm (wordExponent d m)) =
      Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q 7 d) := by
  classical
  let e := (wordExponent d).trans (permuteExponent σ d).symm
  have hev (m : Sym (Fin 7) d) (i : Fin 7) :
      exponentVector (e m) i = exponent m (σ i) := rfl
  have he : (survivingWords (relabelIdeal σ (initialQExponents S)) d).image e =
      Q_monoms 7 d \ leadingIndices (S.fullI d ⊓ Q 7 d) := by
    apply Finset.ext
    intro a
    rw [Finset.mem_image]
    constructor
    · rintro ⟨m, hm, rfl⟩
      obtain ⟨hn, hm⟩ := (Finset.mem_filter.mp hm).2
      apply Finset.mem_sdiff.mpr
      constructor
      · simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
        rw [← exponentVector_inQ]
        obtain ⟨i, hi⟩ := hn
        exact ⟨σ.symm i, by rw [hev, σ.apply_symm_apply]; exact hi⟩
      · intro ha
        apply hm
        exact (exponentVector_mem_initialExponents (qIntersection S.fullI) (e m)).mpr ha
    · intro ha
      let m := e.symm a
      have hx : e m = a := e.apply_symm_apply a
      have hv (i : Fin 7) : exponent m (σ i) = exponentVector a i := by
        rw [← hev, hx]
      refine ⟨m, ?_, hx⟩
      apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_univ _, ?_, ?_⟩
      · have hQa := (Finset.mem_sdiff.mp ha).1
        simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and] at hQa
        have hn := (exponentVector_inQ a).mpr hQa
        obtain ⟨i, hi⟩ := hn
        exact ⟨σ i, by rw [hv]; exact hi⟩
      · intro hm
        apply (Finset.mem_sdiff.mp ha).2
        apply (exponentVector_mem_initialExponents (qIntersection S.fullI) a).mp
        change exponentVector a ∈ initialQExponents S
        have hv' : (fun i => exponent m (σ i)) = exponentVector a := funext hv
        exact hv' ▸ hm
  exact he

theorem survivingWords_card (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7)) (d : ℕ) :
    (survivingWords (relabelIdeal σ (initialQExponents S)) d).card =
      moduleDimension S d := by
  classical
  rw [← extracted_initial_survivors S d, ← survivingWords_image S σ d]
  exact (Finset.card_image_of_injective _ (fun x y h =>
    (wordExponent d).injective ((permuteExponent σ d).symm.injective h))).symm

/-- Upper closure forces each surviving word to avoid every forbidden cubic. -/
theorem survivingWords_sub_graph {L : Set (Monomial 7)} (hL : UpperClosed L)
    (R0 R1 : Finset (Fin 7))
    (hr : ∀ i, rowSet L i = graphRows R0 R1 i) (d : Fin 6) :
    survivingWords L d.val ⊆ graphStandards d.val R0 R1 := by
  classical
  intro m hm
  obtain ⟨hn, hm⟩ := (Finset.mem_filter.mp hm).2
  apply Finset.mem_filter.mpr
  refine ⟨?_, (graphStandard_iff_cubic_divisors R0 R1 m).mpr ⟨hn, ?_⟩⟩
  · rw [graphLayer_complete d]
    exact Finset.mem_sym_iff.mpr (fun i _ => Finset.mem_univ i)
  · intro i j hij
    rw [← hr]
    simp only [rowSet, Finset.mem_filter, Finset.mem_univ, true_and]
    exact divisor_survives hL hm hij

/-- Extract the labelled graph without changing the original initial ideal. -/
theorem profile64_labelled_graph (L : Set (Monomial 7))
    (hp : rowProfile L = [6, 4, 0, 0, 0, 0, 0]) :
    ∃ σ : Equiv.Perm (Fin 7), ∃ R0 R1 : Finset (Fin 7),
      R0.card = 6 ∧ R1.card = 4 ∧
      ∀ i, rowSet (relabelIdeal σ L) i = graphRows R0 R1 i := by
  classical
  obtain ⟨τ, hτ⟩ := profile64_row_labels L hp
  let R (i : Fin 7) := (rowSet L (τ i)).image τ.symm
  have hr (i : Fin 7) : rowSet (relabelIdeal τ.symm L) i = R i := by
    ext j
    rw [relabelIdeal_row]
    simp only [Equiv.symm_symm, R, Finset.mem_image]
    constructor
    · intro h
      exact ⟨τ j, h, τ.symm_apply_apply j⟩
    · rintro ⟨k, hk, he⟩
      have hk' : k = τ j := by simpa using congrArg τ he
      simpa only [← hk'] using hk
  have hc (i : Fin 7) : (R i).card = if i = 0 then 6 else if i = 1 then 4 else 0 := by
    dsimp only [R]
    rw [Finset.card_image_of_injective _ τ.symm.injective]
    exact hτ i
  refine ⟨τ.symm, R 0, R 1, by simpa using hc 0, by simpa using hc 1, ?_⟩
  intro i
  rw [hr]
  by_cases h0 : i = 0
  · subst i; simp [graphRows]
  by_cases h1 : i = 1
  · subst i; simp [graphRows]
  have hz : R i = ∅ := Finset.card_eq_zero.mp (by simpa [h0, h1] using hc i)
  simp [graphRows, h0, h1, hz]

/-- The extracted labelled graph attains 38 and is in the canonical orbit. -/
theorem extracted_graph_attains (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5)
    (hp : rowProfile (initialQExponents S) = [6, 4, 0, 0, 0, 0, 0]) :
    ∃ σ : Equiv.Perm (Fin 7), ∃ R0 R1 : Finset (Fin 7),
      (∀ i, rowSet (relabelIdeal σ (initialQExponents S)) i = graphRows R0 R1 i) ∧
      survivingWords (relabelIdeal σ (initialQExponents S)) 5 = graphStandards 5 R0 R1 ∧
      Attaining R0 R1 ∧ ∃ p : Equiv.Perm (Fin 7), Relabels64 p R0 R1 := by
  obtain ⟨σ, R0, R1, h0, h1, hr⟩ := profile64_labelled_graph _ hp
  have hL := relabelIdeal_upperClosed σ (initialQExponents_upperClosed S)
  have hs := survivingWords_sub_graph hL R0 R1 hr (5 : Fin 6)
  have hc : 38 ≤ (survivingWords (relabelIdeal σ (initialQExponents S)) 5).card := by
    rwa [survivingWords_card]
  exact ⟨σ, R0, R1, hr, graph64_attains_of_survivors R0 R1 h0 h1 _ hs hc⟩

/-- Normalize an attaining labelled graph by its orbit permutation. -/
theorem relabel_attaining_rows {L : Set (Monomial 7)}
    {R0 R1 : Finset (Fin 7)} (hr : ∀ i, rowSet L i = graphRows R0 R1 i)
    (p : Equiv.Perm (Fin 7)) (hp : Relabels64 p R0 R1) :
    ∀ i, rowSet (relabelIdeal p.symm L) i = graphRows canonicalR0 canonicalR1 i := by
  classical
  obtain ⟨hp0, hp1, hR0, hR1⟩ := hp
  intro i
  ext j
  rw [relabelIdeal_row, Equiv.symm_symm, hr]
  by_cases hi0 : i = 0
  · subst i
    simp only [hp0, graphRows, ite_true]
    rw [← hR0, Finset.mem_image]
    exact ⟨fun ⟨k, hk, he⟩ => p.injective he ▸ hk,
      fun hj => ⟨j, hj, rfl⟩⟩
  by_cases hi1 : i = 1
  · subst i
    simp only [hp1, graphRows, show (1 : Fin 7) ≠ 0 by decide, ite_false, ite_true]
    rw [← hR1, Finset.mem_image]
    exact ⟨fun ⟨k, hk, he⟩ => p.injective he ▸ hk,
      fun hj => ⟨j, hj, rfl⟩⟩
  have hpi0 : p i ≠ 0 := fun h => hi0 (p.injective (h.trans hp0.symm))
  have hpi1 : p i ≠ 1 := fun h => hi1 (p.injective (h.trans hp1.symm))
  simp [graphRows, hi0, hi1, hpi0, hpi1]

/-- The full extraction admits canonical cubic row labels. -/
theorem extracted_canonical_rows (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5)
    (hp : rowProfile (initialQExponents S) = [6, 4, 0, 0, 0, 0, 0]) :
    ∃ σ : Equiv.Perm (Fin 7), ∀ i,
      rowSet (relabelIdeal σ (initialQExponents S)) i =
        graphRows canonicalR0 canonicalR1 i := by
  obtain ⟨σ, R0, R1, hr, _, _, p, hp⟩ := extracted_graph_attains S h5 hp
  exact ⟨σ.trans p.symm, relabel_attaining_rows hr p hp⟩

/-- Quintic attainment forces all 24 canonical quartics to survive. -/
theorem extracted_quartic_rigidity (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5) (σ : Equiv.Perm (Fin 7))
    (hr : ∀ i, rowSet (relabelIdeal σ (initialQExponents S)) i =
      graphRows canonicalR0 canonicalR1 i) : moduleDimension S 4 = 24 := by
  classical
  let L := relabelIdeal σ (initialQExponents S)
  have hL : UpperClosed L := relabelIdeal_upperClosed σ (initialQExponents_upperClosed S)
  have hs (d : Fin 6) := survivingWords_sub_graph hL canonicalR0 canonicalR1 hr d
  have hc : 38 ≤ (survivingWords L 5).card := by
    change 38 ≤ (survivingWords (relabelIdeal σ (initialQExponents S)) 5).card
    rwa [survivingWords_card]
  have hd : ∀ u ∈ graphStandards 4 canonicalR0 canonicalR1,
      ∀ v ∈ survivingWords L 5, Divides u v → u ∈ survivingWords L 4 := by
    intro u hu v hv huv
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, (Finset.mem_filter.mp hu).2.1, ?_⟩
    exact divisor_survives hL (Finset.mem_filter.mp hv).2.2 huv
  have he := (canonical64_rigidity _ _ (hs 4) (hs 5) hc hd).2
  rw [survivingWords_card] at he
  exact he

theorem standardCubic_degree (s : Fin 10) : ∑ i, standardCubic s i = 3 := by
  fin_cases s <;> decide +kernel

theorem leadingCubic_degree (j : Fin 39) : ∑ i, leadingCubic j i = 3 := by
  fin_cases j <;> decide +kernel

def std3 (s : Fin 10) : OrderedExp 7 3 :=
  encodeExponent 3 (standardCubic s) (standardCubic_degree s)

def lead3 (j : Fin 39) : OrderedExp 7 3 :=
  encodeExponent 3 (leadingCubic j) (leadingCubic_degree j)

theorem std3_injective : Function.Injective std3 := by
  have h : Function.Injective standardCubic := by decide +kernel
  intro i j hij
  exact h (congrArg exponentVector hij)

theorem lead3_inQ (j : Fin 39) : lead3 j ∈ Q_monoms 7 3 := by
  simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
  fin_cases j <;> decide +kernel

set_option maxHeartbeats 400000 in
theorem canonical_cubic_columns :
    (graphStandards 3 canonicalR0 canonicalR1).image (wordExponent 3) =
      Finset.univ.image std3 := by
  apply Finset.image_injective exponentVector_injective
  simp only [Finset.image_image]
  change (graphStandards 3 canonicalR0 canonicalR1).image exponent =
    Finset.univ.image standardCubic
  decide +kernel

/-- The actual transported cubic complement is exactly the ten chart columns. -/
theorem extracted_canonical_cubic_image (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7))
    (hr : ∀ i, rowSet (relabelIdeal σ (initialQExponents S)) i =
      graphRows canonicalR0 canonicalR1 i) :
    Finset.univ.image std3 =
      (Q_monoms 7 3 \ leadingIndices (S.fullI 3 ⊓ Q 7 3)).image
        (permuteExponent σ 3) := by
  classical
  have hs := survivingWords_sub_graph
    (relabelIdeal_upperClosed σ (initialQExponents_upperClosed S)) _ _ hr (3 : Fin 6)
  have hc : (graphStandards 3 canonicalR0 canonicalR1).card = 10 :=
    congrArg (fun t : ℕ × ℕ × ℕ => t.1) canonical64_counts
  have he : survivingWords (relabelIdeal σ (initialQExponents S)) 3 =
      graphStandards 3 canonicalR0 canonicalR1 :=
    Finset.eq_of_subset_of_card_le hs (by
      rw [survivingWords_card, (extracted_rank45_dimensions S).1, hc])
  rw [← survivingWords_image S σ 3, Finset.image_image]
  simp only [Function.comp_def, Equiv.apply_symm_apply]
  rw [he, canonical_cubic_columns]

/-- All 39 rows strictly dominate all ten tail columns in the W18 weight. -/
theorem cubic_weight_bounds :
    (∀ s : Fin 10, exponentWeight (std3 s) ≤ 5) ∧
      (∀ j : Fin 39, 6 ≤ exponentWeight (lead3 j)) := by
  constructor
  · intro s; fin_cases s <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel

/-- Every chart tail has strictly smaller weight than its pivot. -/
theorem cubic_tail_lower (c : Fin 390 → ℂ) (j : Fin 39) :
    ∀ b, exponentWeight (lead3 j) ≤ exponentWeight b →
      (∑ s : Fin 10, c (chartIndex j s) • Pi.single (std3 s) 1) b = 0 := by
  classical
  intro b hb
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  apply Finset.sum_eq_zero
  intro s _
  have hne : b ≠ std3 s := by
    intro he
    have hlo := cubic_weight_bounds.1 s
    have hhi := cubic_weight_bounds.2 j
    rw [he] at hb
    omega
  simp [hne]

/-- Canonical nonsquarefree representatives in one homogeneous degree. -/
noncomputable def canonicalLayer (d : ℕ) : Finset (OrderedExp 7 d) :=
  (graphStandards d canonicalR0 canonicalR1).image (wordExponent d)

/-- Attainment identifies both higher survivor sets before transport. -/
theorem extracted_canonical_higher_words (S : SaturatedTheoremKData 7 45)
    (h5 : 38 ≤ moduleDimension S 5) (σ : Equiv.Perm (Fin 7))
    (hr : ∀ i, rowSet (relabelIdeal σ (initialQExponents S)) i =
      graphRows canonicalR0 canonicalR1 i) :
    survivingWords (relabelIdeal σ (initialQExponents S)) 4 =
      graphStandards 4 canonicalR0 canonicalR1 ∧
    survivingWords (relabelIdeal σ (initialQExponents S)) 5 =
      graphStandards 5 canonicalR0 canonicalR1 := by
  have hs := survivingWords_sub_graph
    (relabelIdeal_upperClosed σ (initialQExponents_upperClosed S)) _ _ hr
  have h4 := extracted_quartic_rigidity S h5 σ hr
  have hc4 : (graphStandards 4 canonicalR0 canonicalR1).card = 24 := congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) canonical64_counts
  have hc5 : (graphStandards 5 canonicalR0 canonicalR1).card = 38 := congrArg (fun t : ℕ × ℕ × ℕ => t.2.2) canonical64_counts
  constructor
  · exact Finset.eq_of_subset_of_card_le (hs 4) (by rw [survivingWords_card, h4, hc4])
  · exact Finset.eq_of_subset_of_card_le (hs 5) (by
      rw [survivingWords_card, hc5]; exact h5)

/-- Transport an exact survivor set to an actual complement in Q. -/
theorem transported_layer_complement (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7)) (d : ℕ)
    (he : survivingWords (relabelIdeal σ (initialQExponents S)) d =
      graphStandards d canonicalR0 canonicalR1) :
    Disjoint ((permuteData σ S).fullI d ⊓ Q (K := ℂ) 7 d)
      (coordinateSpace (canonicalLayer d)) ∧
    ((permuteData σ S).fullI d ⊓ Q (K := ℂ) 7 d) ⊔
      coordinateSpace (canonicalLayer d) = Q 7 d := by
  classical
  have hc := permuteData_complement σ S d _
    (initial_Q_complement S d).1 (initial_Q_complement S d).2
  rw [← survivingWords_image S σ d, Finset.image_image] at hc
  simp only [Function.comp_def, Equiv.apply_symm_apply] at hc
  rw [he] at hc
  exact hc

/-- Every chart row is a genuine relation in the transported cubic ideal. -/
theorem extracted_canonical_chart (S : SaturatedTheoremKData 7 45)
    (σ : Equiv.Perm (Fin 7))
    (hr : ∀ i, rowSet (relabelIdeal σ (initialQExponents S)) i =
      graphRows canonicalR0 canonicalR1 i) :
    ∃ c : Fin 390 → ℂ, ∀ j,
      Pi.single (lead3 j) 1 +
        ∑ s : Fin 10, c (chartIndex j s) • Pi.single (std3 s) 1 ∈
        (permuteData σ S).fullI 3 ⊓ Q (K := ℂ) 7 3 := by
  exact transported_chart_relations S σ lead3 std3 std3_injective
    (extracted_canonical_cubic_image S σ hr) lead3_inQ

/-- Discard squarefree coordinates before applying a relative normal form. -/
noncomputable def qMask (d : ℕ) : HomogPoly (K := ℂ) 7 d →ₗ[ℂ] Q (K := ℂ) 7 d := by
  classical
  exact {
    toFun := fun p => ⟨fun a => if a ∈ Q_monoms 7 d then p a else 0,
      fun a ha => by simp [ha]⟩
    map_add' := fun p q => by ext a; dsimp; split_ifs <;> simp
    map_smul' := fun c p => by ext a; dsimp; split_ifs <;> simp }

theorem qMask_fixed {d : ℕ} (p : Q (K := ℂ) 7 d) : qMask d p = p := by
  classical
  apply Subtype.ext
  funext a
  change (if a ∈ Q_monoms 7 d then p.1 a else 0) = p.1 a
  split_ifs with ha
  · rfl
  · exact (p.2 a ha).symm

/-- A genuine relative complement supplies a scalar normal coordinate. -/
theorem layer_normal_coordinate (S : SaturatedTheoremKData 7 45) (d : ℕ)
    (N : Finset (OrderedExp 7 d))
    (hc : Disjoint (S.fullI d ⊓ Q (K := ℂ) 7 d) (coordinateSpace N) ∧
      (S.fullI d ⊓ Q (K := ℂ) 7 d) ⊔ coordinateSpace N = Q 7 d)
    (a : OrderedExp 7 d) :
    ∃ F : HomogPoly (K := ℂ) 7 d →ₗ[ℂ] ℂ,
      (∀ p ∈ S.fullI d ⊓ Q (K := ℂ) 7 d, F p = 0) ∧
      (∀ b ∈ N, F (Pi.single b 1) = if b = a then 1 else 0) ∧
      (∀ b, b ∉ Q_monoms 7 d → F (Pi.single b 1) = 0) := by
  classical
  let I := (S.fullI d ⊓ Q (K := ℂ) 7 d).comap (Q 7 d).subtype
  let T := (coordinateSpace (K := ℂ) N).comap (Q 7 d).subtype
  have hb := intersection_dimension_balance S d
  have hm := moduleDimension_eq_card_of_complement S d N hc.1 hc.2
  have hdim : Module.finrank ℂ ↥(S.fullI d ⊓ Q (K := ℂ) 7 d) + N.card ≤
      (Q_monoms 7 d).card := by omega
  have h : IsCompl I T := relative_complement (Q_monoms 7 d) N _ hc.2 hdim
  let ell : T →ₗ[ℂ] ℂ :=
    (LinearMap.proj a).comp ((Q (K := ℂ) 7 d).subtype.comp T.subtype)
  let F := (normalCoordinate I T h ell).comp (qMask d)
  refine ⟨F, ?_, ?_, ?_⟩
  · intro p hp
    have hfix := qMask_fixed (⟨p, hp.2⟩ : Q (K := ℂ) 7 d)
    change normalCoordinate I T h ell (qMask d p) = 0
    rw [hfix]
    exact normalCoordinate_kills I T h ell _ hp
  · intro b hbN
    have hpN : Pi.single b (1 : ℂ) ∈ coordinateSpace N := single_mem_coordinates N b hbN
    have hpQ : Pi.single b (1 : ℂ) ∈ Q (K := ℂ) 7 d :=
      hc.2 ▸ Submodule.mem_sup_right hpN
    have hfix := qMask_fixed (⟨Pi.single b 1, hpQ⟩ : Q (K := ℂ) 7 d)
    change normalCoordinate I T h ell (qMask d (Pi.single b 1)) = _
    rw [hfix]
    have he := normalCoordinate_on_complement I T h ell
      (⟨⟨Pi.single b 1, hpQ⟩, hpN⟩ : T)
    simpa [ell, Pi.single_apply, eq_comm] using he
  · intro b hbQ
    have hz : qMask d (Pi.single b (1 : ℂ)) = 0 := by
      ext k
      by_cases hk : k ∈ Q_monoms 7 d
      · have hkb : k ≠ b := fun he => hbQ (he ▸ hk)
        simp [qMask, hk, hkb]
      · simp [qMask, hk]
    change normalCoordinate I T h ell (qMask d (Pi.single b 1)) = 0
    rw [hz, map_zero]

theorem graphStandard_of_IsStandard {d : ℕ} (m : Sym (Fin 7) d)
    (hn : ∃ i, 2 ≤ exponent m i) (hm : IsStandard (exponent m)) :
    GraphStandard canonicalR0 canonicalR1 m := by
  refine ⟨hn, ?_⟩
  intro i hi j hj
  obtain ⟨h2, h3, h4, h5, h6, h0, h1⟩ := hm
  fin_cases i <;> fin_cases j <;>
    norm_num [graphRows, canonicalR0, canonicalR1] at * <;> omega

theorem canonicalLayer_of_IsStandard (d : Fin 6) (a : OrderedExp 7 d.val)
    (hn : ∃ i, 2 ≤ exponentVector a i) (hm : IsStandard (exponentVector a)) :
    a ∈ canonicalLayer d.val := by
  classical
  let m := (wordExponent d.val).symm a
  have he : wordExponent d.val m = a := (wordExponent d.val).apply_symm_apply a
  have hv : exponent m = exponentVector a := congrArg exponentVector he
  apply Finset.mem_image.mpr
  refine ⟨m, Finset.mem_filter.mpr ⟨?_, ?_⟩, he⟩
  · rw [graphLayer_complete d]
    exact Finset.mem_sym_iff.mpr (fun i _ => Finset.mem_univ i)
  · apply graphStandard_of_IsStandard
    · rwa [hv]
    · rwa [hv]

/-- The homogeneous component of a monomial, zero in every other degree. -/
noncomputable def layerVector (d : ℕ) (m : Exponent) : HomogPoly (K := ℂ) 7 d := by
  classical
  exact if h : ∑ i, m i = d then Pi.single (encodeExponent d m h) 1 else 0

theorem layerVector_encoded {d : ℕ} (a : OrderedExp 7 d) :
    layerVector d (exponentVector a) = Pi.single a 1 := by
  classical
  have he : encodeExponent d (exponentVector a) a.2 = a := exponentVector_injective rfl
  have hd : (∑ i, exponentVector a i) = d := a.2
  simp only [layerVector, hd, dite_true, he]

theorem shift_degree (u v : Exponent) :
    (∑ i, shift u v i) = (∑ i, u i) + ∑ i, v i := by
  simp only [shift_apply, Finset.sum_add_distrib]

/-- A monomial multiplier acts on coefficient units by exponent addition. -/
theorem mulMonomialTo_single {m k d : ℕ} (h : m + k = d)
    (u : OrderedExp 7 k) (a : OrderedExp 7 m) :
    mulMonomialTo h u (Pi.single a (1 : ℂ)) = Pi.single (addExpTo h u a) 1 := by
  classical
  funext b
  simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
  rw [Finset.sum_eq_single a]
  · simp [eq_comm]
  · intro w _ hw
    simp [hw]
  · simp

theorem layerVector_shift {d : ℕ} (u : Exponent) (a : OrderedExp 7 3)
    (hd : 3 + QModule.degree u = d) :
    layerVector d (shift u (exponentVector a)) =
      mulMonomialTo hd (orderedVector u) (Pi.single a 1) := by
  rw [mulMonomialTo_single]
  have he : exponentVector (addExpTo hd (orderedVector u) a) =
      shift u (exponentVector a) := by
    funext i
    rw [shift_apply]
    exact Nat.add_comm _ _
  rw [← he, layerVector_encoded]

theorem layerVector_shift_zero {d : ℕ} (u : Exponent) (a : OrderedExp 7 3)
    (hd : 3 + QModule.degree u ≠ d) :
    layerVector d (shift u (exponentVector a)) = 0 := by
  classical
  have hn : (∑ i, shift u (exponentVector a) i) ≠ d := by
    rw [shift_degree, show (∑ i, exponentVector a i) = 3 from a.2]
    exact fun h => hd ((Nat.add_comm _ _).trans h)
  simp only [layerVector, hn, dite_false]

/-- Homogeneous normal coordinates satisfy every shifted cubic recurrence. -/
theorem layer_reduction_functional (S : SaturatedTheoremKData 7 45)
    (d : Fin 6) (c : Fin 390 → ℂ)
    (hrows : ∀ j, Pi.single (lead3 j) 1 +
      ∑ s : Fin 10, c (chartIndex j s) • Pi.single (std3 s) 1 ∈
        S.fullI 3 ⊓ Q (K := ℂ) 7 3)
    (a : OrderedExp 7 d.val) (ha : ∃ i, 2 ≤ exponentVector a i)
    (F : HomogPoly (K := ℂ) 7 d.val →ₗ[ℂ] ℂ)
    (hkill : ∀ p ∈ S.fullI d.val ⊓ Q (K := ℂ) 7 d.val, F p = 0)
    (hstd : ∀ b ∈ canonicalLayer d.val, F (Pi.single b 1) = if b = a then 1 else 0)
    (hsq : ∀ b, b ∉ Q_monoms 7 d.val → F (Pi.single b 1) = 0) :
    ReductionFunctional c (exponentVector a) (fun m => F (layerVector d.val m)) := by
  classical
  apply reductionFunctional_of_linear (S.fullI d.val ⊓ Q (K := ℂ) 7 d.val)
    (layerVector d.val) F c (exponentVector a) hkill
  · intro m hm
    by_cases hd : (∑ i, m i) = d.val
    · let b := encodeExponent d.val m hd
      have hb : exponentVector b = m := rfl
      change F (layerVector d.val (exponentVector b)) = _
      rw [layerVector_encoded]
      by_cases hn : ∃ i, 2 ≤ m i
      · have he : (b = a) ↔ m = exponentVector a := by
          exact exponentVector_injective.eq_iff.symm
        rw [hstd b (canonicalLayer_of_IsStandard d b hn hm)]
        simp only [he]
      · have hbQ : b ∉ Q_monoms 7 d.val := by
          simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
          exact fun h => hn ((exponentVector_inQ b).mpr h)
        have hne : m ≠ exponentVector a := by
          intro he; exact hn (he.symm ▸ ha)
        rw [hsq b hbQ, ite_eq_right hne]
    · have hne : m ≠ exponentVector a := by
        intro he
        exact hd (he.symm ▸ a.2)
      simp only [layerVector, hd, dite_false, map_zero, ite_eq_right hne]
  · intro j u
    by_cases hd : 3 + QModule.degree u = d.val
    · change layerVector d.val (shift u (exponentVector (lead3 j))) +
        ∑ s : Fin 10, c (chartIndex j s) •
          layerVector d.val (shift u (exponentVector (std3 s))) ∈ _
      simp_rw [layerVector_shift u _ hd]
      have hmem := mulMonomialTo_mem_of_isGradedIdeal
        (I := fun e : Fin (d.val + 1) => qIntersection S.fullI e.val)
        (fun e _ i p hp => (qIntersection_graded _ S.fullGraded) e.val i p hp)
        hd le_rfl (orderedVector u) (hrows j)
      simpa only [degPiece, qIntersection, map_add, map_sum, map_smul] using hmem
    · change layerVector d.val (shift u (exponentVector (lead3 j))) +
        ∑ s : Fin 10, c (chartIndex j s) •
          layerVector d.val (shift u (exponentVector (std3 s))) ∈ _
      simp only [layerVector_shift_zero u _ hd, smul_zero, Finset.sum_const_zero,
        add_zero, Submodule.zero_mem]

theorem standardQuartic_injective : Function.Injective standardQuartic := by
  decide +kernel

/-- The canonical quartic complement consists of the 24 replay columns. -/
theorem canonical_quartic_columns : canonicalLayer 4 =
    Finset.univ.image (fun i => encodeExponent 4 (standardQuartic i)
      (standardQuartic_degree i)) := by
  classical
  let q : Fin 24 → OrderedExp 7 4 := fun i =>
    encodeExponent 4 (standardQuartic i) (standardQuartic_degree i)
  have hi : Function.Injective q := fun i j h =>
    standardQuartic_injective (congrArg exponentVector h)
  have hs : Finset.univ.image q ⊆ canonicalLayer 4 := by
    intro a ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    apply canonicalLayer_of_IsStandard (4 : Fin 6)
    · fin_cases i <;> decide +kernel
    · fin_cases i <;> decide +kernel
  have hc : (canonicalLayer 4).card = 24 := by
    rw [canonicalLayer, Finset.card_image_of_injective _ (wordExponent 4).injective]
    exact congrArg (fun t : ℕ × ℕ × ℕ => t.2.1) canonical64_counts
  exact (Finset.eq_of_subset_of_card_le hs (by
    rw [hc, Finset.card_image_of_injective _ hi]; decide)).symm

theorem quinticFunctional_layer (F : HomogPoly (K := ℂ) 7 5 →ₗ[ℂ] ℂ)
    (p : HomogPoly (K := ℂ) 7 5) :
    quinticFunctional (fun m => F (layerVector 5 m)) p = F p := by
  classical
  have hp : p = ∑ a, p a • Pi.single a 1 := by
    funext b
    simp [Finset.sum_apply, Pi.single_apply]
  change (∑ a, p a * F (layerVector 5 (exponentVector a))) = F p
  simp_rw [layerVector_encoded]
  have hf (a : OrderedExp 7 5) : p a * F (Pi.single a 1) =
      F (p a • Pi.single a 1) := (F.map_smul (p a) _).symm
  simp_rw [hf]
  rw [← map_sum, ← hp]

/-- The exceptional profile is incompatible with quintic attainment. -/
public theorem extracted_profile64_excluded
    (S : SaturatedTheoremKData 7 45) (h5 : 38 ≤ moduleDimension S 5) :
    rowProfile (initialQExponents S) ≠ [6, 4, 0, 0, 0, 0, 0] := by
  classical
  intro hp
  obtain ⟨σ, hr⟩ := extracted_canonical_rows S h5 hp
  let T := permuteData σ S
  have h4 : moduleDimension T 4 = 24 :=
    (permuteData_moduleDimension σ S 4).trans (extracted_quartic_rigidity S h5 σ hr)
  obtain ⟨he4, he5⟩ := extracted_canonical_higher_words S h5 σ hr
  have hc4 := transported_layer_complement S σ 4 he4
  have hc5 := transported_layer_complement S σ 5 he5
  obtain ⟨c, hrows⟩ := extracted_canonical_chart S σ hr
  have hNspan : coordinateSpace (K := ℂ) (canonicalLayer 4) ≤
      Submodule.span ℂ (Set.range quarticColumn) := by
    intro p hpN
    rw [supported_eq_sum _ p hpN]
    apply Submodule.sum_mem
    intro a ha
    apply Submodule.smul_mem
    rw [canonical_quartic_columns] at ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    exact Submodule.subset_span ⟨i, rfl⟩
  have hspan : Q (K := ℂ) 7 4 ≤ (T.fullI 4 ⊓ Q 7 4) ⊔
      Submodule.span ℂ (Set.range quarticColumn) :=
    hc4.2.ge.trans (sup_le_sup_left hNspan _)
  let a4 := encodeExponent 4 quarticTarget (by decide +kernel)
  let aa := encodeExponent 5 targetA (by decide +kernel)
  let ab := encodeExponent 5 targetB (by decide +kernel)
  obtain ⟨F4, hk4, hs4, hq4⟩ := layer_normal_coordinate T 4 _ hc4 a4
  obtain ⟨Fa, hka, hsa, hqa⟩ := layer_normal_coordinate T 5 _ hc5 aa
  obtain ⟨Fb, hkb, hsb, hqb⟩ := layer_normal_coordinate T 5 _ hc5 ab
  have hr4 := layer_reduction_functional T 4 c hrows a4
    (by exact ⟨0, by decide +kernel⟩) F4 hk4 hs4 hq4
  have hra := layer_reduction_functional T 5 c hrows aa
    (by exact ⟨0, by decide +kernel⟩) Fa hka hsa hqa
  have hrb := layer_reduction_functional T 5 c hrows ab
    (by exact ⟨0, by decide +kernel⟩) Fb hkb hsb hqb
  exact concrete_lifting_replay T h4 hspan c
    (fun m => F4 (layerVector 4 m)) (fun m => Fa (layerVector 5 m))
    (fun m => Fb (layerVector 5 m)) hr4 hra hrb
    (fun p hp => (quinticFunctional_layer Fa p).trans (hka p hp))
    (fun p hp => (quinticFunctional_layer Fb p).trans (hkb p hp))

/-- Quintic attainment therefore forces a full row in the extracted profile. -/
public theorem extracted_fullRow_of_M5
    (S : SaturatedTheoremKData 7 45) (h5 : 38 ≤ moduleDimension S 5) :
    7 ∈ rowProfile (initialQExponents S) :=
  (extracted_profile_dichotomy_of_M5 S h5).resolve_right (extracted_profile64_excluded S h5)

end WaringEsymm4.SexticSevenW18SealedFinal
