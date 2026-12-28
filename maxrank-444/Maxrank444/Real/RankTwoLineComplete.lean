module

public import Maxrank444.Real.RankTwoLineTheorem
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.Tactic

/-!
# Rank-two line completion

The rank normal form and elementary two-by-two block frames give the
unconditional four-way classification. The tensor line bound uses only the
explicit singular-plane hypothesis, and the complementary-pair bound is
unconditional.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

private theorem prescribed_rank_normal_form {n r : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) (hr : A.rank = r) (hle : r ≤ n) :
    ∃ P Q : Matrix (Fin n) (Fin n) ℝ, IsUnit P.det ∧ IsUnit Q.det ∧
      P * A * Q = (fromBlocks (1 : Matrix (Fin r) (Fin r) ℝ) 0 0
        (0 : Matrix (Fin (n-r)) (Fin (n-r)) ℝ)).submatrix
          (finSumFinEquiv.trans (finCongr (Nat.add_sub_of_le hle))).symm
          (finSumFinEquiv.trans (finCongr (Nat.add_sub_of_le hle))).symm := by
  classical
  have hn := Matrix.exists_rank_normal_form A
  rw [hr, Fintype.card_fin] at hn
  obtain ⟨L, W, e, hL, hW, hn⟩ := hn
  let f : Fin r ⊕ Fin (n-r) ≃ Fin n :=
    finSumFinEquiv.trans (finCongr (Nat.add_sub_of_le hle))
  let s := e.trans f
  let E : Matrix (Fin n) (Fin n) ℝ := (1 : Matrix (Fin n) (Fin n) ℝ).submatrix s.symm id
  let F : Matrix (Fin n) (Fin n) ℝ := (1 : Matrix (Fin n) (Fin n) ℝ).submatrix id s.symm
  have hE : IsUnit E := (Matrix.isUnit_submatrix_equiv s.symm (Equiv.refl _)).mpr isUnit_one
  have hF : IsUnit F := (Matrix.isUnit_submatrix_equiv (Equiv.refl _) s.symm).mpr isUnit_one
  refine ⟨E * L, W * F, (Matrix.isUnit_iff_isUnit_det _).mp (hE.mul hL),
    (Matrix.isUnit_iff_isUnit_det _).mp (hW.mul hF), ?_⟩
  have he : e ∘ s.symm = f.symm := by funext i; simp [s]
  calc
    (E * L) * A * (W * F) = E * (L * A * W) * F := by simp only [Matrix.mul_assoc]
    _ = ((fromBlocks 1 0 0 0).submatrix e e).submatrix s.symm s.symm := by
      rw [hn]
      change (1 : Matrix (Fin n) (Fin n) ℝ).submatrix s.symm (Equiv.refl _) *
        (fromBlocks 1 0 0 0).submatrix e e *
        (1 : Matrix (Fin n) (Fin n) ℝ).submatrix (Equiv.refl _) s.symm = _
      rw [Matrix.one_submatrix_mul s.symm (Equiv.refl _),
        Matrix.mul_submatrix_one (Equiv.refl _) s.symm]
      rfl
    _ = _ := by
      rw [Matrix.submatrix_submatrix, he]

/-- Every real rank-two matrix admits the prescribed projection frame. -/
theorem exists_rankTwoProjection_equiv (A : RankTwoLineMatrix) (hr : A.rank = 2) :
    ∃ P Q : RankTwoLineMatrix, IsUnit P.det ∧ IsUnit Q.det ∧
      P * A * Q = rankTwoProjection := by
  obtain ⟨P, Q, hP, hQ, h⟩ := prescribed_rank_normal_form A hr (by omega)
  refine ⟨P, Q, hP, hQ, h.trans ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> rfl


private abbrev Small := Matrix (Fin 2) (Fin 2) ℝ

private def pack (A U L D : Small) : RankTwoLineMatrix :=
  (fromBlocks A U L D).submatrix
    (finSumFinEquiv : Fin 2 ⊕ Fin 2 ≃ Fin 4).symm
    (finSumFinEquiv : Fin 2 ⊕ Fin 2 ≃ Fin 4).symm

