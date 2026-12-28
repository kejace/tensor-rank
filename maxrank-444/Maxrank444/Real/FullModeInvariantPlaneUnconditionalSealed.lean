module

public import Maxrank444.Real.FullModeInvariantPlaneTheorem
import Mathlib.Tactic

/-!
# Concrete normalized border bounds

Kernel certificates and compression certificates for the two distinguished
singular-plane frames. Each result below uses an explicit coordinate condition.
The general pencil alternative and the spatial border frames remain open;
this module does not assert the unconditional plane bound.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- A nonzero vector in the lower coordinate pair stays nonzero in four dimensions. -/
private theorem lowerPair_ne_zero (w : Fin 2 → ℝ) (hw : w ≠ 0) :
    (![0, 0, w 0, w 1] : Fin 4 → ℝ) ≠ 0 := by
  intro h
  apply hw
  ext i
  fin_cases i
  · exact congrFun h 2
  · exact congrFun h 3

/-- A common left null vector of the lower-left blocks lifts to a cokernel. -/
public theorem normalizedRankTwo_of_leftNullLowerBlock
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2)
    (w : Fin 2 → ℝ) (hw : w ≠ 0)
    (h1 : w ᵥ* completeLowerLeftBlock (S 1) = 0)
    (h2 : w ᵥ* completeLowerLeftBlock (S 2) = 0) : HasRankLe S 8 := by
  have hz := (theoremRankTwo_borderIdentities S h0 hb).1
  have hc (k : Fin 3) : S k.castSucc 2 2 = 0 ∧ S k.castSucc 2 3 = 0 ∧
      S k.castSucc 3 2 = 0 ∧ S k.castSucc 3 3 = 0 :=
    ⟨hz k 2 2 (by decide) (by decide), hz k 2 3 (by decide) (by decide),
      hz k 3 2 (by decide) (by decide), hz k 3 3 (by decide) (by decide)⟩
  obtain ⟨hc122, hc123, hc132, hc133⟩ := hc 1
  obtain ⟨hc222, hc223, hc232, hc233⟩ := hc 2
  dsimp at hc122 hc123 hc132 hc133 hc222 hc223 hc232 hc233
  apply singularPlane_rank8Form_hasRankLe_eight S
  apply SingularPlaneRank8Form.commonCokernel ![0, 0, w 0, w 1]
    (lowerPair_ne_zero w hw)
  intro k
  ext j
  have he1 (i : Fin 2) := congrFun h1 i
  have he2 (i : Fin 2) := congrFun h2 i
  simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_two,
    completeLowerLeftBlock, Pi.zero_apply] at he1 he2
  fin_cases k <;> fin_cases j <;>
    simp [h0, singularPlaneRankTwoFrame, Matrix.vecMul, dotProduct,
      Fin.sum_univ_four, hc122, hc123, hc132, hc133, hc222, hc223, hc232, hc233] <;>
      first | exact he1 0 | exact he1 1 | exact he2 0 | exact he2 1

