module

public import WaringEsymm4.SexticSevenW44RestrictedKill

/-!
# W44 order and binary saturation transfer

The weighted order is defined explicitly. The saturation transfer below is
for the existing homogeneous order: transporting it to the weighted order
requires the restricted-cell identification for the weighted
construction below. No such transport
is implicit in the statements in this file.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW44WeightedBridge

open Finset BorderApolarity QModule FormulaFourProfileCapacity QuinticExact78910
open InitialIdealAndLocalSaturationBridge SexticSevenGe46Theorem
open SexticSevenCellSwitchingCore SexticSevenW44WeightsAndChains
open SexticSevenW44Census SexticSevenW44RestrictedKill

/-- Weight first, followed by the existing lexicographic exponent order. -/
@[instance_reducible] noncomputable def ord_t (t : Fin 5) (d : ℕ) : LinearOrder (OrderedExp 7 d) :=
  LinearOrder.lift' (fun a => toLex (weight t (exponentVector a), a))
    (by intro a b h; exact congrArg (fun z => (ofLex z).2) h)

/-- Leading coordinates computed using the weight-refined order. -/
noncomputable def weightedLeading (t : Fin 5) (d : ℕ)
    (W : Submodule ℂ (HomogPoly (K := ℂ) 7 d)) : Finset (OrderedExp 7 d) :=
  letI := ord_t t d
  leadingIndices W

/-- The genuine degreewise weighted initial exponents of the extracted ideal. -/
def initialExponents_t (t : Fin 5) (S : SaturatedTheoremKData 7 45) : Set Exponent :=
  {m | ∃ d, ∃ a ∈ weightedLeading t d (S.fullI d), exponentVector a = m}

/-- Refining the order preserves the number of leading coordinates. -/
theorem weightedLeading_card (t : Fin 5) (d : ℕ)
    (W : Submodule ℂ (HomogPoly (K := ℂ) 7 d)) :
    (weightedLeading t d W).card = Module.finrank ℂ W := by
  let _ := ord_t t d
  exact leadingMonomials_card_eq_finrank W