private theorem pack_mul (A U L D A' U' L' D' : Small) :
    pack A U L D * pack A' U' L' D' =
      pack (A*A' + U*L') (A*U' + U*D') (L*A' + D*L') (L*U' + D*D') := by
  unfold pack
  rw [Matrix.submatrix_mul_equiv, Matrix.fromBlocks_multiply]

private theorem pack_det (A D : Small) : (pack A 0 0 D).det = A.det * D.det := by
  exact (Matrix.det_reindex_self finSumFinEquiv (fromBlocks A 0 0 D)).trans
    (Matrix.det_fromBlocks_zero₂₁ A 0 D)

private theorem pack_self (B : RankTwoLineMatrix) :
    pack (B.submatrix (Fin.castAdd 2) (Fin.castAdd 2)) (rankTwoUpperRight B)
      (rankTwoLowerLeft B) (B.submatrix (Fin.natAdd 2) (Fin.natAdd 2)) = B := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

private theorem small_rank_pos (M : Small) (hM : M ≠ 0) : 0 < M.rank := by
  by_contra hn
  have hr : M.rank = 0 := by omega
  have hz : LinearMap.range M.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hr
  apply hM
  ext i j
  have hm := LinearMap.mem_range_self M.mulVecLin (Pi.single j 1)
  rw [hz] at hm
  change M *ᵥ Pi.single j 1 = 0 at hm
  simpa using congrFun hm i

private theorem small_rank_one_frame (U : Small) (hU : U.rank = 1) :
    ∃ X W : Small, IsUnit X.det ∧ IsUnit W.det ∧ X * U * W = !![1,0;0,0] := by
  obtain ⟨X, W, hX, hW, h⟩ := prescribed_rank_normal_form U hU (by omega)
  refine ⟨X, W, hX, hW, h.trans ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

private theorem column_frame (a b : ℝ) (h : a ≠ 0 ∨ b ≠ 0) :
    ∃ V : Small, IsUnit V.det ∧ V * !![0,a;0,b] = !![0,1;0,0] := by
  by_cases ha : a = 0
  · have hb : b ≠ 0 := h.resolve_left (not_not.mpr ha)
    refine ⟨!![0,b⁻¹;1,0], ?_, ?_⟩
    · simpa [Matrix.det_fin_two] using (isUnit_iff_ne_zero.mpr (neg_ne_zero.mpr (inv_ne_zero hb)))
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_two, ha, hb]
  · refine ⟨!![a⁻¹,0;-b,a], ?_, ?_⟩
    · simp [Matrix.det_fin_two, ha]
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_two, ha, mul_comm]

private theorem projection_pack : pack 1 0 0 0 = rankTwoProjection := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- Nonzero annihilating off-diagonal blocks admit an arrow frame preserving
    the distinguished projection. -/
