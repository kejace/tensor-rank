module

public import Maxrank444.Real.FullModeInvariantPlaneUnconditionalTheorem
import Mathlib.Tactic
import Mathlib.LinearAlgebra.CrossProduct

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix SingularThreeSpace

private abbrev V := Fin 3 → ℝ
private abbrev M := Matrix (Fin 3) (Fin 3) ℝ

private theorem cross_dependent (u v : V) (hu : u ≠ 0)
    (h : u ⨯₃ v = 0) : ∃ a : ℝ, v = a • u := by
  have hn : ¬ LinearIndependent ℝ ![u, v] := by
    simp only [← crossProduct_ne_zero_iff_linearIndependent, h, ne_eq,
      not_true_eq_false, not_false_eq_true]
  obtain ⟨a, ha⟩ := (not_forall_not.mp ((LinearIndependent.pair_iff' hu).not.mp hn))
  exact ⟨a, ha.symm⟩

private theorem orthogonal_frame (c u v : V) (hc : c ≠ 0)
    (hu : u ⨯₃ v ≠ 0) (hcu : c ⬝ᵥ u = 0) (hcv : c ⬝ᵥ v = 0) :
    IsUnit (Matrix.of ![c, u, v] : M) := by
  apply (Matrix.isUnit_iff_isUnit_det _).mpr
  apply isUnit_iff_ne_zero.mpr
  change Matrix.det ![c, u, v] ≠ 0
  rw [← triple_product_eq_det]
  intro hz
  have hx : c ⨯₃ (u ⨯₃ v) = 0 := by
    rw [cross_cross_eq_smul_sub_smul', hcv, dotProduct_comm u c, hcu]
    simp
  have hh := cross_dot_cross c (u ⨯₃ v) c (u ⨯₃ v)
  rw [hx, zero_dotProduct, hz, zero_mul, sub_zero] at hh
  exact (mul_ne_zero
    (fun h => hc (dotProduct_self_eq_zero.mp h))
    (fun h => hu (dotProduct_self_eq_zero.mp h))) hh.symm

private theorem frame_transport (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3)) (P : M) (hP : IsUnit P) :
    ∃ R : Tensor3 ℝ 4 4 4, R 0 = singularSliceRankThree ∧
      HasFrontalSingularPlane R ∧ IsUnit (R 3) ∧
      (HasRankLe R 8 → HasRankLe S 8) ∧
      (∀ k, rowBorder (R k) = rowBorder (S k) ᵥ* P⁻¹) ∧
      (∀ k, columnBorder (R k) = P *ᵥ columnBorder (S k)) := by
  let L := finalExtendPlaneMap P
  let W := finalExtendPlaneMap P⁻¹
  have hd := (Matrix.isUnit_iff_isUnit_det P).mp hP
  have hLW : L * W = 1 := by
    rw [← finalExtendPlaneMap_mul, Matrix.mul_nonsing_inv P hd,
      finalExtendPlaneMap_one]
  have hWL : W * L = 1 := by
    rw [← finalExtendPlaneMap_mul, Matrix.nonsing_inv_mul P hd,
      finalExtendPlaneMap_one]
  have hL : IsUnit L := isUnit_iff_exists_inv.mpr ⟨W, hLW⟩
  have hW : IsUnit W := isUnit_iff_exists_inv.mpr ⟨L, hWL⟩
  let R : Tensor3 ℝ 4 4 4 := fun k => L * S k * W
  refine ⟨R, ?_, singularPlane_mul_left_right S hs L W,
    (hL.mul hG).mul hW,
    (theoremSpatial_hasRankLe_iff S L W hL hW 8).mp, ?_, ?_⟩
  · have he : L * singularSliceRankThree = singularSliceRankThree * L := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [L, finalExtendPlaneMap, singularSliceRankThree, Matrix.mul_apply,
          Fin.sum_univ_four]
    change L * S 0 * W = _
    rw [h0, he, Matrix.mul_assoc, hLW, Matrix.mul_one]
  · intro k
    ext j
    fin_cases j <;>
      simp [R, L, W, rowBorder, finalExtendPlaneMap, Matrix.mul_apply,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
  · intro k
    ext i
    fin_cases i <;>
      simp [R, L, W, columnBorder, finalExtendPlaneMap, Matrix.mul_apply,
        Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem scale_transport (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3)) (a : ℝ) (ha : a ≠ 0) :
    ∃ R : Tensor3 ℝ 4 4 4, R 0 = singularSliceRankThree ∧
      HasFrontalSingularPlane R ∧ IsUnit (R 3) ∧
      (HasRankLe R 8 → HasRankLe S 8) ∧
      (∀ k, rowBorder (R k) = rowBorder (S k)) ∧
      (∀ k, columnBorder (R k) = a • columnBorder (S k)) := by
  let W : BorderMatrix4 := Matrix.diagonal ![1, 1, 1, a]
  have hW : IsUnit W := by
    apply (Matrix.isUnit_iff_isUnit_det _).mpr
    simpa [W, Matrix.det_diagonal, Fin.prod_univ_four] using isUnit_iff_ne_zero.mpr ha
  let R : Tensor3 ℝ 4 4 4 := fun k => S k * W
  refine ⟨R, ?_, ?_, hG.mul hW, ?_, ?_, ?_⟩
  · change S 0 * W = _
    rw [h0]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [W, singularSliceRankThree]
  · simpa only [Matrix.one_mul] using singularPlane_mul_left_right S hs 1 W
  · simpa only [Matrix.one_mul] using
      (theoremSpatial_hasRankLe_iff S 1 W isUnit_one hW 8).mp
  · intro k
    ext j
    fin_cases j <;> simp [R, W, rowBorder]
  · intro k
    ext i
    fin_cases i <;> simp [R, W, columnBorder, mul_comm]

private theorem canonical_alternating (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hr1 : rowBorder (S 1) = ![1, 0, 0])
    (hr2 : rowBorder (S 2) = ![0, 1, 0])
    (hc1 : columnBorder (S 1) = ![0, -1, 0])
    (hc2 : columnBorder (S 2) = ![1, 0, 0]) : HasRankLe S 8 := by
  let A : M := (S 1).submatrix Fin.castSucc Fin.castSucc
  let B : M := (S 2).submatrix Fin.castSucc Fin.castSucc
  have h11 : S 1 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 1 0
  have h22 : S 2 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 0 1
  have he (t y z : ℝ) : t • S 0 + y • S 1 + z • S 2 =
      normalizedAlternatingBorderPlane A B t y z := by
    have hr1' (j : Fin 3) := congrFun hr1 j
    have hr2' (j : Fin 3) := congrFun hr2 j
    have hc1' (i : Fin 3) := congrFun hc1 i
    have hc2' (i : Fin 3) := congrFun hc2 i
    simp only [rowBorder, columnBorder] at hr1' hr2' hc1' hc2'
    simp only [Fin.forall_fin_succ] at hr1' hr2' hc1' hc2'
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp_all [A, B, normalizedAlternatingBorderPlane, singularSliceRankThree,
        Matrix.submatrix]
  have hb := normalizedAlternatingBorderPlane_hasRankLe_eight A B
    (fun t y z => by rw [← he]; exact hs t y z) (S 3)
  simp only [← he, one_smul, zero_smul, add_zero, zero_add] at hb
  convert hb using 1
  funext k
  fin_cases k <;> rfl

private theorem canonical_one_column_one_row (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3)) (a b : ℝ)
    (hr1 : rowBorder (S 1) = ![0, a, 0])
    (hr2 : rowBorder (S 2) = ![0, b, 0])
    (hc1 : columnBorder (S 1) = ![1, 0, 0])
    (hc2 : columnBorder (S 2) = 0) : HasRankLe S 8 := by
  let A : M := (S 1).submatrix Fin.castSucc Fin.castSucc
  let B : M := (S 2).submatrix Fin.castSucc Fin.castSucc
  have h11 : S 1 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 1 0
  have h22 : S 2 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 0 1
  have he (t y z : ℝ) : t • S 0 + y • S 1 + z • S 2 =
      rankOneRowBorderPlane A B a b t y z := by
    have hr1' (j : Fin 3) := congrFun hr1 j
    have hr2' (j : Fin 3) := congrFun hr2 j
    have hc1' (i : Fin 3) := congrFun hc1 i
    have hc2' (i : Fin 3) := congrFun hc2 i
    simp only [rowBorder, columnBorder] at hr1' hr2' hc1' hc2'
    simp only [Fin.forall_fin_succ] at hr1' hr2' hc1' hc2'
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp_all [A, B, rankOneRowBorderPlane, rankOneColumnMatrix, singularSliceRankThree,
        Matrix.submatrix] <;> ring
  have hb := finalRankOneRowBorderPlane_hasRankLe_eight A B a b
    (fun t y z => by rw [← he]; exact hs t y z) (S 3) hG
  simp only [← he, one_smul, zero_smul, add_zero, zero_add] at hb
  convert hb using 1
  funext k
  fin_cases k <;> rfl

private theorem canonical_one_column_two_rows (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3))
    (hr1 : rowBorder (S 1) = ![0, 1, 0])
    (hr2 : rowBorder (S 2) = ![0, 0, 1])
    (hc1 : columnBorder (S 1) = ![1, 0, 0])
    (hc2 : columnBorder (S 2) = 0) : HasRankLe S 8 := by
  let A : M := (S 1).submatrix Fin.castSucc Fin.castSucc
  let B : M := (S 2).submatrix Fin.castSucc Fin.castSucc
  have h11 : S 1 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 1 0
  have h22 : S 2 3 3 = 0 := by
    simpa using (theoremRankThree_borderIdentities S h0 hs).1 0 1
  have he (t y z : ℝ) : t • S 0 + y • S 1 + z • S 2 =
      rankTwoRowBorderPlane A B t y z := by
    have hr1' (j : Fin 3) := congrFun hr1 j
    have hr2' (j : Fin 3) := congrFun hr2 j
    have hc1' (i : Fin 3) := congrFun hc1 i
    have hc2' (i : Fin 3) := congrFun hc2 i
    simp only [rowBorder, columnBorder] at hr1' hr2' hc1' hc2'
    simp only [Fin.forall_fin_succ] at hr1' hr2' hc1' hc2'
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp_all [A, B, rankTwoRowBorderPlane, rankOneColumnMatrix, singularSliceRankThree,
        Matrix.submatrix] <;> ring
  have hb := finalRankTwoRowBorderPlane_hasRankLe_eight A B
    (fun t y z => by rw [← he]; exact hs t y z) (S 3) hG
  simp only [← he, one_smul, zero_smul, add_zero, zero_add] at hb
  convert hb using 1
  funext k
  fin_cases k <;> rfl

private theorem row_inverse (P : M) (hP : IsUnit P) (i : Fin 3) :
    P i ᵥ* P⁻¹ = (1 : M) i := by
  ext j
  change (P * P⁻¹) i j = _
  rw [Matrix.mul_nonsing_inv P ((Matrix.isUnit_iff_isUnit_det P).mp hP)]

private theorem framed_column (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3)) (P : M) (hP : IsUnit P) (d : ℝ) (hd : d ≠ 0)
    (hc : P *ᵥ columnBorder (S 1) = ![d, 0, 0])
    (hz : columnBorder (S 2) = 0)
    (hr : (∃ a b : ℝ, rowBorder (S 1) ᵥ* P⁻¹ = ![0, a, 0] ∧
        rowBorder (S 2) ᵥ* P⁻¹ = ![0, b, 0]) ∨
      (rowBorder (S 1) ᵥ* P⁻¹ = ![0, 1, 0] ∧
        rowBorder (S 2) ᵥ* P⁻¹ = ![0, 0, 1])) : HasRankLe S 8 := by
  obtain ⟨R, hR0, hRs, hRG, hback, hrr, hrc⟩ := frame_transport S h0 hs hG P hP
  obtain ⟨U, hU0, hUs, hUG, hback', hur, huc⟩ :=
    scale_transport R hR0 hRs hRG d⁻¹ (inv_ne_zero hd)
  have hc1 : columnBorder (U 1) = ![1, 0, 0] := by
    rw [huc, hrc, hc]
    ext i
    fin_cases i <;> simp [hd]
  have hc2 : columnBorder (U 2) = 0 := by rw [huc, hrc, hz]; simp
  apply hback ∘ hback'
  rcases hr with ⟨a, b, h1, h2⟩ | ⟨h1, h2⟩
  · exact canonical_one_column_one_row U hU0 hUs hUG a b
      (by rw [hur, hrr, h1]) (by rw [hur, hrr, h2]) hc1 hc2
  · exact canonical_one_column_two_rows U hU0 hUs hUG
      (by rw [hur, hrr, h1]) (by rw [hur, hrr, h2]) hc1 hc2

private theorem single_column (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3)) (hc : columnBorder (S 1) ≠ 0)
    (hz : columnBorder (S 2) = 0) : HasRankLe S 8 := by
  let c := columnBorder (S 1)
  let r := rowBorder (S 1)
  let s := rowBorder (S 2)
  have hp : SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hs t y z
  obtain ⟨h1, h2⟩ := rankOne_column_orthogonality _ _ hp c 1 0
    (Or.inl one_ne_zero) (by simp [c]) (by simp [hz])
  change r ⬝ᵥ c = 0 at h1
  change s ⬝ᵥ c = 0 at h2
  have hcc : c ⬝ᵥ c ≠ 0 := fun h => hc (dotProduct_self_eq_zero.mp h)
  by_cases hi : r ⨯₃ s ≠ 0
  · let P : M := Matrix.of ![c, r, s]
    have hP : IsUnit P := orthogonal_frame c r s hc hi
      (by rw [dotProduct_comm]; exact h1) (by rw [dotProduct_comm]; exact h2)
    apply framed_column S h0 hs hG P hP (c ⬝ᵥ c) hcc
    · change P *ᵥ c = _
      ext i
      fin_cases i
      · rfl
      · exact h1
      · exact h2
    · exact hz
    · right
      constructor
      · convert row_inverse P hP 1 using 1 <;> ext j <;> fin_cases j <;> rfl
      · convert row_inverse P hP 2 using 1 <;> ext j <;> fin_cases j <;> rfl
  · push Not at hi
    by_cases hr : r = 0 ∧ s = 0
    · exact normalizedRankThree_of_zeroRowBorders S h0 hs hr.1 hr.2
    obtain ⟨v, hv, a, b, hra, hrb⟩ : ∃ v : V, v ≠ 0 ∧
        ∃ a b : ℝ, r = a • v ∧ s = b • v := by
      by_cases hrr : r = 0
      · exact ⟨s, fun h => hr ⟨hrr, h⟩, 0, 1, by simp [hrr], by simp⟩
      · obtain ⟨b, hb⟩ := cross_dependent r s hrr hi
        exact ⟨r, hrr, 1, b, by simp, hb⟩
    have hcv : c ⬝ᵥ v = 0 := by
      rcases eq_or_ne a 0 with ha | ha
      · have hb : b ≠ 0 := by
          intro hb
          exact hr ⟨by simp [hra, ha], by simp [hrb, hb]⟩
        rw [hrb, smul_dotProduct, smul_eq_mul] at h2
        rw [dotProduct_comm]
        exact (mul_eq_zero.mp h2).resolve_left hb
      · rw [hra, smul_dotProduct, smul_eq_mul] at h1
        rw [dotProduct_comm]
        exact (mul_eq_zero.mp h1).resolve_left ha
    let P : M := Matrix.of ![c, v, c ⨯₃ v]
    have hP : IsUnit P := by
      apply (Matrix.isUnit_iff_isUnit_det P).mpr
      apply isUnit_iff_ne_zero.mpr
      have he : P.det = (c ⬝ᵥ c) * (v ⬝ᵥ v) := by
        change Matrix.det ![c, v, c ⨯₃ v] = _
        rw [← triple_product_eq_det, ← triple_product_permutation (c ⨯₃ v) c v,
          cross_dot_cross, hcv]
        simp
      rw [he]
      exact mul_ne_zero hcc (fun h => hv (dotProduct_self_eq_zero.mp h))
    apply framed_column S h0 hs hG P hP (c ⬝ᵥ c) hcc
    · change P *ᵥ c = _
      ext i
      fin_cases i
      · rfl
      · exact (dotProduct_comm v c).trans hcv
      · exact (dotProduct_comm (c ⨯₃ v) c).trans (dot_self_cross c v)
    · exact hz
    · left
      have he : v ᵥ* P⁻¹ = ![0, 1, 0] := by
        convert row_inverse P hP 1 using 1 <;> ext j <;> fin_cases j <;> rfl
      refine ⟨a, b, ?_, ?_⟩
      · change r ᵥ* P⁻¹ = _
        rw [hra, Matrix.smul_vecMul, he]
        ext i
        fin_cases i <;> simp
      · change s ᵥ* P⁻¹ = _
        rw [hrb, Matrix.smul_vecMul, he]
        ext i
        fin_cases i <;> simp