/-- In a fixed degree the global weighted definition recovers its leading set. -/
theorem mem_initialExponents_t (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    {d : ℕ} (a : OrderedExp 7 d) :
    exponentVector a ∈ initialExponents_t t S ↔ a ∈ weightedLeading t d (S.fullI d) := by
  constructor
  · rintro ⟨e, b, hb, he⟩
    have hed : e = d := by
      simpa only [exponentVector_degree] using congrArg degree he
    subst e
    exact exponentVector_injective he ▸ hb
  · intro ha
    exact ⟨d, a, ha, rfl⟩

/-- The strict comparison performed by the refined order. -/
theorem ord_t_lt_iff (t : Fin 5) {d : ℕ} (a b : OrderedExp 7 d) :
    (ord_t t d).lt a b ↔ weight t (exponentVector a) < weight t (exponentVector b) ∨
      weight t (exponentVector a) = weight t (exponentVector b) ∧ a < b := by
  change toLex (weight t (exponentVector a), a) <
    toLex (weight t (exponentVector b), b) ↔ _
  exact Prod.Lex.toLex_lt_toLex

/-- Adding the same exponent preserves and reflects weighted comparison. -/
theorem ord_t_add_lt_iff (t : Fin 5) {m k : ℕ} (α : OrderedExp 7 k)
    (a b : OrderedExp 7 m) :
    (ord_t t (m + k)).lt (addExpTo rfl α a) (addExpTo rfl α b) ↔
      (ord_t t m).lt a b := by
  have hv (c : OrderedExp 7 m) : exponentVector (addExpTo rfl α c) =
      exponentVector c + exponentVector α := rfl
  rw [ord_t_lt_iff, ord_t_lt_iff, hv, hv, weight_add, weight_add]
  simp only [Nat.add_lt_add_iff_right, Nat.add_right_cancel_iff,
    (addExpTo_strictMono rfl α).lt_iff_lt]

/-- Weighted leading coordinates multiply in the actual full graded ideal. -/
theorem weighted_leading_mul (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    {m k : ℕ} (α : OrderedExp 7 k) {a : OrderedExp 7 m}
    (ha : a ∈ weightedLeading t m (S.fullI m)) :
    addExpTo rfl α a ∈ weightedLeading t (m + k) (S.fullI (m + k)) := by
  classical
  have hsource := (show ∃ p ∈ S.fullI m, p a ≠ 0 ∧
      ∀ b, (ord_t t m).lt a b → p b = 0 from by
    let _ := ord_t t m
    exact (mem_leadingIndices (S.fullI m) a).mp ha)
  obtain ⟨p, hp, hpa, hmax⟩ := hsource
  let _ := ord_t t (m + k)
  apply (mem_leadingIndices (S.fullI (m + k)) _).mpr
  refine ⟨mulMonomialTo rfl α p, ?_, ?_, ?_⟩
  · exact mulMonomialTo_mem_of_isGradedIdeal
      (I := fun j : Fin (m + k + 1) => S.fullI j.val)
      (fun j _ i q hq => S.fullGraded j.val i q hq) rfl le_rfl α hp
  · simpa only [mulMonomialTo_image] using hpa
  · intro v hv
    simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
    apply sum_eq_zero
    intro w _
    split_ifs with hwv
    · exact hmax w ((ord_t_add_lt_iff t α a w).mp (hwv.symm ▸ hv))
    · rfl

/-- The weighted initial exponents form a monomial ideal. -/
theorem initialExponents_t_upperClosed (t : Fin 5) (S : SaturatedTheoremKData 7 45) :
    UpperClosed (initialExponents_t t S) := by
  rintro u v ⟨d, a, ha, rfl⟩ huv
  let w : Exponent := fun i => v i - exponentVector a i
  have hm := weighted_leading_mul t S (orderedVector w) ha
  refine ⟨d + degree w, addExpTo rfl (orderedVector w) a, hm, ?_⟩
  funext i
  change exponentVector a i + (v i - exponentVector a i) = v i
  exact Nat.add_sub_of_le (huv i)

/-- An explicit restricted row presentation. The order condition includes
lower lexicographic tails of equal weight, as well as strictly lighter tails.
Deriving this presentation from the cell-switching interface is separate. -/
def RestrictedRows (t : Fin 5) (S : SaturatedTheoremKData 7 45) : Prop :=
  ∃ tail : W44Arc → HomogPoly (K := ℂ) 7 3,
    (∀ c, c ∉ w44Stratum t → Pi.single (arcIndex c) 1 + tail c ∈ S.fullI 3) ∧
    (∀ c, c ∉ w44Stratum t → ∀ b, tail c b ≠ 0 →
      ∃ s ∈ w44Stratum t, arcIndex s = b ∧ ¬ w44Covered t c s) ∧
    (∀ c, c ∉ w44Stratum t → ∀ b,
      (ord_t t 3).le (arcIndex c) b → tail c b = 0)

/-- Every cubic head in an ordered restricted presentation is initial. -/
theorem restricted_cubic_mem (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (c : W44Arc) (hc : c ∉ w44Stratum t) :
    w44Exponent c ∈ initialExponents_t t S := by
  classical
  obtain ⟨tail, hrel, _, hlower⟩ := hrows
  let p : HomogPoly (K := ℂ) 7 3 := Pi.single (arcIndex c) 1 + tail c
  have hp : p ∈ S.fullI 3 := hrel c hc
  have hpa : p (arcIndex c) ≠ 0 := by
    let _ := ord_t t 3
    have hz := hlower c hc (arcIndex c) le_rfl
    simp [p, hz]
  have hmax : ∀ b, (ord_t t 3).lt (arcIndex c) b → p b = 0 := by
    let _ := ord_t t 3
    intro b hb
    have hle : (ord_t t 3).le (arcIndex c) b := le_of_lt hb
    have hz := hlower c hc b hle
    have hne : b ≠ arcIndex c := ne_of_gt hb
    simp [p, hz, hne]
  have hlead : arcIndex c ∈ weightedLeading t 3 (S.fullI 3) := by
    let _ := ord_t t 3
    exact (mem_leadingIndices (S.fullI 3) _).mpr ⟨p, hp, hpa, hmax⟩
  exact ⟨3, arcIndex c, hlead, rfl⟩

/-- The entire cubic monomial ideal is contained in the weighted initial ideal. -/
theorem restricted_InC_mem (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hrows : RestrictedRows t S) (m : Exponent) (hm : InC t m) :
    m ∈ initialExponents_t t S := by
  obtain ⟨c, hc, hcm⟩ := hm
  exact initialExponents_t_upperClosed t S (restricted_cubic_mem t S hrows c hc) hcm

/-- Binary local coordinates in chart one satisfy a sharper bound. -/
private theorem chart_one_bound (t : Fin 5) (u : Exponent)
    (hu : LocalStandard (w44Stratum t) 1 u) : total u ≤ u 0 + 1 := by
  have hz := hu.1
  have hs := (local_support_arcs _ _ _ hu).2
  have h21 := hu.2 2 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  have h5 := hs 5
  have h6 := hs 6
  fin_cases t <;>
    simp [localCubic, Pi.le_def, Fin.forall_fin_succ, w44Stratum] at h21 h2 h3 h4 h5 h6 <;>
    simp [total, Fin.sum_univ_succ] <;> omega

/-- Outside the two binary charts only a reduced coordinate point can occur. -/
private theorem chart_other_zero (t : Fin 5) (a : Fin 7) (u : Exponent)
    (ha0 : a ≠ 0) (ha1 : a ≠ 1)
    (hu : LocalStandard (w44Stratum t) a u) : u = 0 := by
  have hz := hu.1
  have hs := local_support_arcs _ _ _ hu
  have check : ∀ t : Fin 5, ∀ a : Fin 7, a ≠ 0 → a ≠ 1 →
      (a,a) ∈ w44Stratum t → t = 3 ∧ a = 2 := by
    intro t a
    fin_cases t <;> fin_cases a <;> decide
  obtain ⟨rfl, rfl⟩ := check t a ha0 ha1 hs.1
  funext i
  by_contra hn
  have hi := hs.2 i (Nat.pos_of_ne_zero hn)
  have hi2 : i = 2 := by simpa [w44Stratum] using hi
  subst i
  exact hn hz

/-- Choose a coordinate of exponent at least four, when one exists. -/
noncomputable def binaryRay (u : Exponent) : Fin 7 :=
  if h : ∃ i, 4 ≤ u i then Classical.choose h else 0

private theorem binaryRay_long (u : Exponent) (hd : 21 < degree u) :
    4 ≤ u (binaryRay u) := by
  have hex : ∃ i, 4 ≤ u i := by
    by_contra! hn
    have hs := sum_le_sum (fun i (_ : i ∈ (univ : Finset (Fin 7))) => Nat.le_of_lt_succ (hn i))
    have : degree u ≤ 21 := by simpa [degree] using hs
    omega
  simp only [binaryRay, dite_eq_left hex]
  exact Classical.choose_spec hex

/-- Truncate the chosen ray to degree six. -/
noncomputable def binaryCompress (u : Exponent) : Exponent :=
  fun i => if i = binaryRay u then 6 - degree (SexticSevenW44Census.dehom (binaryRay u) u) else u i

private theorem binaryCompress_spec (u : Exponent) (hd : 6 ≤ degree u)
    (hloc : degree (SexticSevenW44Census.dehom (binaryRay u) u) ≤ 6) :
    degree (binaryCompress u) = 6 ∧
      ∀ i, u i = binaryCompress u i + if i = binaryRay u then degree u - 6 else 0 := by
  have he := SexticSevenW44Census.degree_dehom (binaryRay u) u
  have heq : binaryCompress u = fun i => SexticSevenW44Census.dehom (binaryRay u) u i +
      if i = binaryRay u then 6 - degree (SexticSevenW44Census.dehom (binaryRay u) u) else 0 := by
    funext i
    by_cases hi : i = binaryRay u <;> simp [binaryCompress, SexticSevenW44Census.dehom, hi]
  constructor
  · rw [heq]
    simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
    change degree (SexticSevenW44Census.dehom (binaryRay u) u) + (6 - degree (SexticSevenW44Census.dehom (binaryRay u) u)) = 6
    omega
  · intro i
    by_cases hi : i = binaryRay u
    · subst i; simp only [binaryCompress, ite_true]; omega
    · simp [binaryCompress, hi]

private theorem local_other_coordinate (t : Fin 5) (a i : Fin 7) (u : Exponent)
    (hu : LocalStandard (w44Stratum t) a u) (hi0 : i ≠ 0) (hi1 : i ≠ 1) :
    u i ≤ 2 := by
  by_contra hn
  have hloop := local_cube_loop _ _ _ _ hu (by omega : 3 ≤ u i)
  have hreturn := local_square_return _ _ _ _ hu (by omega : 2 ≤ u i)
  have check : ∀ t : Fin 5, ∀ a i : Fin 7, i ≠ 0 → i ≠ 1 →
      (i,i) ∈ w44Stratum t → (i,a) ∈ w44Stratum t → i = a := by
    intro t a i
    fin_cases t <;> fin_cases a <;> fin_cases i <;> decide
  have he := check t a i hi0 hi1 hloop hreturn
  have hz := hu.1
  rw [he] at hn
  omega

/-- A high survivor avoids the binary divisor after dehomogenizing. -/
theorem binary_dehom_avoids (L : Set Exponent) (hL : UpperClosed L)
    (b u : Exponent) (hb : b ∈ L) (hd : total b = 4)
    (hu : u ∉ L) (ha : 4 ≤ u (binaryRay u)) :
    ¬ SexticSevenW44Census.dehom (binaryRay u) b ≤ SexticSevenW44Census.dehom (binaryRay u) u := by
  intro h
  apply hu (hL hb ?_)
  intro i
  by_cases hi : i = binaryRay u
  · subst i
    have hbnd : b (binaryRay u) ≤ total b := single_le_sum (fun _ _ => Nat.zero_le _) (mem_univ _)
    exact hbnd.trans (hd.symm ▸ ha)
  · simpa [SexticSevenW44Census.dehom, hi] using h i

/-- Compression is injective after a binary quartic cuts the surviving line.
The chart-one estimate distinguishes its ray from the chart-zero ray. -/
theorem binary_compression_injective (t : Fin 5) (L : Set Exponent)
    (hL : UpperClosed L)
    (hG : ∀ i j, (i,j) ∈ w44Stratum t ↔ rowCubic i j ∉ L)
    (b : Exponent) (hb : Binary b) (hbd : total b = 4) (hbL : b ∈ L)
    (D : ℕ) (hD : 21 < D) :
    Set.InjOn binaryCompress (survivors (fullLayer 7 D) L) := by
  classical
  intro u hu v hv he
  have data (x : Exponent) (hx : x ∈ survivors (fullLayer 7 D) L) :
      degree x = D ∧ BinaryLocalStandard t b (binaryRay x) (SexticSevenW44Census.dehom (binaryRay x) x) := by
    have hd := mem_fullLayer.mp (mem_filter.mp hx).1
    have hlong := binaryRay_long x (by omega)
    exact ⟨hd, SexticSevenW44Census.dehom_localStandard L hL _ hG _ _ (mem_filter.mp hx).2 (by omega),
      binary_dehom_avoids L hL b x hbL hbd (mem_filter.mp hx).2 hlong⟩
  have du := data u hu
  have dv := data v hv
  have cu := binaryCompress_spec u (by omega) (binary_local_degree_le_six t b hb hbd _ _ du.2)
  have cv := binaryCompress_spec v (by omega) (binary_local_degree_le_six t b hb hbd _ _ dv.2)
  have hb2 := hb 2 (by decide)
  have hb3 := hb 3 (by decide)
  have hb4 := hb 4 (by decide)
  have hb5 := hb 5 (by decide)
  have hb6 := hb 6 (by decide)
  have hsum : b 0 + b 1 = 4 := by
    simpa [total, Fin.sum_univ_succ, hb2, hb3, hb4, hb5, hb6] using hbd
  have bound (x : Exponent) (hx : BinaryLocalStandard t b (binaryRay x) (SexticSevenW44Census.dehom (binaryRay x) x))
      (h1 : binaryRay x = 1) : degree (SexticSevenW44Census.dehom (binaryRay x) x) ≤ b 0 := by
    have hn := hx.2
    have hh := chart_one_bound t _ (h1 ▸ hx.1)
    simp [Pi.le_def, Fin.forall_fin_succ, SexticSevenW44Census.dehom, h1, hb2, hb3, hb4, hb5, hb6] at hn
    change degree (SexticSevenW44Census.dehom (binaryRay x) x) ≤ b 0
    change total (SexticSevenW44Census.dehom (binaryRay x) x) ≤ b 0
    simp only [h1] at *
    have hh' : total (SexticSevenW44Census.dehom 1 x) ≤ x 0 + 1 := by
      simpa [SexticSevenW44Census.dehom] using hh
    omega
  have cross (x y : Exponent)
      (hx : BinaryLocalStandard t b (binaryRay x) (SexticSevenW44Census.dehom (binaryRay x) x))
      (hy : BinaryLocalStandard t b (binaryRay y) (SexticSevenW44Census.dehom (binaryRay y) y))
      (hxy : binaryRay x ≠ binaryRay y) (heq : binaryCompress x = binaryCompress y) : False := by
    by_cases hy0 : binaryRay y = 0
    · by_cases hx1 : binaryRay x = 1
      · have hn := hy.2
        simp [Pi.le_def, Fin.forall_fin_succ, SexticSevenW44Census.dehom, hy0, hb2, hb3, hb4, hb5, hb6] at hn
        have hh := congrFun heq 1
        have hd := bound x hx hx1
        simp [binaryCompress, hx1, hy0] at hh
        rw [hx1] at hd
        omega
      · have hz := chart_other_zero t _ _ (by simpa [hy0] using hxy) hx1 hx.1
        have hh := congrFun heq (binaryRay x)
        simp [binaryCompress, hz, degree, hxy] at hh
        have ht := local_other_coordinate t (binaryRay y) (binaryRay x) _ hy.1
          (by simpa [hy0] using hxy) hx1
        simp [SexticSevenW44Census.dehom, hxy] at ht
        omega
    · by_cases hy1 : binaryRay y = 1
      · have hx0 : binaryRay x ≠ 0 := by
          intro hx0
          have hn := hx.2
          simp [Pi.le_def, Fin.forall_fin_succ, SexticSevenW44Census.dehom, hx0, hb2, hb3, hb4, hb5, hb6] at hn
          have hd := bound y hy hy1
          have hh := congrFun heq 1
          simp [binaryCompress, hx0, hy1] at hh
          rw [hy1] at hd
          omega
        have hz := chart_other_zero t _ _ hx0 (by simpa [hy1] using hxy) hx.1
        have hh := congrFun heq (binaryRay x)
        have hd := bound y hy hy1
        simp [binaryCompress, hz, degree, hxy] at hh
        have ht := local_other_coordinate t (binaryRay y) (binaryRay x) _ hy.1
          hx0 (by simpa [hy1] using hxy)
        simp [SexticSevenW44Census.dehom, hxy] at ht
        omega
      · have hz := chart_other_zero t _ _ hy0 hy1 hy.1
        have hh := congrFun heq (binaryRay y)
        simp [binaryCompress, hz, degree, hxy.symm] at hh
        have ht := local_other_coordinate t (binaryRay x) (binaryRay y) _ hx.1 hy0 hy1
        simp [SexticSevenW44Census.dehom, hxy.symm] at ht
        omega
  have hr : binaryRay u = binaryRay v := by by_contra hn; exact cross u v du.2 dv.2 hn he
  funext i
  have hcu := cu.2 i
  have hcv := cv.2 i
  rw [hr, du.1] at hcu
  rw [dv.1] at hcv
  have hh := congrFun he i
  omega

/-- The Q-module deletion layer for the existing homogeneous order. -/
noncomputable def lexDel (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (k : ℕ) : Finset Exponent := deletions t (initialQExponents S) k

/-- Once the cubic monomials are contained in the initial ideal, the exact
standard-layer enumerator recovers the quotient dimension in every degree. -/
theorem lex_deletion_balance (t : Fin 5) (S : SaturatedTheoremKData 7 45)
    (hC : ∀ m, InC t m → m ∈ initialQExponents S) (k : ℕ) :
    (N t k).card - (lexDel t S k).card = moduleDimension S (k + 3) := by
  classical
  have he : standards t (initialQExponents S) k =
      (survivors (fullLayer 7 (k + 3)) (initialQExponents S)).filter
        (fun m => ∃ i, 2 ≤ m i) := by
    ext m
    simp only [mem_standards, survivors, mem_filter, mem_fullLayer, mem_N_iff]
    constructor
    · rintro ⟨⟨hd, hns, _⟩, hn⟩
      exact ⟨⟨hd, hn⟩, hns⟩
    · rintro ⟨⟨hd, hn⟩, hns⟩
      exact ⟨⟨hd, hns, fun hc => hn (hC m hc)⟩, hn⟩
  have hs : (standards t (initialQExponents S) k).card = moduleDimension S (k + 3) := by
    rw [he, initialQ_survivor_layer,
      card_image_of_injective _ exponentVector_injective]
    exact extracted_initial_survivors S (k + 3)
  have hp := deletion_partition t (initialQExponents S) k
  change (N t k).card - (deletions t (initialQExponents S) k).card = _
  omega

/-- Binary exclusion for the actual initial ideal in the existing order. -/
theorem binary_saturation_exclusion (S : SaturatedTheoremKData 7 45)
    (t : Fin 5)
    (hG : ∀ i j, (i,j) ∈ w44Stratum t ↔
      rowCubic i j ∉ initialExponents S.fullI)
    (b : Exponent) (hb : Binary b) (hbd : total b = 4)
    (hbL : b ∈ initialExponents S.fullI) : False := by
  classical
  let L := initialExponents S.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ S.fullGraded
  let D := S.N + 22
  let T := survivors (fullLayer 7 D) L
  have hD : 21 < D := by dsimp [D]; omega
  have hdata : ∀ u ∈ T, degree (binaryCompress u) = 6 ∧
      ∀ i, u i = binaryCompress u i + if i = binaryRay u then D - 6 else 0 := by
    intro u hu
    have hd := mem_fullLayer.mp (mem_filter.mp hu).1
    have hr := binaryRay_long u (by omega)
    have hloc := SexticSevenW44Census.dehom_localStandard L hL _ hG
      (binaryRay u) u (mem_filter.mp hu).2 (by omega)
    have hn := binary_dehom_avoids L hL b u hbL hbd (mem_filter.mp hu).2 hr
    have h6 := binary_local_degree_le_six t b hb hbd _ _ ⟨hloc, hn⟩
    simpa only [hd] using binaryCompress_spec u (by omega) h6
  have hsub := compression_image_subset S.hN
    (show S.N ≤ D by dsimp [D]; omega)
    (leadingIndices (degPiece S.I S.N le_rfl)) T binaryCompress
    (fun u hu => ⟨binaryRay u, hdata u hu⟩) (by
      intro u hu v hdiv hv
      exact (mem_filter.mp hu).2 (hL ⟨S.N, v, hv, rfl⟩ hdiv))
  have hc := card_le_card hsub
  rw [card_image_of_injOn (binary_compression_injective t L hL hG b hb hbd hbL D hD),
    card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = 45 := by
    rw [initial_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank S le_rfl (by dsimp [D]; omega)
  change T.card ≤ _ at hc
  rw [ht] at hc
  have hsat := hilbert_monomSatAt_le_satAt S.I ⟨6, by have := S.hN; omega⟩
  rw [SexticNineUnconditional94.extracted_satAt_eq S] at hsat
  exact extracted_exclusion_of_saturated_six_bound S le_rfl (hc.trans hsat)


end WaringEsymm4.SexticSevenW44WeightedBridge