theorem exists_arrow_frame_of_nonzero_orth_rankOne (B : RankTwoLineMatrix)
    (hU : rankTwoUpperRight B ≠ 0) (hL : rankTwoLowerLeft B ≠ 0)
    (hLU : rankTwoLowerLeft B * rankTwoUpperRight B = 0)
    (hD : ∀ i j : Fin 2, B (i.natAdd 2) (j.natAdd 2) = 0) :
    ∃ P Q : RankTwoLineMatrix, ∃ x y w z : ℝ,
      IsUnit P.det ∧ IsUnit Q.det ∧
      P * rankTwoProjection * Q = rankTwoProjection ∧
      P * B * Q = rankTwoArrow x y w z := by
  have hs := Matrix.rank_add_rank_le_card_of_mul_eq_zero hLU
  have hu := small_rank_pos _ hU
  have hl := small_rank_pos _ hL
  have hr : (rankTwoUpperRight B).rank = 1 := by
    simp only [Fintype.card_fin] at hs
    omega
  obtain ⟨X, W, hX, hW, hXUW⟩ := small_rank_one_frame _ hr
  let N := rankTwoLowerLeft B * X⁻¹
  have hN : N * !![1,0;0,0] = 0 := by
    rw [← hXUW]
    simp only [N, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left X _ hX]
    rw [← Matrix.mul_assoc, hLU, Matrix.zero_mul]
  have hn (i : Fin 2) : N i 0 = 0 := by
    have he := congrArg (fun M : Small => M i 0) hN
    simpa [Matrix.mul_apply, Fin.sum_univ_two] using he
  have hNn : N ≠ 0 := by
    intro hz
    apply hL
    have he := congrArg (fun M : Small => M * X) hz
    simpa [N, Matrix.mul_assoc, Matrix.nonsing_inv_mul X hX] using he
  have hc : N 0 1 ≠ 0 ∨ N 1 1 ≠ 0 := by
    by_contra h
    push Not at h
    apply hNn
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hn, h.1, h.2]
  obtain ⟨V, hV, hVc⟩ := column_frame (N 0 1) (N 1 1) hc
  have hNF : N = !![0,N 0 1;0,N 1 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hn]
  have hVL : V * (rankTwoLowerLeft B * X⁻¹) = !![0,1;0,0] := by
    change V * N = _
    rw [hNF]
    exact hVc
  let C := B.submatrix (Fin.castAdd 2) (Fin.castAdd 2)
  have hBF : B = pack C (rankTwoUpperRight B) (rankTwoLowerLeft B) 0 := by
    have hd : (B.submatrix (Fin.natAdd 2) (Fin.natAdd 2) : Small) = 0 := by
      ext i j
      exact hD i j
    exact (pack_self B).symm.trans (congrArg (pack C (rankTwoUpperRight B)
      (rankTwoLowerLeft B)) hd)
  refine ⟨pack X 0 0 V, pack X⁻¹ 0 0 W,
    (X*C*X⁻¹) 0 0, (X*C*X⁻¹) 0 1, (X*C*X⁻¹) 1 0, (X*C*X⁻¹) 1 1,
    ?_, ?_, ?_, ?_⟩
  · rw [pack_det]
    exact hX.mul hV
  · rw [pack_det]
    exact (Matrix.isUnit_nonsing_inv_det X hX).mul hW
  · rw [← projection_pack, pack_mul, pack_mul]
    simp [Matrix.mul_nonsing_inv X hX]
  · rw [hBF, pack_mul, pack_mul]
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, hXUW,
      Matrix.mul_assoc, hVL]
    ext i j
    fin_cases i <;> fin_cases j <;> rfl


/-- A real pencil of rank at most two has a low-rank member, a common
    kernel, a common image, or the mixed strict-equivalence frame. -/
