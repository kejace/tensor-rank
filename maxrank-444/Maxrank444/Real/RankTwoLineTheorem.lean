module

public import Maxrank444.Real.RankTwoLineAndCurveRank8
import Mathlib.Tactic

/-!
# Elementary rank-two pencil calculations and closure interfaces

The coefficient calculation and the final sparse normalization are proved here.
The construction of the intermediate block frame from the dimension hypotheses
is not established. Consequently this module does not assert the unconditional
four-way classification or the universal line theorem.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

abbrev RankTwoLineMatrix := Matrix (Fin 4) (Fin 4) ℝ

/-- The standard rank-two projection used for the block calculation. -/
def rankTwoProjection : RankTwoLineMatrix :=
  !![1,0,0,0; 0,1,0,0; 0,0,0,0; 0,0,0,0]

private theorem minor_three_eq_zero (M : RankTwoLineMatrix) (hM : M.rank ≤ 2)
    (r c : Fin 3 → Fin 4) : (M.submatrix r c).det = 0 := by
  by_contra hn
  have hr := Matrix.rank_of_det_ne_zero hn
  have hl := (Matrix.rank_submatrix_le M r c).trans hM
  simp only [Fintype.card_fin] at hr
  omega

private def blockMinorIndex (i : Fin 2) : Fin 3 → Fin 4 := ![0, 1, i.natAdd 2]

/-- The quadratic coefficient in the bordered minor is the bottom-right
entry. Evaluation at `0,1,-1` extracts it without polynomial infrastructure. -/
theorem rankTwoProjection_bottomRight_zero
    (B : RankTwoLineMatrix) (h : ∀ t : ℝ, (t • rankTwoProjection + B).rank ≤ 2)
    (i j : Fin 2) : B (i.natAdd 2) (j.natAdd 2) = 0 := by
  have hz := minor_three_eq_zero _ (h 0) (blockMinorIndex i) (blockMinorIndex j)
  have hp := minor_three_eq_zero _ (h 1) (blockMinorIndex i) (blockMinorIndex j)
  have hm := minor_three_eq_zero _ (h (-1)) (blockMinorIndex i) (blockMinorIndex j)
  fin_cases i <;> fin_cases j <;>
    norm_num [blockMinorIndex, rankTwoProjection, Matrix.det_fin_three,
      Matrix.submatrix] at hz hp hm ⊢ <;> nlinarith [hz, hp, hm]


/-- The linear coefficient in the same bordered minor gives `B₂₁ B₁₂=0`. -/
theorem rankTwoProjection_offDiagonal_product_zero
    (B : RankTwoLineMatrix) (h : ∀ t : ℝ, (t • rankTwoProjection + B).rank ≤ 2)
    (i j : Fin 2) :
    B (i.natAdd 2) 0 * B 0 (j.natAdd 2) +
      B (i.natAdd 2) 1 * B 1 (j.natAdd 2) = 0 := by
  have hb := rankTwoProjection_bottomRight_zero B h i j
  have hz := minor_three_eq_zero _ (h 0) (blockMinorIndex i) (blockMinorIndex j)
  have hp := minor_three_eq_zero _ (h 1) (blockMinorIndex i) (blockMinorIndex j)
  fin_cases i <;> fin_cases j <;>
    norm_num [blockMinorIndex, rankTwoProjection, Matrix.det_fin_three,
      Matrix.submatrix] at hb hz hp ⊢ <;> rw [hb] at hz hp <;>
    nlinarith [hz, hp]


/-- The intermediate arrow matrix, before the last bordered minor is used. -/
def rankTwoArrow (x y w z : ℝ) : RankTwoLineMatrix :=
  !![x,y,1,0; w,z,0,0; 0,1,0,0; 0,0,0,0]

/-- The constant bordered minor kills the last forbidden entry. -/
theorem rankTwoArrow_lowerLeft_zero (x y w z : ℝ)
    (h : (rankTwoArrow x y w z).rank ≤ 2) : w = 0 := by
  have hm := minor_three_eq_zero _ h ![0,1,2] ![0,1,2]
  norm_num [rankTwoArrow, Matrix.det_fin_three, Matrix.submatrix] at hm
  linarith


private def arrowLeft (z : ℝ) : RankTwoLineMatrix :=
  !![1,0,0,0; 0,1,-z,0; 0,0,1,0; 0,0,0,1]

private def arrowRight (x y : ℝ) : RankTwoLineMatrix :=
  !![1,0,0,0; 0,0,1,0; -x,1,-y,0; 0,0,0,1]

