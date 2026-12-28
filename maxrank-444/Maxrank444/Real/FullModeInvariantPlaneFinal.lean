module

public import Maxrank444.Real.FullModeInvariantPlaneComplete
public import Maxrank444.Real.FullModeInvariantPlaneSealed
public import Maxrank444.Real.SingularPlaneRank3Classification
import Mathlib.Tactic

/-!
# Further compression reductions

The general three-by-two zero-block bound and its transpose are proved here,
including the spatial and slice normalizations. The singular-space
classification remains a separate obligation.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Extend a change of the three plane coordinates by fixing the fourth. -/
public def finalExtendPlaneMap (Q : Matrix (Fin 3) (Fin 3) ℝ) : BorderMatrix4 :=
  !![Q 0 0, Q 0 1, Q 0 2, 0;
     Q 1 0, Q 1 1, Q 1 2, 0;
     Q 2 0, Q 2 1, Q 2 2, 0;
     0, 0, 0, 1]

/-- Slice action of the extended map. -/
public def finalPlaneMap (Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  fun k ↦ ∑ l, finalExtendPlaneMap Q k l • T l

public theorem finalPlaneMap_fourth (Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4) : finalPlaneMap Q T 3 = T 3 := by
  simp [finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four]

public theorem finalPlaneMap_plane (Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4) (k : Fin 3) :
    finalPlaneMap Q T k.castSucc = ∑ l : Fin 3, Q k l • T l.castSucc := by
  fin_cases k <;>
    simp [finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four, Fin.sum_univ_three]

public theorem finalExtendPlaneMap_mul (P Q : Matrix (Fin 3) (Fin 3) ℝ) :
    finalExtendPlaneMap (P * Q) = finalExtendPlaneMap P * finalExtendPlaneMap Q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [finalExtendPlaneMap, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.sum_univ_three]

public theorem finalExtendPlaneMap_one :
    finalExtendPlaneMap (1 : Matrix (Fin 3) (Fin 3) ℝ) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem finalPlaneMap_comp (P Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4) :
    finalPlaneMap P (finalPlaneMap Q T) = finalPlaneMap (P * Q) T := by
  ext k i j
  simp only [finalPlaneMap, finalExtendPlaneMap_mul, Matrix.sum_apply,
    Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply,
    Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  congr 1
  ext l
  congr 1
  ext m
  ring

public theorem finalPlaneMap_one (T : Tensor3 ℝ 4 4 4) :
    finalPlaneMap 1 T = T := by
  funext k
  simp [finalPlaneMap, finalExtendPlaneMap_one, Matrix.one_apply, ite_smul]

/-- An explicit inverse of the plane map suffices to recover the rank bound. -/
public theorem finalPlaneMap_hasRankLe_iff (P Q : Matrix (Fin 3) (Fin 3) ℝ)
    (hPQ : P * Q = 1) (T : Tensor3 ℝ 4 4 4) (r : ℕ) :
    HasRankLe (finalPlaneMap Q T) r ↔ HasRankLe T r := by
  constructor
  · intro h
    have hm := hasRankLe_slice_map (finalExtendPlaneMap P) h
    change HasRankLe (finalPlaneMap P (finalPlaneMap Q T)) r at hm
    simpa only [finalPlaneMap_comp, hPQ, finalPlaneMap_one] using hm
  · exact hasRankLe_slice_map (finalExtendPlaneMap Q)

/-- Every full-column-rank border has a plane-coordinate normalization.
The spatial coordinates are fixed throughout this operation. -/
public theorem finalTwoColumn_normalization (R : Matrix (Fin 3) (Fin 2) ℝ)
    (hr : R.rank = 2) :
    ∃ P Q : Matrix (Fin 3) (Fin 3) ℝ, P * Q = 1 ∧
      ∀ i j, (Q * R) i j = if i = j.castSucc then 1 else 0 := by
  classical
  have hi : LinearIndependent ℝ R.col := by
    apply linearIndependent_iff_card_eq_finrank_span.mpr
    simpa only [Fintype.card_fin, Set.finrank, ← Matrix.rank_eq_finrank_span_cols]
      using hr.symm
  obtain ⟨v, hv⟩ := exists_linearIndependent_snoc_of_lt_finrank hi (by simp)
  let β := basisOfPiSpaceOfLinearIndependent hv
  let b := Pi.basisFun ℝ (Fin 3)
  refine ⟨b.toMatrix β, β.toMatrix b, b.toMatrix_mul_toMatrix_flip β, ?_⟩
  intro i j
  rw [basis_toMatrix_basisFun_mul]
  have hj : R.col j = β j.castSucc := by
    simp [β, coe_basisOfPiSpaceOfLinearIndependent]
  simp [hj, Module.Basis.repr_self, Finsupp.single_apply, eq_comm]

/-- The zero rectangle is preserved by every plane-coordinate change. -/
public theorem finalPlaneMap_zeroBlock (Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0) :
    ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      finalPlaneMap Q T k.castSucc i j = 0 := by
  intro k i j hi hj
  rw [finalPlaneMap_plane]
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, hz _ i j hi hj,
    mul_zero, Finset.sum_const_zero]

/-- The border undergoes exactly the same three-dimensional slice action. -/
public theorem finalPlaneMap_border (Q : Matrix (Fin 3) (Fin 3) ℝ)
    (T : Tensor3 ℝ 4 4 4) :
    sealedCompressionBorder (finalPlaneMap Q T) = Q * sealedCompressionBorder T := by
  ext k j
  fin_cases j <;>
    simp [sealedCompressionBorder, finalPlaneMap_plane, Matrix.mul_apply,
      Matrix.sum_apply, Matrix.smul_apply]

/-- Complementary compression with an arbitrary border and identity fourth
slice. Both possible border ranks are covered. -/
public theorem finalIdentityZeroBlock_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (hG : T 3 = 1) : HasRankLe T 8 := by
  by_cases hr : (sealedCompressionBorder T).rank ≤ 1
  · exact sealedDependentCompression_hasRankLe_eight T hz hr
  · have hb := Matrix.rank_le_card_width (sealedCompressionBorder T)
    have he : (sealedCompressionBorder T).rank = 2 := by
      simp only [Fintype.card_fin] at hb
      omega
    obtain ⟨P, Q, hPQ, hn⟩ := finalTwoColumn_normalization _ he
    apply (finalPlaneMap_hasRankLe_iff P Q hPQ T 8).mp
    apply sealedCompression_hasRankLe_eight (finalPlaneMap Q T)
      (finalPlaneMap_zeroBlock Q T hz)
    · intro k
      have he := congrArg (fun M : Matrix (Fin 3) (Fin 2) ℝ ↦ M k 0)
        (finalPlaneMap_border Q T)
      simpa [sealedCompressionBorder, hn] using he
    · intro k
      have he := congrArg (fun M : Matrix (Fin 3) (Fin 2) ℝ ↦ M k 1)
        (finalPlaneMap_border Q T)
      simpa [sealedCompressionBorder, hn] using he
    · simpa only [finalPlaneMap_fourth] using hG

/-- The first three entries of the first two columns of the fourth slice. -/
public def finalFourthColumnBorder (G : BorderMatrix4) : Matrix (Fin 3) (Fin 2) ℝ :=
  fun i j ↦ G i.castSucc (j.castAdd 2)

/-- A dependent fourth border closes the incident compression directly. -/
public theorem finalIncidentZeroBlock_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0)
    (hr : (finalFourthColumnBorder (T 3)).rank ≤ 1) : HasRankLe T 8 := by
  obtain ⟨a, b, hn, he⟩ := twoColumn_rankOne_relation _ hr
  have hv : (![a, b, 0, 0] : Fin 4 → ℝ) ≠ 0 := by
    intro h
    rcases hn with ha | hb
    · exact ha (congrFun h 0)
    · exact hb (congrFun h 1)
  apply compression_image_line_hasRankLe_eight T ![a, b, 0, 0] hv (Pi.single 3 1)
  intro k
  refine ⟨T k 3 0 * a + T k 3 1 * b, ?_⟩
  have hall (i : Fin 3) : T k i.castSucc 0 * a + T k i.castSucc 1 * b = 0 := by
    by_cases hk : k.val < 3
    · have h0 := hz ⟨k.val, hk⟩ i.castSucc 0 i.isLt (by decide)
      have h1 := hz ⟨k.val, hk⟩ i.castSucc 1 i.isLt (by decide)
      simp only [Fin.castSucc_mk] at h0 h1
      rw [h0, h1]
      ring
    · have hk3 : k = 3 := by apply Fin.ext; simp; omega
      subst k
      simpa [finalFourthColumnBorder, mul_comm] using he i
  ext i
  fin_cases i
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 0
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 1
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 2
  · simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four]