private theorem column_dependent (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3))
    (hh : columnBorder (S 1) ⨯₃ columnBorder (S 2) = 0) : HasRankLe S 8 := by
  by_cases h1 : columnBorder (S 1) = 0
  · by_cases h2 : columnBorder (S 2) = 0
    · exact normalizedRankThree_of_zeroColumnBorders S h0 hs h1 h2
    let Q : M := !![1, 0, 0; 0, 0, 1; 0, 1, 0]
    have hQQ : Q * Q = 1 := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        norm_num [Q, Matrix.mul_apply, Fin.sum_univ_three]
    let R := finalPlaneMap Q S
    have he : R = ![S 0, S 2, S 1, S 3] := by
      ext k i j
      fin_cases k <;> simp [R, Q, finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four]
    apply (finalPlaneMap_hasRankLe_iff Q Q hQQ S 8).mp
    exact single_column R (by simpa [he] using h0)
      (theoremPlaneMap_singular Q S hs) (by simpa [he] using hG)
      (by simpa [he] using h2) (by simpa [he] using h1)
  · obtain ⟨b, hb⟩ := cross_dependent _ _ h1 hh
    let Q : M := !![1, 0, 0; 0, 1, 0; 0, -b, 1]
    let P : M := !![1, 0, 0; 0, 1, 0; 0, b, 1]
    have hPQ : P * Q = 1 := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [P, Q, Matrix.mul_apply, Fin.sum_univ_three]
    let R := finalPlaneMap Q S
    have he : R = ![S 0, S 1, -b • S 1 + S 2, S 3] := by
      ext k i j
      fin_cases k <;> simp [R, Q, finalPlaneMap, finalExtendPlaneMap, Fin.sum_univ_four]
    apply (finalPlaneMap_hasRankLe_iff P Q hPQ S 8).mp
    apply single_column R (by simpa [he] using h0)
      (theoremPlaneMap_singular Q S hs) (by simpa [he] using hG)
      (by simpa [he] using h1)
    ext i
    have hi := congrFun hb i
    change S 2 i.castSucc 3 = b * S 1 i.castSucc 3 at hi
    simp [he, columnBorder, hi]

