module

public import WaringEsymm4.UnconditionalTheoremK
public import WaringEsymm4.FormulaFourProfileCapacity

/-!
# Nine-variable sextic: unconditional extraction and saturation realization

This module closes the regular-quadric realization bridge for the full
border-apolar extraction. It does not assert the unconditional rank-94
conclusion. The remaining monomial stabilization and numerical growth
inputs are recorded explicitly in the statements that use them.

The W39 source available on disk is
`astra-w39-sigma67-68-78-breakthrough/REPORT.md`, sections 1--4.
The alternative report path in the task is absent.
-/

@[expose] public section
namespace WaringEsymm4.SexticNineUnconditional94
open MvPolynomial BorderApolarity SexticEightAndNineBridge
open QModule SexticNineGe94 FormulaFourProfileCapacity QuinticExact78910

/-- Polynomial ideal pieces form a graded family at every cutoff. -/
theorem polyIdealPiece_graded {n N : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) :
    IsGradedIdeal (fun m : Fin (N + 1) => polyIdealPiece A m.val) := by
  intro m _ i p hp
  change homogeneousDecode n (m.val + 1) (mulCoordinate i p) ∈ A
  rw [homogeneousDecode_mulCoordinate]
  exact A.mul_mem_left _ hp

/-- The cutoff saturation is realized by a saturated polynomial ideal as
soon as their top pieces agree. No low-degree apolarity is required. -/
theorem satAt_eq_polyIdealPiece_of_top_eq {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A)
    (htop : degPiece I N le_rfl = polyIdealPiece A N) :
    ∀ m, satAt I m = polyIdealPiece A m.val := by
  have hall : ∀ d (hd : d ≤ N),
      degPiece (satAt I) d hd = polyIdealPiece A d := by
    intro d hd
    induction hd using Nat.decreasingInduction with
    | self => exact (satAt_top_eq I).trans htop
    | of_succ d hd ih =>
      apply le_antisymm
      · intro p hp
        change homogeneousDecode n d p ∈ A
        apply hA
        intro i
        refine ⟨1, ?_⟩
        have hm := satAt_graded I ⟨d, by omega⟩ (by change d + 1 ≤ N; omega) i p hp
        have hi : mulCoordinate i p ∈ polyIdealPiece A (d + 1) := ih ▸ hm
        change homogeneousDecode n (d + 1) (mulCoordinate i p) ∈ A at hi
        rw [homogeneousDecode_mulCoordinate] at hi
        simpa only [pow_one] using hi
      · intro p hp
        apply satAt_saturated I ⟨d, by omega⟩ (by change d + 1 ≤ N; omega) p
        intro i
        rw [ih]
        exact polyIdealPiece_graded A ⟨d, by omega⟩ (by change d + 1 ≤ N; omega) i p hp
  intro m
  exact hall m.val (by omega)

/-- Realization in the orientation used by the saturation-transfer API. -/
theorem realizes_satAt_of_top_eq {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A)
    (htop : degPiece I N le_rfl = polyIdealPiece A N) :
    Realizes A (satAt I) := by
  intro m p
  rw [satAt_eq_polyIdealPiece_of_top_eq I A hA htop m]
  rfl

/-- The actual coordinate saturation attached to the extracted full ideal. -/
noncomputable def saturatedIdeal {n r : ℕ} (S : SaturatedTheoremKData n r) :
    Ideal (MvPolynomial (Fin n) ℂ) :=
  coordinateSaturation (fullPolyIdeal S.fullI S.fullGraded)

/-- High-degree agreement identifies the two finite saturation families. -/
theorem extracted_satAt_eq {n r : ℕ} (S : SaturatedTheoremKData n r) :
    satAt S.I = S.J := by
  funext m
  exact satAt_eq_polyIdealPiece_of_top_eq S.I (saturatedIdeal S)
    (coordinateSaturation_saturated _) S.topEq.symm m

/-- In particular, the genuine polynomial saturation realizes `satAt`. -/
theorem extracted_realizes_satAt {n r : ℕ} (S : SaturatedTheoremKData n r) :
    Realizes (saturatedIdeal S) (satAt S.I) := by
  exact realizes_satAt_of_top_eq S.I (saturatedIdeal S)
    (coordinateSaturation_saturated _) S.topEq.symm