/-- In the complementary branch, the two fourth-slice column images and
the output line extend to a common spatial basis in the required order. -/
public theorem finalComplementaryCompressionBasis (G : BorderMatrix4)
    (hr : (finalFourthColumnBorder G).rank = 2) :
    ∃ β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ),
      β 0 = G.col 0 ∧ β 1 = G.col 1 ∧ β 3 = Pi.single 3 1 := by
  classical
  have hi : LinearIndependent ℝ (finalFourthColumnBorder G).col := by
    apply linearIndependent_iff_card_eq_finrank_span.mpr
    simpa only [Fintype.card_fin, Set.finrank, ← Matrix.rank_eq_finrank_span_cols]
      using hr.symm
  let v : Fin 3 → Fin 4 → ℝ := ![G.col 0, G.col 1, Pi.single 3 1]
  have hv : LinearIndependent ℝ v := by
    apply Fintype.linearIndependent_iff.mpr
    intro a ha k
    have hab : ∑ j : Fin 2, (![a 0, a 1] : Fin 2 → ℝ) j •
        (finalFourthColumnBorder G).col j = 0 := by
      ext i
      have he := congrFun ha i.castSucc
      have hne : i.castSucc ≠ (3 : Fin 4) := ne_of_lt (Fin.castSucc_lt_last i)
      simpa [v, Fin.sum_univ_three, Fin.sum_univ_two, finalFourthColumnBorder,
        Matrix.col, hne] using he
    have hab0 := Fintype.linearIndependent_iff.mp hi _ hab 0
    have hab1 := Fintype.linearIndependent_iff.mp hi _ hab 1
    have ha0 : a 0 = 0 := by simpa using hab0
    have ha1 : a 1 = 0 := by simpa using hab1
    fin_cases k
    · exact ha0
    · exact ha1
    · simpa [v, Fin.sum_univ_three, ha0, ha1] using congrFun ha 3
  obtain ⟨w, hw⟩ := exists_linearIndependent_snoc_of_lt_finrank hv (by simp)
  let b := basisOfPiSpaceOfLinearIndependent hw
  refine ⟨b.reindex (Equiv.swap 2 3), ?_, ?_, ?_⟩ <;>
    simp [Module.Basis.reindex_apply, Equiv.swap_apply_def, b,
      coe_basisOfPiSpaceOfLinearIndependent, v]