/-- Explicit strict equivalence of the arrow frame to the mixed pencil.
Both operations preserve the first matrix; no change of pencil basis is needed. -/
theorem rankTwoArrow_mixed_frame (x y z : ℝ) :
    ∃ P Q : RankTwoLineMatrix, IsUnit P.det ∧ IsUnit Q.det ∧
      P * rankTwoProjection * Q = rankTwoMixedA ∧
      P * rankTwoArrow x y 0 z * Q = rankTwoMixedB := by
  refine ⟨arrowLeft z, arrowRight x y, ?_, ?_, ?_, ?_⟩
  · norm_num [arrowLeft, Matrix.det_succ_row_zero, Matrix.det_fin_three,
      Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]
  · norm_num [arrowRight, Matrix.det_succ_row_zero, Matrix.det_fin_three,
      Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [arrowLeft, arrowRight, rankTwoProjection, rankTwoMixedA,
        Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [arrowLeft, arrowRight, rankTwoArrow, rankTwoMixedB,
        Matrix.mul_apply, Fin.sum_univ_four]


/-- The full arrow-frame conclusion, using the rank bound to kill `w`. -/
theorem rankTwoArrow_mixed_frame_of_rank_le_two (x y w z : ℝ)
    (h : (rankTwoArrow x y w z).rank ≤ 2) :
    ∃ P Q : RankTwoLineMatrix, IsUnit P.det ∧ IsUnit Q.det ∧
      P * rankTwoProjection * Q = rankTwoMixedA ∧
      P * rankTwoArrow x y w z * Q = rankTwoMixedB := by
  rw [rankTwoArrow_lowerLeft_zero x y w z h]
  exact rankTwoArrow_mixed_frame x y z


private theorem pair_basis_first (v : Fin 2 → Fin 4 → ℝ)
    (hv : LinearIndependent ℝ v) :
    ∃ β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), β 0 = v 0 ∧ β 1 = v 1 := by
  classical
  obtain ⟨a, ha⟩ := exists_linearIndependent_cons_of_lt_finrank hv (by simp)
  obtain ⟨b, hb⟩ := exists_linearIndependent_cons_of_lt_finrank ha (by simp)
  let γ := basisOfPiSpaceOfLinearIndependent hb
  refine ⟨γ.reindex ((Equiv.swap 0 2).trans (Equiv.swap 1 3)), ?_, ?_⟩ <;>
    simp [Module.Basis.reindex_apply, γ, coe_basisOfPiSpaceOfLinearIndependent,
      Equiv.trans_apply, Equiv.swap_apply_def] <;> rfl

/-- A mixed strict-equivalence certificate for independent members of the
slice span suffices, without requiring them to be displayed slices. -/
theorem rankTwoLine_mixed_span_hasRankLe_eight_of_planeTheorem
    (hPlane : RankTwoLinePlaneTheorem) (T : Tensor3 ℝ 4 4 4)
    (A B P Q : RankTwoLineMatrix)
    (hA : A ∈ Submodule.span ℝ (Set.range T))
    (hB : B ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![A, B] : Fin 2 → RankTwoLineMatrix))
    (hP : IsUnit P.det) (hQ : IsUnit Q.det)
    (hPA : P * A * Q = rankTwoMixedA)
    (hPB : P * B * Q = rankTwoMixedB) : HasRankLe T 8 := by
  classical
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hA
  obtain ⟨b, hb⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hB
  let F := Fintype.linearCombination ℝ T
  have hab : LinearIndependent ℝ (![a, b] : Fin 2 → Fin 4 → ℝ) := by
    apply LinearIndependent.of_comp F
    convert hli using 1
    funext i
    fin_cases i <;> simp [F, Fintype.linearCombination_apply, ha, hb]
  obtain ⟨β, hβa, hβb⟩ := pair_basis_first _ hab
  apply rankTwoLine_mixed_frame_hasRankLe_eight_of_planeTheorem hPlane T β P Q
    (P * F (β 2) * Q) (P * F (β 3) * Q) hP hQ
  intro k
  fin_cases k
  · simpa [rankTwoMixedTensor, hβa, F, Fintype.linearCombination_apply, ha] using hPA
  · simpa [rankTwoMixedTensor, hβb, F, Fintype.linearCombination_apply, hb] using hPB
  · rfl
  · rfl


/-- The arrow frame can be closed directly after the coefficient calculation. -/
theorem rankTwoLine_arrow_hasRankLe_eight_of_planeTheorem
    (hPlane : RankTwoLinePlaneTheorem) (T : Tensor3 ℝ 4 4 4)
    (x y w z : ℝ) (h0 : T 0 = rankTwoProjection)
    (h1 : T 1 = rankTwoArrow x y w z)
    (hr : (T 1).rank ≤ 2) : HasRankLe T 8 := by
  obtain ⟨P, Q, hP, hQ, hA, hB⟩ :=
    rankTwoArrow_mixed_frame_of_rank_le_two x y w z (h1 ▸ hr)
  let U : Tensor3 ℝ 4 4 4 := fun k => P * T k * Q
  have he : U = rankTwoMixedTensor (U 2) (U 3) := by
    funext k
    fin_cases k
    · simpa [U, rankTwoMixedTensor, h0] using hA
    · simpa [U, rankTwoMixedTensor, h1] using hB
    · rfl
    · rfl
  have hn : HasRankLe U 8 := by
    rw [he]
    exact rankTwoLine_mixed_hasRankLe_eight_of_planeTheorem hPlane _ _
  have ht := hasRankLe_mul_right Q⁻¹ (hasRankLe_mul_left P⁻¹ hn)
  convert ht using 1
  funext k
  simp [U, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left P _ hP,
    Matrix.mul_nonsing_inv Q hQ]