theorem twoDim_rankLeTwo_pencil_classification (A B : RankTwoLineMatrix)
    (h : ∀ a b : ℝ, (a • A + b • B).rank ≤ 2) :
    (∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ (a • A + b • B).rank ≤ 1) ∨
    (2 ≤ Module.finrank ℝ ↥(LinearMap.ker A.mulVecLin ⊓ LinearMap.ker B.mulVecLin)) ∨
    (Module.finrank ℝ ↥(LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin) ≤ 2) ∨
    (∃ P Q : RankTwoLineMatrix, ∃ s : ℝ, IsUnit P.det ∧ IsUnit Q.det ∧
      P * A * Q = rankTwoMixedA ∧ P * (B - s • A) * Q = rankTwoMixedB) := by
  have ha : A.rank ≤ 2 := by simpa using h 1 0
  by_cases ha1 : A.rank ≤ 1
  · exact Or.inl ⟨1, 0, Or.inl one_ne_zero, by simpa using ha1⟩
  have ha2 : A.rank = 2 := by omega
  obtain ⟨P, Q, hP, hQ, hA⟩ := exists_rankTwoProjection_equiv A ha2
  let C := P * B * Q
  have hc (a b : ℝ) : (a • rankTwoProjection + b • C).rank ≤ 2 := by
    have he : P * (a • A + b • B) * Q = a • rankTwoProjection + b • C := by
      simp [Matrix.mul_add, Matrix.add_mul, hA, C]
    rw [← he, Matrix.rank_mul_eq_left_of_isUnit_det Q _ hQ,
      Matrix.rank_mul_eq_right_of_isUnit_det P _ hP]
    exact h a b
  have hD := rankTwoProjection_bottomRight_zero C (fun t => by simpa using hc t 1)
  have hCF : C = pack (C.submatrix (Fin.castAdd 2) (Fin.castAdd 2))
      (rankTwoUpperRight C) (rankTwoLowerLeft C) 0 := by
    have hd : (C.submatrix (Fin.natAdd 2) (Fin.natAdd 2) : Small) = 0 := by
      ext i j
      exact hD i j
    exact (pack_self C).symm.trans (congrArg
      (pack (C.submatrix (Fin.castAdd 2) (Fin.castAdd 2))
        (rankTwoUpperRight C) (rankTwoLowerLeft C)) hd)
  have hrecover : B = P⁻¹ * C * Q⁻¹ := by
    simp [C, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left P _ hP,
      Matrix.mul_nonsing_inv Q hQ]
  by_cases hU : rankTwoUpperRight C = 0
  · have he : C * rankTwoProjection = C := by
      rw [hCF, ← projection_pack, pack_mul, hU]
      simp
    have hf : B = (P⁻¹ * C * P) * A := by
      calc
        B = P⁻¹ * C * Q⁻¹ := hrecover
        _ = P⁻¹ * (C * rankTwoProjection) * Q⁻¹ := by rw [he]
        _ = (P⁻¹ * C * P) * A := by
          rw [← hA]
          simp [Matrix.mul_assoc, Matrix.mul_nonsing_inv Q hQ]
    have hk : LinearMap.ker A.mulVecLin ≤ LinearMap.ker B.mulVecLin := by
      intro v hv
      change B *ᵥ v = 0
      rw [hf, ← Matrix.mulVec_mulVec]
      change A *ᵥ v = 0 at hv
      simp [hv]
    have hn := A.mulVecLin.finrank_range_add_finrank_ker
    have hd : Module.finrank ℝ (Fin 4 → ℝ) = 4 := by simp
    rw [hd] at hn
    change A.rank + Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 4 at hn
    right; left
    rw [inf_eq_left.mpr hk]
    omega
  by_cases hL : rankTwoLowerLeft C = 0
  · have he : rankTwoProjection * C = C := by
      rw [hCF, ← projection_pack, pack_mul, hL]
      simp
    have hf : B = A * (Q * C * Q⁻¹) := by
      calc
        B = P⁻¹ * C * Q⁻¹ := hrecover
        _ = P⁻¹ * (rankTwoProjection * C) * Q⁻¹ := by rw [he]
        _ = A * (Q * C * Q⁻¹) := by
          rw [← hA]
          simp [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left P _ hP]
    have hi : LinearMap.range B.mulVecLin ≤ LinearMap.range A.mulVecLin := by
      rw [hf, Matrix.mulVecLin_mul]
      exact LinearMap.range_comp_le_range _ _
    right; right; left
    rw [sup_eq_left.mpr hi]
    exact ha2.le
  obtain ⟨L, W, x, y, w, z, hL, hW, hLA, hLB⟩ :=
    exists_arrow_frame_of_nonzero_orth_rankOne C hU hL
      (rankTwoProjection_block_product_zero C (fun t => by simpa using hc t 1)) hD
  have hPA : (L * P) * A * (Q * W) = rankTwoProjection := by
    simpa only [Matrix.mul_assoc] using (show L * (P * A * Q) * W = rankTwoProjection from hA.symm ▸ hLA)
  have hPB : (L * P) * B * (Q * W) = rankTwoArrow x y w z := by
    simpa only [C, Matrix.mul_assoc] using hLB
  obtain ⟨P', Q', hP', hQ', hA', hB'⟩ :=
    rankTwoLine_mixed_equivalence_of_arrow_frame A B (L*P) (Q*W) x y w z
      (by rw [Matrix.det_mul]; exact hL.mul hP)
      (by rw [Matrix.det_mul]; exact hQ.mul hW) hPA hPB (by simpa using h 0 1)
  exact Or.inr (Or.inr (Or.inr ⟨P', Q', 0, hP', hQ', hA', by simpa using hB'⟩))