/-- A general three-by-two zero rectangle with a regular fourth slice.
The fourth border determines whether the direct line shortcut or the
complementary spatial normalization applies. -/
public theorem generalZeroBlock_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (hG : IsUnit (T 3))
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc i j = 0) : HasRankLe T 8 := by
  classical
  by_cases hr : (finalFourthColumnBorder (T 3)).rank ≤ 1
  · exact finalIncidentZeroBlock_hasRankLe_eight T hz hr
  · have hb := Matrix.rank_le_card_width (finalFourthColumnBorder (T 3))
    have he : (finalFourthColumnBorder (T 3)).rank = 2 := by
      simp only [Fintype.card_fin] at hb
      omega
    obtain ⟨β, hβ0, hβ1, hβ3⟩ := finalComplementaryCompressionBasis (T 3) he
    have hd := (Matrix.isUnit_iff_isUnit_det (T 3)).mp hG
    let S : Tensor3 ℝ 4 4 4 := fun k ↦
      LinearMap.toMatrix β β (T k * (T 3)⁻¹).toLin'
    have hsG : S 3 = 1 := by
      dsimp only [S]
      rw [Matrix.mul_nonsing_inv _ hd, Matrix.toLin'_one, LinearMap.toMatrix_id]
    have hβ (j : Fin 2) : β (j.castAdd 2) =
        T 3 *ᵥ (Pi.single (j.castAdd 2) 1 : Fin 4 → ℝ) := by
      fin_cases j
      · simpa [Matrix.mulVec_single_one] using hβ0
      · simpa [Matrix.mulVec_single_one] using hβ1
    have hsZ : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
        S k.castSucc i j = 0 := by
      intro k i j hi hj
      have hj' : (⟨j.val, hj⟩ : Fin 2).castAdd 2 = j := rfl
      have hbj : β j = T 3 *ᵥ (Pi.single j 1 : Fin 4 → ℝ) := by
        simpa only [hj'] using hβ ⟨j.val, hj⟩
      have himage : (T k.castSucc * (T 3)⁻¹) *ᵥ β j = (T k.castSucc).col j := by
        rw [hbj, Matrix.mulVec_mulVec, Matrix.mul_assoc,
          Matrix.nonsing_inv_mul _ hd, Matrix.mul_one, Matrix.mulVec_single_one]
      have hcol : (T k.castSucc).col j = T k.castSucc 3 j • β 3 := by
        rw [hβ3]
        ext a
        fin_cases a
        · simp [Matrix.col, hz k 0 j (by decide) hj]
        · simp [Matrix.col, hz k 1 j (by decide) hj]
        · simp [Matrix.col, hz k 2 j (by decide) hj]
        · simp [Matrix.col]
      have hi3 : i ≠ (3 : Fin 4) := by intro h; subst i; norm_num at hi
      dsimp only [S]
      rw [LinearMap.toMatrix_apply, Matrix.toLin'_apply, himage, hcol, map_smul]
      simp [hi3]
    have hs := finalIdentityZeroBlock_hasRankLe_eight S hsZ hsG
    let b := Pi.basisFun ℝ (Fin 4)
    have hrec (k : Fin 4) :
        b.toMatrix β * S k * β.toMatrix b = T k * (T 3)⁻¹ := by
      dsimp only [S]
      rw [basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]
      exact LinearMap.toMatrix'_toLin' _
    have ht := hasRankLe_mul_right (T 3)
      (hasRankLe_mul_right (β.toMatrix b) (hasRankLe_mul_left (b.toMatrix β) hs))
    convert ht using 1
    funext k
    rw [hrec, Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hd, Matrix.mul_one]

/-- Transposition gives the two-by-three version without another normalization. -/
public theorem generalTransposeZeroBlock_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (hG : IsUnit (T 3))
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 2 → j.val < 3 →
      T k.castSucc i j = 0) : HasRankLe T 8 := by
  have hs := generalZeroBlock_hasRankLe_eight (fun k ↦ (T k).transpose)
    ((Matrix.isUnit_transpose _).mpr hG) (fun k i j hi hj ↦ hz k j i hj hi)
  simpa only [Matrix.transpose_transpose] using hasRankLe_transpose hs

/-- Row and column permutations preserve every tensor rank bound. -/
public theorem finalHasRankLe_reindex_iff (T : Tensor3 ℝ 4 4 4)
    (e f : Fin 4 ≃ Fin 4) (r : ℕ) :
    HasRankLe (fun k ↦ (T k).submatrix e f) r ↔ HasRankLe T r := by
  constructor
  · rintro ⟨u, v, w, h⟩
    refine ⟨fun l i ↦ u l (e.symm i), fun l j ↦ v l (f.symm j), w, ?_⟩
    intro k i j
    simpa only [Matrix.submatrix_apply, Equiv.apply_symm_apply] using
      h k (e.symm i) (f.symm j)
  · rintro ⟨u, v, w, h⟩
    exact ⟨fun l i ↦ u l (e i), fun l j ↦ v l (f j), w,
      fun k i j ↦ h k (e i) (f j)⟩

/-- A zero rectangle may occupy arbitrary permuted row and column positions. -/
public theorem finalPermutedZeroBlock_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (hG : IsUnit (T 3)) (e f : Fin 4 ≃ Fin 4)
    (hz : ∀ k : Fin 3, ∀ i j : Fin 4, i.val < 3 → j.val < 2 →
      T k.castSucc (e i) (f j) = 0) : HasRankLe T 8 := by
  apply (finalHasRankLe_reindex_iff T e f 8).mp
  exact generalZeroBlock_hasRankLe_eight _
    ((Matrix.isUnit_submatrix_equiv e f).mpr hG) hz

/-- The independent-row, one-dimensional-column normal form is closed in
both branches of its remaining alternating coefficient. -/
public theorem finalRankTwoRowBorderPlane_hasRankLe_eight
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0)
    (G : BorderMatrix4) (hG : IsUnit G) :
    HasRankLe (![rankTwoRowBorderPlane A B 1 0 0,
      rankTwoRowBorderPlane A B 0 1 0, rankTwoRowBorderPlane A B 0 0 1, G] :
      Tensor3 ℝ 4 4 4) 8 := by
  by_cases hc : A 2 0 = 0
  · let T : Tensor3 ℝ 4 4 4 :=
      ![rankTwoRowBorderPlane A B 1 0 0, rankTwoRowBorderPlane A B 0 1 0,
        rankTwoRowBorderPlane A B 0 0 1, G]
    have hz (k : Fin 3) (i : Fin 4) (hi : 1 ≤ i.val) :
        T k.castSucc i 0 = 0 ∧ T k.castSucc i 3 = 0 := by
      fin_cases k
      · exact rankTwoRowBorderPlane_zero_block A B h hc 1 0 0 i hi
      · exact rankTwoRowBorderPlane_zero_block A B h hc 0 1 0 i hi
      · exact rankTwoRowBorderPlane_zero_block A B h hc 0 0 1 i hi
    apply finalPermutedZeroBlock_hasRankLe_eight T hG (Equiv.swap 0 3) (Equiv.swap 1 3)
    intro k i j hi hj
    fin_cases i <;> fin_cases j <;> norm_num at *
    all_goals first | exact (hz k _ (by decide)).1 | exact (hz k _ (by decide)).2
  · exact rankTwoRowBorderPlane_nonzero_hasRankLe_eight A B h hc G

/-- Both one-dimensional borders are also closed once their common spatial
frame has been chosen. The determinant alternative supplies a zero rectangle. -/
public theorem finalRankOneRowBorderPlane_hasRankLe_eight
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (a b : ℝ)
    (h : ∀ t y z : ℝ, (rankOneRowBorderPlane A B a b t y z).det = 0)
    (G : BorderMatrix4) (hG : IsUnit G) :
    HasRankLe (![rankOneRowBorderPlane A B a b 1 0 0,
      rankOneRowBorderPlane A B a b 0 1 0,
      rankOneRowBorderPlane A B a b 0 0 1, G] : Tensor3 ℝ 4 4 4) 8 := by
  let T : Tensor3 ℝ 4 4 4 := ![rankOneRowBorderPlane A B a b 1 0 0,
    rankOneRowBorderPlane A B a b 0 1 0, rankOneRowBorderPlane A B a b 0 0 1, G]
  by_cases hn : a ≠ 0 ∨ b ≠ 0
  · obtain ⟨ha, hb⟩ := rankOneRowBorderPlane_entry_zero A B a b hn h
    rcases rankOneRowBorderPlane_entry_alternative A B a b hn h with
      ⟨ha12, hb12⟩ | ⟨ha20, hb20⟩
    · let e : Fin 4 ≃ Fin 4 := (Equiv.swap 0 1).trans (Equiv.swap 0 3)
      let f : Fin 4 ≃ Fin 4 := Equiv.swap 1 3
      apply (finalHasRankLe_reindex_iff T e f 8).mp
      apply generalTransposeZeroBlock_hasRankLe_eight _
        ((Matrix.isUnit_submatrix_equiv e f).mpr hG)
      intro k i j hi hj
      fin_cases k <;> fin_cases i <;> fin_cases j <;>
        simp_all [T, e, f, Equiv.swap_apply_def, Matrix.submatrix,
          rankOneRowBorderPlane, SingularThreeSpace.rankOneColumnMatrix]
    · apply finalPermutedZeroBlock_hasRankLe_eight T hG
        (Equiv.swap 0 3) (Equiv.swap 1 3)
      intro k i j hi hj
      fin_cases k <;> fin_cases i <;> fin_cases j <;>
        simp_all [T, Equiv.swap_apply_def, rankOneRowBorderPlane, SingularThreeSpace.rankOneColumnMatrix]
  · push Not at hn
    apply singularPlane_rank8Form_hasRankLe_eight T
    apply SingularPlaneRank8Form.commonCokernel (Pi.single 3 1)
    · intro hz
      have he := congrFun hz 3
      norm_num at he
    · intro k
      ext j
      fin_cases k <;> fin_cases j <;>
        simp [T, rankOneRowBorderPlane, SingularThreeSpace.rankOneColumnMatrix, hn.1, hn.2,
          Matrix.vecMul, dotProduct, Fin.sum_univ_four]

/-- Any counterexample of upper rank two must contain a rank-two member. -/
public theorem finalRankTwoCounterexample_witness
    (T : Tensor3 ℝ 4 4 4)
    (h : ∀ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank ≤ 2)
    (hn : ¬ HasRankLe T 8) :
    ∃ x y z : ℝ, (x • T 0 + y • T 1 + z • T 2).rank = 2 := by
  by_contra hw
  push Not at hw
  apply hn
  apply completeUpperRankOnePlane_hasRankLe_eight
  intro x y z
  have hb := h x y z
  have he := hw x y z
  omega

end Maxrank444.Real