/-- A common right null vector of the upper-right blocks lifts to a kernel. -/
public theorem normalizedRankTwo_of_rightNullUpperBlock
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2)
    (w : Fin 2 → ℝ) (hw : w ≠ 0)
    (h1 : completeUpperRightBlock (S 1) *ᵥ w = 0)
    (h2 : completeUpperRightBlock (S 2) *ᵥ w = 0) : HasRankLe S 8 := by
  have hz := (theoremRankTwo_borderIdentities S h0 hb).1
  have hc (k : Fin 3) : S k.castSucc 2 2 = 0 ∧ S k.castSucc 2 3 = 0 ∧
      S k.castSucc 3 2 = 0 ∧ S k.castSucc 3 3 = 0 :=
    ⟨hz k 2 2 (by decide) (by decide), hz k 2 3 (by decide) (by decide),
      hz k 3 2 (by decide) (by decide), hz k 3 3 (by decide) (by decide)⟩
  obtain ⟨hc122, hc123, hc132, hc133⟩ := hc 1
  obtain ⟨hc222, hc223, hc232, hc233⟩ := hc 2
  dsimp at hc122 hc123 hc132 hc133 hc222 hc223 hc232 hc233
  apply singularPlane_rank8Form_hasRankLe_eight S
  apply SingularPlaneRank8Form.commonKernel ![0, 0, w 0, w 1]
    (lowerPair_ne_zero w hw)
  intro k
  ext i
  have he1 (j : Fin 2) := congrFun h1 j
  have he2 (j : Fin 2) := congrFun h2 j
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_two,
    completeUpperRightBlock, Pi.zero_apply] at he1 he2
  fin_cases k <;> fin_cases i <;>
    simp [h0, singularPlaneRankTwoFrame, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, hc122, hc123, hc132, hc133, hc222, hc223, hc232, hc233] <;>
      first | exact he1 0 | exact he1 1 | exact he2 0 | exact he2 1

/-- A real row frame with second row equal to the prescribed vector. -/
private def upperRowFrame (u : Fin 2 → ℝ) : BorderMatrix4 :=
  !![-u 1, u 0, 0, 0; u 0, u 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

private theorem upperRowFrame_unit (u : Fin 2 → ℝ) (hu : u ≠ 0) :
    IsUnit (upperRowFrame u) := by
  apply (Matrix.isUnit_iff_isUnit_det _).mpr
  apply isUnit_iff_ne_zero.mpr
  have hn : u 0 ≠ 0 ∨ u 1 ≠ 0 := by
    by_contra h
    push Not at h
    apply hu
    ext i
    fin_cases i <;> simp [h]
  simp [upperRowFrame, Matrix.det_succ_row_zero, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]
  rcases hn with h | h <;> nlinarith [sq_pos_of_ne_zero h]

/-- A left null vector of every upper-right block supplies a zero rectangle. -/
public theorem normalizedRankTwo_of_leftNullUpperBlock
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hG : IsUnit (S 3))
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2)
    (u : Fin 2 → ℝ) (hu : u ≠ 0)
    (h1 : u ᵥ* completeUpperRightBlock (S 1) = 0)
    (h2 : u ᵥ* completeUpperRightBlock (S 2) = 0) : HasRankLe S 8 := by
  let L := upperRowFrame u
  have hL : IsUnit L := upperRowFrame_unit u hu
  let R : Tensor3 ℝ 4 4 4 := fun k ↦ L * S k
  have hz := (theoremRankTwo_borderIdentities S h0 hb).1
  have hc (k : Fin 3) : S k.castSucc 2 2 = 0 ∧ S k.castSucc 2 3 = 0 ∧
      S k.castSucc 3 2 = 0 ∧ S k.castSucc 3 3 = 0 :=
    ⟨hz k 2 2 (by decide) (by decide), hz k 2 3 (by decide) (by decide),
      hz k 3 2 (by decide) (by decide), hz k 3 3 (by decide) (by decide)⟩
  have hborders (k : Fin 3) (j : Fin 2) :
      u 0 * S k.castSucc 0 (j.natAdd 2) +
        u 1 * S k.castSucc 1 (j.natAdd 2) = 0 := by
    fin_cases k
    · fin_cases j <;> simp [h0, singularPlaneRankTwoFrame]
    · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_two,
        completeUpperRightBlock] using congrFun h1 j
    · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_two,
        completeUpperRightBlock] using congrFun h2 j
  have hR : HasRankLe R 8 := by
    apply finalPermutedZeroBlock_hasRankLe_eight R (hL.mul hG)
      (Equiv.swap 0 3) (Equiv.swap 0 2 |>.trans (Equiv.swap 1 3))
    intro k i j hi hj
    obtain ⟨h22, h23, h32, h33⟩ := hc k
    have hb0 := hborders k 0
    have hb1 := hborders k 1
    fin_cases i <;> fin_cases j <;> norm_num at hi <;> norm_num at hj
    all_goals
      first
      | simpa [R, L, upperRowFrame, Equiv.swap_apply_def, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four] using hb0
      | simpa [R, L, upperRowFrame, Equiv.swap_apply_def, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four] using hb1
      | simp [R, L, upperRowFrame, Equiv.swap_apply_def, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four, h22, h23, h32, h33]
  have ht := hasRankLe_mul_left L⁻¹ hR
  convert ht using 1
  funext k
  change S k = L⁻¹ * (L * S k)
  rw [← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul L ((Matrix.isUnit_iff_isUnit_det L).mp hL), Matrix.one_mul]