/-- Regular diagonal quadrics for the actual cutoff saturation need no
additional geometric certificate. -/
theorem extracted_satAt_regularQuadric {n r : ℕ} (S : SaturatedTheoremKData n r) :
    IsRegularQuadric (satAt S.I) 5 S.c := by
  rw [extracted_satAt_eq]
  exact S.quadric

/-- The original finite family is graded. -/
theorem extracted_graded {n r : ℕ} (S : SaturatedTheoremKData n r) :
    IsGradedIdeal S.I :=
  fun m _ i p hp => S.fullGraded m.val i p hp

/-- Every extracted homogeneous quotient has dimension at most the rank. -/
theorem extracted_hilbert_le {n r : ℕ} (S : SaturatedTheoremKData n r) :
    ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ S.I m) ≤ r := by
  intro m
  exact (S.hilbert m.val).le.trans (min_le_left _ _)

/-- Every homogeneous quotient of the genuine saturation has the same
upper bound; this does not assert equality in low degrees. -/
theorem extracted_saturated_hilbert_le {n r : ℕ} (S : SaturatedTheoremKData n r) :
    ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ S.J m) ≤ r := by
  intro m
  exact (saturated_piece_finrank_le S.fullI S.fullGraded m.val).trans
    ((S.hilbert m.val).le.trans (min_le_left _ _))

/-- At ranks below 94 the original degree-six piece has exact rank. -/
theorem extracted_six_rank {r : ℕ} (S : SaturatedTheoremKData 9 r) (hr : r ≤ 93) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece S.I 6 S.hN) = r := by
  exact (S.hilbert 6).trans (min_eq_left (hr.trans rank93_le_ambient))

/-- Apolarity of the original degree-six piece follows from extraction. -/
theorem extracted_six_apolar {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    ∀ p ∈ degPiece S.I 6 S.hN, ∀ β : OrderedExp 9 0,
      apolarPair p (esymm (Fin 9) ℂ 6) β = 0 := S.apolar 6 le_rfl

/-- The remaining monomial Hilbert bound alone now suffices for transfer. -/
theorem extracted_transfer_ge_102 {r : ℕ} (S : SaturatedTheoremKData 9 r)
    (hr : r ≤ 93)
    (hMon : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece S.I S.N le_rfl)) ⟨6, by have := S.hN; omega⟩).card) :
    102 ≤ r := by
  exact sextic_nine_transfer_of_realizes S.hN S.I (extracted_graded S)
    (extracted_hilbert_le S) (extracted_six_rank S hr) (extracted_six_apolar S)
    hMon (saturatedIdeal S) (coordinateSaturation_saturated _)
    (extracted_realizes_satAt S)

/-- Exclusion with exactly the outstanding monomial stabilization premise. -/
theorem extracted_exclusion_of_monomial_bound {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (hr : r ≤ 93)
    (hMon : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece S.I S.N le_rfl)) ⟨6, by have := S.hN; omega⟩).card) :
    False := by
  have := extracted_transfer_ge_102 S hr hMon
  omega

/-- A conditional reduction, with the regularity bridge fully discharged.
The monomial bound in the premise still needs the W39 geometric argument. -/
theorem borderRank_ge_94_of_extracted_monomial_bound
    (hMon : ∀ r ≤ 93, ∀ S : SaturatedTheoremKData 9 r,
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece S.I S.N le_rfl))
          ⟨6, by have := S.hN; omega⟩).card)
    {r : ℕ} (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 9) ℂ 6)) : 94 ≤ r := by
  by_contra hn
  have hr : r ≤ 93 := by omega
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide : 2 ≤ 9) hb
  exact extracted_exclusion_of_monomial_bound S hr (hMon r hr S)

/-- Multiplying by one coordinate embeds each exponent layer in the next. -/
theorem orderedExp_card_mono {n a b : ℕ} (hn : 0 < n) (hab : a ≤ b) :
    Fintype.card (OrderedExp n a) ≤ Fintype.card (OrderedExp n b) := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact le_rfl
  | succ b ih =>
    by_cases h : a ≤ b
    · exact (ih h).trans (Fintype.card_le_of_injective
        (mulExponent (m := b) (⟨0, hn⟩ : Fin n)) (mulExponent_strictMono _).injective)
    · have : a = b + 1 := by omega
      subst a
      exact le_rfl