/-- Upper-right block in the standard two-by-two splitting. -/
def rankTwoUpperRight (B : RankTwoLineMatrix) : Matrix (Fin 2) (Fin 2) ℝ :=
  B.submatrix (Fin.castAdd 2) (Fin.natAdd 2)

/-- Lower-left block in the standard two-by-two splitting. -/
def rankTwoLowerLeft (B : RankTwoLineMatrix) : Matrix (Fin 2) (Fin 2) ℝ :=
  B.submatrix (Fin.natAdd 2) (Fin.castAdd 2)

/-- The scalar coefficient identities give the matrix product identity. -/
theorem rankTwoProjection_block_product_zero
    (B : RankTwoLineMatrix) (h : ∀ t : ℝ, (t • rankTwoProjection + B).rank ≤ 2) :
    rankTwoLowerLeft B * rankTwoUpperRight B = 0 := by
  ext i j
  have hp := rankTwoProjection_offDiagonal_product_zero B h i j
  simpa [rankTwoLowerLeft, rankTwoUpperRight, Matrix.mul_apply,
    Matrix.submatrix, Fin.sum_univ_two] using hp


/-- Annihilating off-diagonal blocks have total rank at most two. -/
theorem rankTwoProjection_block_rank_sum_le_two
    (B : RankTwoLineMatrix) (h : ∀ t : ℝ, (t • rankTwoProjection + B).rank ≤ 2) :
    (rankTwoLowerLeft B).rank + (rankTwoUpperRight B).rank ≤ 2 := by
  simpa using Matrix.rank_add_rank_le_card_of_mul_eq_zero
    (rankTwoProjection_block_product_zero B h)


private theorem two_by_two_rank_pos (M : Matrix (Fin 2) (Fin 2) ℝ) (hM : M ≠ 0) :
    0 < M.rank := by
  by_contra hn
  have hr : M.rank = 0 := by omega
  have hz : LinearMap.range M.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hr
  apply hM
  ext i j
  have hm : M.mulVecLin (Pi.single j 1) ∈ LinearMap.range M.mulVecLin :=
    LinearMap.mem_range_self _ _
  rw [hz] at hm
  change M *ᵥ Pi.single j 1 = 0 at hm
  simpa using congrFun hm i

/-- Both nonzero off-diagonal blocks necessarily have rank exactly one. -/
theorem rankTwoProjection_nonzero_blocks_rank_one
    (B : RankTwoLineMatrix) (h : ∀ t : ℝ, (t • rankTwoProjection + B).rank ≤ 2)
    (hL : rankTwoLowerLeft B ≠ 0) (hU : rankTwoUpperRight B ≠ 0) :
    (rankTwoLowerLeft B).rank = 1 ∧ (rankTwoUpperRight B).rank = 1 := by
  have hs := rankTwoProjection_block_rank_sum_le_two B h
  have hl := two_by_two_rank_pos _ hL
  have hu := two_by_two_rank_pos _ hU
  constructor <;> omega


/-- Compose an arbitrary arrow-frame certificate with the explicit final
normalization. This proves the mixed alternative once that frame is supplied. -/
theorem rankTwoLine_mixed_equivalence_of_arrow_frame
    (A B P₀ Q₀ : RankTwoLineMatrix) (x y w z : ℝ)
    (hP₀ : IsUnit P₀.det) (hQ₀ : IsUnit Q₀.det)
    (hA : P₀ * A * Q₀ = rankTwoProjection)
    (hB : P₀ * B * Q₀ = rankTwoArrow x y w z) (hr : B.rank ≤ 2) :
    ∃ P Q : RankTwoLineMatrix, IsUnit P.det ∧ IsUnit Q.det ∧
      P * A * Q = rankTwoMixedA ∧ P * B * Q = rankTwoMixedB := by
  have hb : (rankTwoArrow x y w z).rank ≤ 2 := by
    rw [← hB, Matrix.rank_mul_eq_left_of_isUnit_det Q₀ (P₀ * B) hQ₀,
      Matrix.rank_mul_eq_right_of_isUnit_det P₀ B hP₀]
    exact hr
  obtain ⟨P₁, Q₁, hP₁, hQ₁, hPA, hPB⟩ :=
    rankTwoArrow_mixed_frame_of_rank_le_two x y w z hb
  refine ⟨P₁ * P₀, Q₀ * Q₁, ?_, ?_, ?_, ?_⟩
  · rw [Matrix.det_mul]
    exact hP₁.mul hP₀
  · rw [Matrix.det_mul]
    exact hQ₀.mul hQ₁
  · calc
      (P₁ * P₀) * A * (Q₀ * Q₁) = P₁ * (P₀ * A * Q₀) * Q₁ := by
        simp only [Matrix.mul_assoc]
      _ = rankTwoMixedA := by rw [hA]; exact hPA
  · calc
      (P₁ * P₀) * B * (Q₀ * Q₁) = P₁ * (P₀ * B * Q₀) * Q₁ := by
        simp only [Matrix.mul_assoc]
      _ = rankTwoMixedB := by rw [hB]; exact hPB


end Maxrank444.Real