private theorem mixed_nonzero (S : Tensor3 ℝ 4 4 4)
    (h0 : S 0 = singularSliceRankThree) (hs : HasFrontalSingularPlane S)
    (hG : IsUnit (S 3))
    (hn : rowBorder (S 1) ⬝ᵥ columnBorder (S 2) ≠ 0) : HasRankLe S 8 := by
  let r := rowBorder (S 1)
  let s := rowBorder (S 2)
  let c := columnBorder (S 1)
  let d := columnBorder (S 2)
  let a := r ⬝ᵥ d
  have ha : a ≠ 0 := hn
  have hp : SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hs t y z
  obtain ⟨hrc, hsd, hm⟩ := border_pairing_coefficients _ _ hp
  change r ⬝ᵥ c = 0 at hrc
  change s ⬝ᵥ d = 0 at hsd
  have hsc : s ⬝ᵥ c = -a := by change r ⬝ᵥ d + s ⬝ᵥ c = 0 at hm; dsimp [a]; linarith
  let P : M := Matrix.of ![r, s, c ⨯₃ d]
  have hP : IsUnit P := by
    apply (Matrix.isUnit_iff_isUnit_det P).mpr
    apply isUnit_iff_ne_zero.mpr
    have he : P.det = a^2 := by
      change Matrix.det ![r, s, c ⨯₃ d] = _
      rw [← triple_product_eq_det, ← triple_product_permutation (c ⨯₃ d) r s,
        dotProduct_comm, cross_dot_cross, hrc, hsd, hsc]
      dsimp [a]
      ring
    rw [he]
    exact pow_ne_zero 2 hn
  have hd := (Matrix.isUnit_iff_isUnit_det P).mp hP
  obtain ⟨R, hR0, hRs, hRG, hback, hr, hc⟩ := frame_transport S h0 hs hG P hP
  have hrow (i : Fin 3) : P i ᵥ* P⁻¹ = (1 : M) i := by
    ext j
    change (P * P⁻¹) i j = _
    rw [Matrix.mul_nonsing_inv P hd]
  have hr1 : rowBorder (R 1) = ![1, 0, 0] := by
    rw [hr]
    convert hrow 0 using 1 <;> ext j <;> fin_cases j <;> rfl
  have hr2 : rowBorder (R 2) = ![0, 1, 0] := by
    rw [hr]
    convert hrow 1 using 1 <;> ext j <;> fin_cases j <;> rfl
  have hc1 : columnBorder (R 1) = ![0, -a, 0] := by
    rw [hc]
    change P *ᵥ c = _
    ext i
    fin_cases i <;> simp [P, Matrix.mulVec, hrc, hsc, dotProduct_comm]
  have hc2 : columnBorder (R 2) = ![a, 0, 0] := by
    rw [hc]
    change P *ᵥ d = _
    ext i
    fin_cases i <;> simp [P, Matrix.mulVec, hsd, dotProduct_comm, a]
  obtain ⟨U, hU0, hUs, _, hback', hur, huc⟩ :=
    scale_transport R hR0 hRs hRG a⁻¹ (inv_ne_zero hn)
  apply hback ∘ hback'
  apply canonical_alternating U hU0 hUs
  · rw [hur, hr1]
  · rw [hur, hr2]
  · rw [huc, hc1]
    ext i
    fin_cases i <;> simp [ha]
  · rw [huc, hc2]
    ext i
    fin_cases i <;> simp [ha]