/-- A uniform cubic ambient bound, counting all nonsquarefree cubics. -/
theorem cubic_card_lower (n : ℕ) :
    n * n + Nat.choose n 3 ≤ Fintype.card (OrderedExp n 3) := by
  classical
  let v (p : Fin n × Fin n) (i : Fin n) : ℕ :=
    (if i = p.1 then 2 else 0) + (if i = p.2 then 1 else 0)
  let f (p : Fin n × Fin n) : OrderedExp n 3 :=
    ⟨fun i => ⟨v p i, by dsimp [v]; split_ifs <;> omega⟩, by
      change ∑ i, v p i = 3
      simp [v, Finset.sum_add_distrib]⟩
  have hns (p) : ¬ isSquarefreeExp (f p) := by
    intro h
    have hi := h p.1
    change v p p.1 ≤ 1 at hi
    simp only [v, ite_true] at hi
    split_ifs at hi <;> omega
  have hf : Function.Injective f := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ h
    have hi : i = i' := by
      have he := congrArg (fun α : OrderedExp n 3 => (α.val i).val) h
      change v (i, j) i = v (i', j') i at he
      dsimp [v] at he
      split_ifs at he <;> omega
    subst i'
    have hj : j = j' := by
      have he := congrArg (fun α : OrderedExp n 3 => (α.val j).val) h
      change v (i, j) j = v (i, j') j at he
      dsimp [v] at he
      split_ifs at he <;> omega
    exact Prod.ext rfl hj
  have hc := Fintype.card_le_of_injective (fun p => (⟨f p, hns p⟩ :
    {α : OrderedExp n 3 // ¬ isSquarefreeExp α})) (fun _ _ h => hf (congrArg Subtype.val h))
  let e : {α : OrderedExp n 3 // isSquarefreeExp α} ≃ KSub n 3 :=
    squarefreeExpEquivKSub (by decide)
  let : Fintype {α : OrderedExp n 3 // isSquarefreeExp α} :=
    Fintype.ofEquiv (KSub n 3) e.symm
  have hs : Fintype.card {α : OrderedExp n 3 // isSquarefreeExp α} = Nat.choose n 3 :=
    (Fintype.card_congr e).trans (card_kSub n 3)
  have ht := Fintype.card_subtype_compl (fun α : OrderedExp n 3 => isSquarefreeExp α)
  simp only [Fintype.card_prod, Fintype.card_fin] at hc
  rw [hs] at ht
  have hle := Fintype.card_subtype_le (fun α : OrderedExp n 3 => isSquarefreeExp α)
  rw [hs] at hle
  omega

/-- The exact Hilbert plateau starts in degree three for ranks at most 93. -/
theorem extracted_hilbert_eq_rank {r : ℕ} (S : SaturatedTheoremKData 9 r)
    (hr : r ≤ 93) {d : ℕ} (hd : 3 ≤ d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 9 d ⧸ S.fullI d) = r := by
  rw [S.hilbert, min_eq_left]
  have hc : 93 ≤ Fintype.card (OrderedExp 9 3) := by
    have h := cubic_card_lower 9
    norm_num [Nat.choose] at h
    omega
  exact hr.trans (hc.trans (orderedExp_card_mono (by decide) hd))

/-- The Q-module quotient dimension in every degree, without a cutoff. -/
noncomputable def moduleDimension {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (Q (K := ℂ) 9 d ⧸ (S.fullI d).comap (Q (K := ℂ) 9 d).subtype)

/-- The dimension of the squarefree quotient `S/(I+Q)`. -/
noncomputable def squarefreeDimension {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) : ℕ :=
  Module.finrank ℂ (HomogPoly (K := ℂ) 9 d ⧸ (S.fullI d ⊔ Q (K := ℂ) 9 d))

/-- The dimension of the squarefree ideal `(I+Q)/Q`. -/
noncomputable def idealDimension {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) : ℕ :=
  Nat.choose 9 d - squarefreeDimension S d

/-- The squarefree quotient has dimension at most its ambient Boolean layer. -/
theorem squarefreeDimension_le_choose {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    squarefreeDimension S d ≤ Nat.choose 9 d := by
  have h := Submodule.finrank_mono
    (show Q (K := ℂ) 9 d ≤ S.fullI d ⊔ Q (K := ℂ) 9 d from le_sup_right)
  have hQ := (Q (K := ℂ) 9 d).finrank_quotient_add_finrank
  have hS := (S.fullI d ⊔ Q (K := ℂ) 9 d).finrank_quotient_add_finrank
  rw [finrank_quotient_Q_eq_choose] at hQ
  unfold squarefreeDimension
  omega

/-- No subtraction truncation occurs in the definition of the ideal dimension. -/
theorem idealDimension_add_squarefreeDimension {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    idealDimension S d + squarefreeDimension S d = Nat.choose 9 d := by
  exact Nat.sub_add_cancel (squarefreeDimension_le_choose S d)

/-- The exact sequence splits dimensions into the squarefree and Q parts. -/
theorem extracted_dimension_split {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    squarefreeDimension S d + moduleDimension S d =
      Module.finrank ℂ (HomogPoly (K := ℂ) 9 d ⧸ S.fullI d) := by
  exact sqfreeQuotientDim_add_qQuotientDim (N := d) le_rfl
    (fun m => S.fullI m.val)

/-- W39 equation (1), for the actual quotient dimensions in every degree
at least three. This bridge is unconditional. -/
theorem extracted_balance {r : ℕ} (S : SaturatedTheoremKData 9 r)
    (hr : r ≤ 93) {d : ℕ} (hd : 3 ≤ d) :
    r + idealDimension S d = Nat.choose 9 d + moduleDimension S d := by
  have hsplit := extracted_dimension_split S d
  rw [extracted_hilbert_eq_rank S hr hd] at hsplit
  have hb := idealDimension_add_squarefreeDimension S d
  omega

/-- The squarefree ideal dimension is bounded by the Boolean layer size. -/
theorem idealDimension_le_choose {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    idealDimension S d ≤ Nat.choose 9 d := Nat.sub_le _ _

/-- Cubic apolarity forces the entire original cubic piece into Q. -/
theorem extracted_cubic_le_Q {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    S.fullI 3 ≤ Q (K := ℂ) 9 3 := by
  rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (by decide) (by decide)]
  intro p hp
  exact (mem_apolarIdeal_iff _ p).mpr (S.apolar 3 (by decide) p hp)

/-- Thus the cubic squarefree ideal dimension vanishes exactly. -/
theorem extracted_idealDimension_three {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    idealDimension S 3 = 0 := by
  have he : squarefreeDimension S 3 = Nat.choose 9 3 := by
    unfold squarefreeDimension
    rw [sup_eq_right.mpr (extracted_cubic_le_Q S), finrank_quotient_Q_eq_choose]
  simp [idealDimension, he]

/-- The actual cubic Q-module dimension is the rank excess over 84. -/
theorem extracted_cubic_dimension {r : ℕ} (S : SaturatedTheoremKData 9 r)
    (hr : r ≤ 93) :
    moduleDimension S 3 = r - 84 ∧ moduleDimension S 3 ≤ 9 ∧ 84 ≤ r := by
  have h := extracted_balance S hr (d := 3) le_rfl
  rw [extracted_idealDimension_three] at h
  norm_num [Nat.choose] at h
  omega

/-- The sealed numerical lemma now applies to the actual dimensions once
the two still outstanding shadow and module-growth inequalities are supplied. -/
theorem extracted_M_lower_bounds (S : SaturatedTheoremKData 9 93)
    (hshadow : ∀ d, 3 ≤ d → d ≤ 5 →
      binomialShadow (idealDimension S d) (9 - d) ≤ idealDimension S (d + 1))
    (hgrowth : ∀ d, 3 ≤ d → d ≤ 5 →
      moduleDimension S (d + 1) ≤ LogBorder.macaulayUp (moduleDimension S d) (d - 2)) :
    15 ≤ moduleDimension S 4 ∧ 35 ≤ moduleDimension S 5 ∧ 65 ≤ moduleDimension S 6 := by
  exact sigma69_rank93_M_lower_bounds (moduleDimension S) (idealDimension S)
    (fun _ hd _ => extracted_balance S le_rfl hd)
    (idealDimension_le_choose S) hshadow hgrowth

/-- Initial degeneration of the actual intersection, preserving Q dimensions. -/
theorem extracted_initial_survivors {r : ℕ} (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    (Q_monoms 9 d \ leadingIndices (S.fullI d ⊓ Q (K := ℂ) 9 d)).card =
      moduleDimension S d := by
  have he : coordinateIntersection (S.fullI d) (Q_monoms 9 d) =
      (S.fullI d).comap (Q (K := ℂ) 9 d).subtype := by
    change (S.fullI d ⊓ Q (K := ℂ) 9 d).comap (Q (K := ℂ) 9 d).subtype = _
    ext p
    exact and_iff_left p.property
  have h := initial_intersection_survivors (S.fullI d) (Q_monoms 9 d)
  change (Q_monoms 9 d \ leadingIndices (S.fullI d ⊓ Q (K := ℂ) 9 d)).card =
    Module.finrank ℂ (Q (K := ℂ) 9 d ⧸ coordinateIntersection (S.fullI d) (Q_monoms 9 d)) at h
  rw [he] at h
  exact h

/-- Partitions with fixed length, retaining zero rows like `rowProfile`. -/
def weakPartitions : ℕ → ℕ → ℕ → List (List ℕ)
  | t, _, 0 => if t = 0 then [[]] else []
  | t, top, fuel + 1 =>
      (List.range (min t top + 1)).flatMap fun x =>
        (weakPartitions (t - x) x fuel).map (x :: ·)

/-- Completeness of the fixed-length partition enumeration. -/
theorem weakPartitions_complete {fuel t top : ℕ} (a : List ℕ)
    (hsum : a.sum = t) (hlen : a.length = fuel)
    (htop : ∀ x ∈ a, x ≤ top) (hsort : a.Pairwise (· ≥ ·)) :
    a ∈ weakPartitions t top fuel := by
  induction fuel generalizing t top a with
  | zero =>
    have ha : a = [] := List.length_eq_zero_iff.mp hlen
    subst a
    simp only [List.sum_nil] at hsum
    subst t
    simp [weakPartitions]
  | succ fuel ih =>
    cases a with
    | nil => simp at hlen
    | cons x xs =>
      have hxt : x ≤ top := htop x (by simp)
      have hxs : xs.sum + x = t := by simpa [Nat.add_comm] using hsum
      apply List.mem_flatMap.mpr
      refine ⟨x, List.mem_range.mpr (by omega), ?_⟩
      apply List.mem_map.mpr
      refine ⟨xs, ?_, rfl⟩
      exact ih xs (by omega) (by simpa using hlen)
        (fun y hy => (List.pairwise_cons.mp hsort).1 y hy)
        (List.pairwise_cons.mp hsort).2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- The full nine-row sieve. Zeros are essential for matching the actual
profile API; the short lists `[9]` and `[8,1]` have the wrong length. -/
theorem weak_profile_sieve :
    ∀ a ∈ weakPartitions 9 9 9,
      (35 ≤ profileCapacity 5 a ∧ 65 ≤ profileCapacity 6 a) ↔
        (a = [9, 0, 0, 0, 0, 0, 0, 0, 0] ∨
         a = [8, 1, 0, 0, 0, 0, 0, 0, 0]) := by
  decide

/-- Row sizes are bounded by the number of variable labels. -/
theorem rowSize_le_nine (L : Set (Monomial 9)) (i : Fin 9) : rowSize L i ≤ 9 := by
  classical
  exact Finset.card_le_univ _

/-- Apply the sieve directly to the full profile, using actual survivor
counts. Identifying those counts with module dimensions is a separate input. -/
theorem rowProfile_exclusion (L : Set (Monomial 9)) (hL : UpperClosed L)
    (hsum : (rowProfile L).sum = 9)
    (h5 : 35 ≤ ((survivors (fullLayer 9 5) L).filter (fun m => ∃ i, 2 ≤ m i)).card)
    (h6 : 65 ≤ ((survivors (fullLayer 9 6) L).filter (fun m => ∃ i, 2 ≤ m i)).card) :
    rowProfile L = [9, 0, 0, 0, 0, 0, 0, 0, 0] ∨
      rowProfile L = [8, 1, 0, 0, 0, 0, 0, 0, 0] := by
  have hmem : rowProfile L ∈ weakPartitions 9 9 9 := by
    apply weakPartitions_complete _ hsum (rowProfile_length L) _ (rowProfile_sorted L)
    intro x hx
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hx
    exact rowSize_le_nine L i
  exact (weak_profile_sieve _ hmem).mp
    ⟨h5.trans (card_nonSquarefree_survivors_le_profileCapacity_nine L hL),
     h6.trans (card_nonSquarefree_survivors_le_profileCapacity_nine L hL)⟩

/-- Direct transfer on the genuine saturation: a degree-six lower bound
of `r` suffices, without any identification of initial saturations. -/
theorem extracted_exclusion_of_saturated_six_bound {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (hr : r ≤ 93)
    (hlower : r ≤ Module.finrank ℂ
      (HomogPoly (K := ℂ) 9 6 ⧸ degPiece S.J 6 S.hN)) : False := by
  have hle : degPiece S.I 6 S.hN ≤ degPiece S.J 6 S.hN := by
    intro p hp
    exact le_coordinateSaturation _
      ((fullPolyIdeal_realizes S.fullI S.fullGraded 6 p).mpr hp)
  have hI := (degPiece S.I 6 S.hN).finrank_quotient_add_finrank
  have hJ := (degPiece S.J 6 S.hN).finrank_quotient_add_finrank
  have h6 := extracted_six_rank S hr
  have he : degPiece S.I 6 S.hN = degPiece S.J 6 S.hN :=
    Submodule.eq_of_le_of_finrank_le hle (by omega)
  have hap : ∀ p ∈ degPiece S.J 6 S.hN, ∀ β : OrderedExp 9 0,
      apolarPair p (esymm (Fin 9) ℂ 6) β = 0 := by
    rw [← he]
    exact extracted_six_apolar S
  have hlow := even_apolar_saturated_lower_bound (k := 3) (n := 9)
    (by decide) (by decide) S.hN S.J (polyIdealPiece_graded (saturatedIdeal S))
    hap S.c S.quadric
  have hval : (∑ j ∈ Finset.range 3,
      catalecticantRankEsymm 9 6 (2 * j + 1)) = 102 := by decide
  rw [hval] at hlow
  have hbound := extracted_saturated_hilbert_le S ⟨5, by have := S.hN; omega⟩
  change Module.finrank ℂ
    (HomogPoly (K := ℂ) 9 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ≤ r at hbound
  have : 102 ≤ r := hlow.trans hbound
  omega

/-!
## Exact remaining obligations

The final public unconditional theorem is deliberately absent. To complete
W39 using the lemmas above, one still needs the following results.

* Prove the shadow premise of `extracted_M_lower_bounds` for the actual
  `idealDimension`. The squarefree-face downset statements do not themselves
  identify the greedy binomial shadow value with a colex shadow cardinality.
* Prove its Q-module Macaulay growth premise. The arbitrary-degree growth
  interface in `MacaulayArbitraryDegreeSealed` still takes compression as an
  input; `QModuleMacaulayGrowth` supplies compatibility, not that inequality.
* Assemble the compatible degreewise initial intersections into an upper
  closed exponent set, and identify its cubic row sum and higher survivor
  cardinalities with the dimensions used above. The degreewise Hilbert
  preservation is `extracted_initial_survivors`; the capacity comparison and
  nine-row sieve can then be applied by `rowProfile_exclusion`.
* From either surviving cubic profile construct finite local downsets for
  the monomial saturation, identify their homogenized standards with the
  global homogeneous Hilbert function, and transfer the resulting degree-six
  bound to the actual saturation. The precise sufficient target is
  `r ≤ finrank ℂ (HomogPoly 9 6 / degPiece S.J 6 S.hN)`, the premise of
  `extracted_exclusion_of_saturated_six_bound`. Alternatively prove the
  monomial bound in `extracted_exclusion_of_monomial_bound`.

The two short surviving profiles refer to positive rows. Their counterparts
for the checked-in `rowProfile` API are the padded lists in
`rowProfile_exclusion`. Neither geometric stabilization nor either growth
inequality is assumed as a new axiom in this module.
-/


end WaringEsymm4.SexticNineUnconditional94