/-- The zero upper-right pencil is a particular common-kernel certificate. -/
public theorem normalizedRankTwo_of_zeroUpperBlocks
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2)
    (h1 : completeUpperRightBlock (S 1) = 0)
    (h2 : completeUpperRightBlock (S 2) = 0) : HasRankLe S 8 := by
  apply normalizedRankTwo_of_rightNullUpperBlock S h0 hb ![1, 0]
  · intro h
    have he := congrFun h 0
    norm_num at he
  · rw [h1]; simp
  · rw [h2]; simp

/-- The zero lower-left pencil is a particular common-cokernel certificate. -/
public theorem normalizedRankTwo_of_zeroLowerBlocks
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularPlaneRankTwoFrame)
    (hb : ∀ x y z : ℝ, (x • S 0 + y • S 1 + z • S 2).rank ≤ 2)
    (h1 : completeLowerLeftBlock (S 1) = 0)
    (h2 : completeLowerLeftBlock (S 2) = 0) : HasRankLe S 8 := by
  apply normalizedRankTwo_of_leftNullLowerBlock S h0 hb ![1, 0]
  · intro h
    have he := congrFun h 0
    norm_num at he
  · rw [h1]; simp
  · rw [h2]; simp

/-- Zero column borders close the normalized rank-three case. -/
public theorem normalizedRankThree_of_zeroColumnBorders
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularSliceRankThree)
    (hS : HasFrontalSingularPlane S)
    (h1 : SingularThreeSpace.columnBorder (S 1) = 0)
    (h2 : SingularThreeSpace.columnBorder (S 2) = 0) : HasRankLe S 8 := by
  have hp : SingularThreeSpace.SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hS t y z
  have he : S = ![singularSliceRankThree, S 1, S 2, S 3] := by
    funext k
    fin_cases k <;> simp [h0]
  rw [he]
  exact SingularThreeSpace.zero_column_border_hasRankLe_eight _ _ _ hp h1 h2

/-- Zero row borders close the normalized rank-three case. -/
public theorem normalizedRankThree_of_zeroRowBorders
    (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = singularSliceRankThree)
    (hS : HasFrontalSingularPlane S)
    (h1 : SingularThreeSpace.rowBorder (S 1) = 0)
    (h2 : SingularThreeSpace.rowBorder (S 2) = 0) : HasRankLe S 8 := by
  have hp : SingularThreeSpace.SingularBorderPlane (S 1) (S 2) := by
    intro t y z
    simpa only [h0] using hS t y z
  have he : S = ![singularSliceRankThree, S 1, S 2, S 3] := by
    funext k
    fin_cases k <;> simp [h0]
  rw [he]
  exact SingularThreeSpace.zero_row_border_hasRankLe_eight _ _ _ hp h1 h2

/-- Alternating borders before the two diagonal shifts in the interior blocks. -/
public def normalizedAlternatingBorderPlane
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (t y z : ℝ) : BorderMatrix4 :=
  !![t + y*A 0 0 + z*B 0 0, y*A 0 1 + z*B 0 1, y*A 0 2 + z*B 0 2, z;
     y*A 1 0 + z*B 1 0, t + y*A 1 1 + z*B 1 1, y*A 1 2 + z*B 1 2, -y;
     y*A 2 0 + z*B 2 0, y*A 2 1 + z*B 2 1, t + y*A 2 2 + z*B 2 2, 0;
     y, z, 0, 0]