private theorem mixed_frame_independent (A B P Q : RankTwoLineMatrix)
    (hA : P * A * Q = rankTwoMixedA) (hB : P * B * Q = rankTwoMixedB) :
    LinearIndependent ℝ (![A,B] : Fin 2 → RankTwoLineMatrix) := by
  apply linearIndependent_fin2.mpr
  constructor
  · intro hz
    have he := hB
    simp only [Matrix.cons_val_one, Matrix.cons_val_zero] at hz
    rw [hz, Matrix.mul_zero, Matrix.zero_mul] at he
    have h01 := congrArg (fun M : RankTwoLineMatrix => M 0 1) he
    norm_num [rankTwoMixedB] at h01
  · intro a he
    simp only [Matrix.cons_val_one, Matrix.cons_val_zero] at he
    have ht := congrArg (fun M : RankTwoLineMatrix => P * M * Q) he
    have ht' : a • rankTwoMixedB = rankTwoMixedA := by
      simpa only [Matrix.mul_smul, Matrix.smul_mul, hA, hB] using ht
    have h00 := congrArg (fun M : RankTwoLineMatrix => M 0 0) ht'
    norm_num [rankTwoMixedA, rankTwoMixedB] at h00

/-- Every displayed rank-two line closes under the singular-plane theorem,
    with no independence, regularity, or frame hypotheses. -/
theorem rankTwoLine_hasRankLe_eight_of_planeTheorem
    (hPlane : RankTwoLinePlaneTheorem) (T : Tensor3 ℝ 4 4 4)
    (h : ∀ a b : ℝ, (a • T 0 + b • T 1).rank ≤ 2) : HasRankLe T 8 := by
  classical
  by_cases hli : LinearIndependent ℝ T
  swap
  · exact rankTwoLine_hasRankLe_eight_of_dependent_slices T hli
  have hi : LinearIndependent ℝ (![T 0,T 1] : Fin 2 → RankTwoLineMatrix) := by
    convert hli.comp (![0,1] : Fin 2 → Fin 4) (by decide) using 1
    funext i
    fin_cases i <;> rfl
  have h0 : T 0 ∈ Submodule.span ℝ (Set.range T) :=
    Submodule.subset_span ⟨0, rfl⟩
  have h1 : T 1 ∈ Submodule.span ℝ (Set.range T) :=
    Submodule.subset_span ⟨1, rfl⟩
  rcases twoDim_rankLeTwo_pencil_classification (T 0) (T 1) h with hr | hk | hc | hm
  · obtain ⟨a, b, hab, hr⟩ := hr
    apply rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
      T ![a,b,0,0]
    · intro hz
      have ha : a = 0 := by simpa using congrFun hz 0
      have hb : b = 0 := by simpa using congrFun hz 1
      exact hab.elim (fun hn => hn ha) (fun hn => hn hb)
    · simpa [Fin.sum_univ_four] using hr
  · exact hasRankLe_eight_of_common_kernel_twoPlane T (T 0) (T 1) h0 h1 hi hk
  · exact hasRankLe_eight_of_common_cokernel_twoPlane T (T 0) (T 1) h0 h1 hi hc
  · obtain ⟨P, Q, s, hP, hQ, hPA, hPB⟩ := hm
    exact rankTwoLine_mixed_span_hasRankLe_eight_of_planeTheorem hPlane T
      (T 0) (T 1 - s • T 0) P Q h0
      (Submodule.sub_mem _ h1 (Submodule.smul_mem _ s h0))
      (mixed_frame_independent _ _ _ _ hPA hPB) hP hQ hPA hPB


/-- Both curve-bridge implications: complementary low-rank slices close
    unconditionally, and a rank-two line closes under the plane theorem. -/
theorem rankTwoCurve_pair_or_line_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h0 : (T 0).rank ≤ 2) (h1 : (T 1).rank ≤ 2) :
    ((T 0 + T 1).det ≠ 0 → HasRankLe T 8) ∧
    ((∀ a b : ℝ, (a • T 0 + b • T 1).rank ≤ 2) →
      RankTwoLinePlaneTheorem → HasRankLe T 8) := by
  constructor
  · intro hreg
    exact complementary_rank_le_two_slices_hasRankLe_eight T (T 0) (T 1)
      (Submodule.subset_span ⟨0,rfl⟩) (Submodule.subset_span ⟨1,rfl⟩) h0 h1 hreg
  · intro hline hPlane
    exact rankTwoLine_hasRankLe_eight_of_planeTheorem hPlane T hline


end Maxrank444.Real
