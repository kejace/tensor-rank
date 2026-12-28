module

public import Maxrank444.Real.SingularThreeSpaceClassification
public import Maxrank444.Real.SingularPlaneTheorem
import Mathlib.Tactic

/-!
# Singular three-space border identities and the alternating branch

These results extend the checked coefficient extraction in
`SingularThreeSpaceClassification`. They prove polarization of the border
pairing, the rank-one-border orthogonality reduction, the common-kernel and
common-cokernel shortcuts, and a Type I presentation of the alternating example.

This module does not assert the universal singular-three-space classification.
R49 Section 1 assumes a compression `W(K)` into a line; it does not establish
that compression for arbitrary singular three-spaces. In the existing API,
Type I is the cross-product kernel form, rather than the common-cokernel case.
The universal theorem `singularPlaneBound_of_typeN` still requires a structural
classification and its change-of-basis transport.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
namespace SingularThreeSpace

/-- Singularity of the whole normalized three-parameter family. -/
def SingularBorderPlane (B C : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∀ t x y : ℝ, (t • singularSliceRankThree + x • B + y • C).det = 0

/-- Every member of the border pencil has a zero bottom-right entry. -/
theorem pencil_corner_zero (B C : Matrix (Fin 4) (Fin 4) ℝ)
    (h : SingularBorderPlane B C) (x y : ℝ) :
    (x • B + y • C) 3 3 = 0 := by
  exact corner_zero _ (fun t ↦ by simpa [add_comm, add_left_comm, add_assoc] using h t x y)


/-- Every member of the border pencil has orthogonal row and column borders. -/
theorem pencil_pairing_zero (B C : Matrix (Fin 4) (Fin 4) ℝ)
    (h : SingularBorderPlane B C) (x y : ℝ) :
    dotProduct (x • rowBorder B + y • rowBorder C)
      (x • columnBorder B + y • columnBorder C) = 0 := by
  simpa [dotProduct, Fin.sum_univ_three, rowBorder, columnBorder,
    Matrix.add_apply, Matrix.smul_apply] using
    pairing_zero (x • B + y • C)
      (fun t ↦ by simpa [add_comm, add_left_comm, add_assoc] using h t x y)


/-- Polarization retains the alternating mixed pairing, with its sign. -/
theorem border_pairing_coefficients (B C : Matrix (Fin 4) (Fin 4) ℝ)
    (h : SingularBorderPlane B C) :
    dotProduct (rowBorder B) (columnBorder B) = 0 ∧
    dotProduct (rowBorder C) (columnBorder C) = 0 ∧
    dotProduct (rowBorder B) (columnBorder C) +
      dotProduct (rowBorder C) (columnBorder B) = 0 := by
  have h0 := pencil_pairing_zero B C h 1 0
  have h1 := pencil_pairing_zero B C h 0 1
  have h2 := pencil_pairing_zero B C h 1 1
  simp only [one_smul, zero_smul, add_zero, zero_add] at h0 h1 h2
  rw [add_dotProduct, dotProduct_add, dotProduct_add, h0, h1] at h2
  exact ⟨h0, h1, by linarith⟩


private theorem linear_factor_cancel (a b c d : ℝ) (hn : a ≠ 0 ∨ b ≠ 0)
    (h : ∀ x y : ℝ, (a*x+b*y)*(c*x+d*y) = 0) : c = 0 ∧ d = 0 := by
  have h0 := h 1 0
  have h1 := h 0 1
  have h2 := h 1 1
  simp only [mul_one, mul_zero, add_zero, zero_add] at h0 h1 h2
  rcases hn with ha | hb
  · have hc : c = 0 := (mul_eq_zero.mp h0).resolve_left ha
    refine ⟨hc, ?_⟩
    exact (mul_eq_zero.mp (show a*d = 0 by nlinarith)).resolve_left ha
  · have hd : d = 0 := (mul_eq_zero.mp h1).resolve_left hb
    refine ⟨?_, hd⟩
    exact (mul_eq_zero.mp (show b*c = 0 by nlinarith)).resolve_left hb

/-- A nonzero rank-one column pencil forces both row borders to annihilate
its fixed direction. This uses all parameters, rather than cancellation at
individual points of the pencil. -/
theorem rankOne_column_orthogonality
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (h : SingularBorderPlane B C)
    (v : Fin 3 → ℝ) (a b : ℝ) (hn : a ≠ 0 ∨ b ≠ 0)
    (hB : columnBorder B = a • v) (hC : columnBorder C = b • v) :
    dotProduct (rowBorder B) v = 0 ∧ dotProduct (rowBorder C) v = 0 := by
  apply linear_factor_cancel a b _ _ hn
  intro x y
  have hh := pencil_pairing_zero B C h x y
  rw [hB, hC] at hh
  simp only [add_dotProduct, dotProduct_add, smul_dotProduct,
    dotProduct_smul, smul_eq_mul] at hh
  nlinarith [hh]


/-- The transpose version of rank-one-border cancellation. -/
theorem rankOne_row_orthogonality
    (B C : Matrix (Fin 4) (Fin 4) ℝ) (h : SingularBorderPlane B C)
    (v : Fin 3 → ℝ) (a b : ℝ) (hn : a ≠ 0 ∨ b ≠ 0)
    (hB : rowBorder B = a • v) (hC : rowBorder C = b • v) :
    dotProduct v (columnBorder B) = 0 ∧ dotProduct v (columnBorder C) = 0 := by
  apply linear_factor_cancel a b _ _ hn
  intro x y
  have hh := pencil_pairing_zero B C h x y
  rw [hB, hC] at hh
  simp only [add_dotProduct, dotProduct_add, smul_dotProduct,
    dotProduct_smul, smul_eq_mul] at hh
  nlinarith [hh]


private theorem lastColumn_zero (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hc : M 3 3 = 0) (hb : columnBorder M = 0) :
    M *ᵥ (Pi.single 3 1 : Fin 4 → ℝ) = 0 := by
  ext i
  fin_cases i
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, columnBorder]
      using congrFun hb 0
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, columnBorder]
      using congrFun hb 1
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, columnBorder]
      using congrFun hb 2
  · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hc