/-- Extract the base-parameter coefficient in the alternating-border case. -/
public theorem normalizedAlternatingBorderPlane_coefficients
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (normalizedAlternatingBorderPlane A B t y z).det = 0) :
    A 0 1 = 0 ∧ B 1 0 = 0 ∧ B 0 1 = A 0 0 - A 1 1 ∧
      A 1 0 = B 1 1 - B 0 0 := by
  have hc (y z : ℝ) :
      -(y*A 0 1 + z*B 0 1)*y^2 +
        (y*(A 0 0-A 1 1) + z*(B 0 0-B 1 1))*y*z +
        (y*A 1 0 + z*B 1 0)*z^2 = 0 := by
    have h0 := h 0 y z
    have h1 := h 1 y z
    simp [normalizedAlternatingBorderPlane, Matrix.det_succ_row_zero,
      Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three] at h0 h1
    linear_combination h1 - h0
  have h0 := hc 1 0
  have h1 := hc 0 1
  have hp := hc 1 1
  have hm := hc 1 (-1)
  norm_num at h0 h1 hp hm
  exact ⟨by linarith, h1, by linarith, by linarith⟩

/-- The coefficient identities give the shifted sealed family entry by entry. -/
public theorem normalizedAlternatingBorderPlane_eq_sealed
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (normalizedAlternatingBorderPlane A B t y z).det = 0)
    (t y z : ℝ) :
    normalizedAlternatingBorderPlane A B t y z =
      sealedAlternatingPlane (A 0 0-A 1 1) (B 1 1-B 0 0)
        (A 0 2) (B 0 2) (A 1 2) (B 1 2)
        (A 2 0) (B 2 0) (A 2 1) (B 2 1)
        (A 2 2-A 1 1) (B 2 2-B 0 0)
        (t + A 1 1*y + B 0 0*z) y z := by
  obtain ⟨ha, hb, hab, hba⟩ := normalizedAlternatingBorderPlane_coefficients A B h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [normalizedAlternatingBorderPlane, sealedAlternatingPlane, ha, hb, hab, hba] <;>
    ring

/-- Alternating borders close with arbitrary interior blocks and fourth slice. -/
public theorem normalizedAlternatingBorderPlane_hasRankLe_eight
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (normalizedAlternatingBorderPlane A B t y z).det = 0)
    (G : BorderMatrix4) :
    HasRankLe (![normalizedAlternatingBorderPlane A B 1 0 0,
      normalizedAlternatingBorderPlane A B 0 1 0,
      normalizedAlternatingBorderPlane A B 0 0 1, G] : Tensor3 ℝ 4 4 4) 8 := by
  have hs (t y z : ℝ) :
      (sealedAlternatingPlane (A 0 0-A 1 1) (B 1 1-B 0 0)
        (A 0 2) (B 0 2) (A 1 2) (B 1 2)
        (A 2 0) (B 2 0) (A 2 1) (B 2 1)
        (A 2 2-A 1 1) (B 2 2-B 0 0) t y z).det = 0 := by
    have he := normalizedAlternatingBorderPlane_eq_sealed A B h
      (t - A 1 1*y - B 0 0*z) y z
    have ht : t - A 1 1*y - B 0 0*z + A 1 1*y + B 0 0*z = t := by ring
    rw [ht] at he
    rw [← he]
    exact h _ _ _
  simp only [normalizedAlternatingBorderPlane_eq_sealed A B h]
  exact sealedAlternatingPlane_hasRankLe_eight _ _ _ _ _ _ _ _ _ _ _ _ hs
    ![1 + A 1 1*0 + B 0 0*0, 0 + A 1 1*1 + B 0 0*0,
      0 + A 1 1*0 + B 0 0*1] ![0, 1, 0] ![0, 0, 1] G

end Maxrank444.Real