/-- The normalized rank-three singular plane has tensor rank at most eight. -/
public theorem normalizedRankThree_hasRankLe_eight
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularSliceRankThree)
    (hS : HasFrontalSingularPlane S) (hG : IsUnit (S 3)) : HasRankLe S 8 := by
  by_cases hm : rowBorder (S 1) ⬝ᵥ columnBorder (S 2) ≠ 0
  · exact mixed_nonzero S h0 hS hG hm
  push Not at hm
  have hp : SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hS t y z
  obtain ⟨h1, h2, h12⟩ := border_pairing_coefficients _ _ hp
  have h21 : rowBorder (S 2) ⬝ᵥ columnBorder (S 1) = 0 := by linarith
  by_cases hr : rowBorder (S 1) ⨯₃ rowBorder (S 2) = 0
  · let R : Tensor3 ℝ 4 4 4 := fun k => (S k).transpose
    have hR0 : R 0 = singularSliceRankThree := by
      rw [show R 0 = (S 0).transpose from rfl, h0]
      ext i j
      fin_cases i <;> fin_cases j <;> simp [singularSliceRankThree]
    have hRs : HasFrontalSingularPlane R := by
      intro t y z
      simpa only [R, ← Matrix.transpose_smul, ← Matrix.transpose_add,
        Matrix.det_transpose] using hS t y z
    have hb := column_dependent R hR0 hRs ((Matrix.isUnit_transpose _).mpr hG) hr
    simpa only [R, Matrix.transpose_transpose] using hasRankLe_transpose hb
  · have hc (c : V) (ha : rowBorder (S 1) ⬝ᵥ c = 0)
        (hb : rowBorder (S 2) ⬝ᵥ c = 0) :
        ∃ a : ℝ, c = a • (rowBorder (S 1) ⨯₃ rowBorder (S 2)) := by
      apply cross_dependent _ _ hr
      rw [cross_cross_eq_smul_sub_smul, ha, hb]
      simp
    obtain ⟨a, ha⟩ := hc _ h1 h21
    obtain ⟨b, hb⟩ := hc _ hm h2
    apply column_dependent S h0 hS hG
    rw [ha, hb]
    simp

public theorem singularThreeSpace_hasRankLe_eight_unconditional
    (T : Tensor3 ℝ 4 4 4) (hS : HasFrontalSingularPlane T) : HasRankLe T 8 :=
  singularPlaneBound_iff_normalizedRankThree.mpr normalizedRankThree_hasRankLe_eight T hS

public theorem full_mode_invariant_plane_hasRankLe_eight_unconditional
    (T : Tensor3 ℝ 4 4 4) (hS : HasSingularPlaneInSomeMode T) : HasRankLe T 8 :=
  full_mode_invariant_plane_hasRankLe_eight_of_normalizedRankThree normalizedRankThree_hasRankLe_eight T hS

public theorem rank_le_eight_of_infinite_rankLeTwo_locus_unconditional
    (T : Tensor3 ℝ 4 4 4) (hinf : HasInfiniteProjectiveRankLeTwoLocus T) : HasRankLe T 8 :=
  rank_le_eight_of_infinite_rankLeTwo_locus_of_normalizedRankThree normalizedRankThree_hasRankLe_eight T hinf

end Maxrank444.Real