private theorem lastRow_zero (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hc : M 3 3 = 0) (hb : rowBorder M = 0) :
    (Pi.single 3 1 : Fin 4 → ℝ) ᵥ* M = 0 := by
  ext i
  fin_cases i
  · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, rowBorder]
      using congrFun hb 0
  · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, rowBorder]
      using congrFun hb 1
  · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, rowBorder]
      using congrFun hb 2
  · simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four] using hc

private theorem lastCoordinate_ne_zero : (Pi.single 3 1 : Fin 4 → ℝ) ≠ 0 := by
  intro hz
  have hh := congrFun hz 3
  norm_num at hh

/-- Vanishing column borders close the normalized plane for any fourth slice. -/
theorem zero_column_border_hasRankLe_eight
    (B C G : Matrix (Fin 4) (Fin 4) ℝ) (h : SingularBorderPlane B C)
    (hB : columnBorder B = 0) (hC : columnBorder C = 0) :
    HasRankLe (![singularSliceRankThree, B, C, G] : Tensor3 ℝ 4 4 4) 8 := by
  apply singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel
  left
  refine ⟨Pi.single 3 1, lastCoordinate_ne_zero, ?_⟩
  intro i
  fin_cases i
  · ext j
    fin_cases j <;>
      simp [singularSliceRankThree, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · exact lastColumn_zero B (by simpa using pencil_corner_zero B C h 1 0) hB
  · exact lastColumn_zero C (by simpa using pencil_corner_zero B C h 0 1) hC


/-- Vanishing row borders give the common-cokernel shortcut. -/
theorem zero_row_border_hasRankLe_eight
    (B C G : Matrix (Fin 4) (Fin 4) ℝ) (h : SingularBorderPlane B C)
    (hB : rowBorder B = 0) (hC : rowBorder C = 0) :
    HasRankLe (![singularSliceRankThree, B, C, G] : Tensor3 ℝ 4 4 4) 8 := by
  apply singularPlane_hasRankLe_eight_of_common_kernel_or_cokernel
  right
  refine ⟨Pi.single 3 1, lastCoordinate_ne_zero, ?_⟩
  intro i
  fin_cases i
  · ext j
    fin_cases j <;>
      simp [singularSliceRankThree, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  · exact lastRow_zero B (by simpa using pencil_corner_zero B C h 1 0) hB
  · exact lastRow_zero C (by simpa using pencil_corner_zero B C h 0 1) hC


/-- Output map for the cross-product presentation of the alternating plane. -/
def alternatingPsi : Matrix (Fin 4) (Fin 3) ℝ :=
  !![0, 0, 1; 0, -1, 0; 0, 0, 0; 1, 0, 0]

/-- Its remaining column is the third coordinate direction times `t`. -/
def alternatingBeta : Matrix (Fin 4) (Fin 3) ℝ :=
  !![0, 0, 0; 0, 0, 0; 1, 0, 0; 0, 0, 0]

/-- Signed column permutation returning the original matrix coordinates. -/
def alternatingRight : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, -1; 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]

/-- The alternating-border example has a Type I presentation. -/
theorem alternatingBorder_typeI (t x y : ℝ) :
    alternatingBorderPlane t x y =
      typeISlice alternatingPsi alternatingBeta ![t,x,y] * alternatingRight := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [alternatingBorderPlane, typeISlice, alternatingPsi, alternatingBeta,
      alternatingRight, crossMat, Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_three, Fin.sum_univ_four]


/-- The signed column permutation is invertible over the reals. -/
theorem alternatingRight_det : alternatingRight.det = 1 := by
  norm_num [alternatingRight, Matrix.det_succ_row_zero, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]


/-- Arbitrary parameter directions in the alternating plane, with any fourth
slice, satisfy the unconditional Type I bound. -/
theorem alternatingBorder_hasRankLe_eight
    (t x y : Fin 3 → ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![alternatingBorderPlane (t 0) (x 0) (y 0),
      alternatingBorderPlane (t 1) (x 1) (y 1),
      alternatingBorderPlane (t 2) (x 2) (y 2), G] : Tensor3 ℝ 4 4 4) 8 := by
  simpa only [Matrix.one_mul, ← alternatingBorder_typeI] using
    singularPlane_typeI_linear_hasRankLe_eight 1 alternatingRight (by simp)
      (by rw [alternatingRight_det]; exact one_ne_zero)
      alternatingPsi alternatingBeta (fun i ↦ ![t i,x i,y i]) G


/-- In particular, the original independent alternating generators close for
an arbitrary fourth matrix; proportional borders are unnecessary. -/
theorem alternatingBorder_generators_hasRankLe_eight
    (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![singularSliceRankThree, alternatingBorderB, alternatingBorderC, G] :
      Tensor3 ℝ 4 4 4) 8 := by
  have hA : alternatingBorderPlane 1 0 0 = singularSliceRankThree := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [alternatingBorderPlane, singularSliceRankThree]
  have hB : alternatingBorderPlane 0 1 0 = alternatingBorderB := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [alternatingBorderPlane, alternatingBorderB]
  have hC : alternatingBorderPlane 0 0 1 = alternatingBorderC := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [alternatingBorderPlane, alternatingBorderC]
  simpa only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    hA, hB, hC] using
    alternatingBorder_hasRankLe_eight ![1,0,0] ![0,1,0] ![0,0,1] G


/-- A parameter-dependent right kernel explains singularity without a
constant common kernel. -/
theorem alternatingBorder_rightKernel (t x y : ℝ) :
    alternatingBorderPlane t x y *ᵥ ![x,y,0,-t] = 0 := by
  ext i
  fin_cases i <;>
    simp [alternatingBorderPlane, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring


/-- The left kernel is also linear in the parameters. -/
theorem alternatingBorder_leftKernel (t x y : ℝ) :
    (![y,-x,0,t] : Fin 4 → ℝ) ᵥ* alternatingBorderPlane t x y = 0 := by
  ext j
  fin_cases j <;>
    simp [alternatingBorderPlane, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;> ring


/-- The alternating example is not covered by a common right kernel. -/
theorem alternatingBorder_no_common_kernel :
    ¬ ∃ k : Fin 4 → ℝ, k ≠ 0 ∧
      singularSliceRankThree *ᵥ k = 0 ∧
      alternatingBorderB *ᵥ k = 0 ∧ alternatingBorderC *ᵥ k = 0 := by
  rintro ⟨k, hk, hA, hB, _⟩
  apply hk
  ext i
  fin_cases i
  · simpa [singularSliceRankThree, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      using congrFun hA 0
  · simpa [singularSliceRankThree, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      using congrFun hA 1
  · simpa [singularSliceRankThree, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      using congrFun hA 2
  · simpa [alternatingBorderB, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      using congrFun hB 0


/-- Nor is it covered by a common left kernel. Both border ranks are two,
but its closure uses the Type I API. -/
theorem alternatingBorder_no_common_cokernel :
    ¬ ∃ k : Fin 4 → ℝ, k ≠ 0 ∧
      k ᵥ* singularSliceRankThree = 0 ∧
      k ᵥ* alternatingBorderB = 0 ∧ k ᵥ* alternatingBorderC = 0 := by
  rintro ⟨k, hk, hA, hB, _⟩
  apply hk
  ext i
  fin_cases i
  · simpa [singularSliceRankThree, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
      using congrFun hA 0
  · simpa [singularSliceRankThree, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
      using congrFun hA 1
  · simpa [singularSliceRankThree, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
      using congrFun hA 2
  · simpa [alternatingBorderB, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
      add_comm, add_left_comm, add_assoc] using congrFun hB 1


/-- The normalized matrix when its column border lies along the first axis
and its row border annihilates that axis. -/
def rankOneColumnMatrix {R : Type*} [CommRing R]
    (M : Matrix (Fin 3) (Fin 3) R) (t ell r₁ r₂ : R) :
    Matrix (Fin 4) (Fin 4) R :=
  !![t + M 0 0, M 0 1, M 0 2, ell;
     M 1 0, t + M 1 1, M 1 2, 0;
     M 2 0, M 2 1, t + M 2 2, 0;
     0, r₁, r₂, 0]

/-- Exact determinant expansion, including the minus sign in expansion
along the last column. In particular the coefficient of `t` is
`ell * (M 1 0 * r₁ + M 2 0 * r₂)`. -/
theorem rankOneColumnMatrix_det {R : Type*} [CommRing R]
    (M : Matrix (Fin 3) (Fin 3) R) (t ell r₁ r₂ : R) :
    (rankOneColumnMatrix M t ell r₁ r₂).det =
      ell * (t * (M 1 0 * r₁ + M 2 0 * r₂) +
        M 1 0 * M 2 2 * r₁ - M 1 0 * M 2 1 * r₂ +
        M 2 0 * M 1 1 * r₂ - M 2 0 * M 1 2 * r₁) := by
  rw [Matrix.det_succ_row_zero]
  simp [rankOneColumnMatrix, Matrix.det_fin_three,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring


/-- Evaluating at two values of `t` extracts the next necessary condition
in the rank-one-column branch. No cancellation at a zero border is used. -/
theorem rankOneColumnMatrix_pairing
    (M : Matrix (Fin 3) (Fin 3) ℝ) (ell r₁ r₂ : ℝ) (hn : ell ≠ 0)
    (h : ∀ t : ℝ, (rankOneColumnMatrix M t ell r₁ r₂).det = 0) :
    M 1 0 * r₁ + M 2 0 * r₂ = 0 := by
  have h0 := h 0
  have h1 := h 1
  rw [rankOneColumnMatrix_det] at h0 h1
  have hz : ell * (M 1 0 * r₁ + M 2 0 * r₂) = 0 := by
    linear_combination h1 - h0
  exact (mul_eq_zero.mp hz).resolve_left hn


end SingularThreeSpace
end Maxrank444.Real
