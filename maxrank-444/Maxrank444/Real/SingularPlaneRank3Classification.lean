module

public import Maxrank444.Real.UniversalSingularPlaneRank8
import Mathlib.Tactic

/-!
# Normalized rank-three plane reductions

Coefficient extraction in the rank-one column-border branch. The results
below do not assert the general rank-three classification.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open SingularThreeSpace

/-- Two homogeneous linear factors cannot have identically zero product
unless one factor vanishes identically. -/
public theorem singularPlane_linear_factors_zero (a b c d : ℝ)
    (h : ∀ y z : ℝ, (a * y + b * z) * (c * y + d * z) = 0) :
    (a = 0 ∧ b = 0) ∨ (c = 0 ∧ d = 0) := by
  have h0 := h 1 0
  have h1 := h 0 1
  have h2 := h 1 1
  simp only [mul_one, mul_zero, add_zero, zero_add] at h0 h1 h2
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · exact Or.inl ⟨ha, hb⟩
    · have hd := (mul_eq_zero.mp h1).resolve_left hb
      right
      exact ⟨(mul_eq_zero.mp (show b * c = 0 by nlinarith)).resolve_left hb, hd⟩
  · have hc := (mul_eq_zero.mp h0).resolve_left ha
    right
    exact ⟨hc, (mul_eq_zero.mp (show a * d = 0 by nlinarith)).resolve_left ha⟩

/-- The extra first-coordinate factor can be cancelled as an identity,
including on the line where that coordinate is zero. -/
public theorem singularPlane_three_linear_factors_zero (a b c d : ℝ)
    (h : ∀ y z : ℝ, y * (a * y + b * z) * (c * y + d * z) = 0) :
    (a = 0 ∧ b = 0) ∨ (c = 0 ∧ d = 0) := by
  have h0 := h 1 0
  have hp := h 1 1
  have hm := h 1 (-1)
  simp only [mul_one, mul_zero, add_zero, one_mul, mul_neg_one] at h0 hp hm
  have hbd : b * d = 0 := by linear_combination (hp + hm) / 2 - h0
  have had : a * d + b * c = 0 := by linear_combination (hp - hm) / 2
  apply singularPlane_linear_factors_zero a b c d
  intro y z
  linear_combination y ^ 2 * h0 + z ^ 2 * hbd + y * z * had

/-- The lower-rank row-border pencil in normalized coordinates. -/
public def rankOneRowBorderPlane
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (a b t y z : ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  rankOneColumnMatrix (y • A + z • B) t y (a * y + b * z) 0

/-- Exact determinant formula for a one-dimensional row border. -/
public theorem rankOneRowBorderPlane_det
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (a b t y z : ℝ) :
    (rankOneRowBorderPlane A B a b t y z).det =
      y * (a * y + b * z) *
        ((y * A 1 0 + z * B 1 0) * (t + y * A 2 2 + z * B 2 2) -
          (y * A 2 0 + z * B 2 0) * (y * A 1 2 + z * B 1 2)) := by
  rw [rankOneRowBorderPlane, rankOneColumnMatrix_det]
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

/-- The coefficient of the base parameter kills the `(1,0)` entries,
provided the row-border pencil is nonzero. -/
public theorem rankOneRowBorderPlane_entry_zero
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (a b : ℝ)
    (hn : a ≠ 0 ∨ b ≠ 0)
    (h : ∀ t y z : ℝ, (rankOneRowBorderPlane A B a b t y z).det = 0) :
    A 1 0 = 0 ∧ B 1 0 = 0 := by
  have hc (y z : ℝ) :
      y * (a * y + b * z) * (A 1 0 * y + B 1 0 * z) = 0 := by
    have h0 := h 0 y z
    have h1 := h 1 y z
    rw [rankOneRowBorderPlane_det] at h0 h1
    linear_combination h1 - h0
  rcases singularPlane_three_linear_factors_zero a b (A 1 0) (B 1 0) hc with
    hab | hab
  · rcases hn with ha | hb
    · exact False.elim (ha hab.1)
    · exact False.elim (hb hab.2)
  · exact hab

/-- Independent row borders after a rank-one column normalization. -/
public def rankTwoRowBorderPlane
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (t y z : ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  rankOneColumnMatrix (y • A + z • B) t y y z

/-- The base-parameter coefficient forces the alternating lower column. -/
public theorem rankTwoRowBorderPlane_column_relations
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0) :
    A 1 0 = 0 ∧ B 2 0 = 0 ∧ B 1 0 + A 2 0 = 0 := by
  have hc (y z : ℝ) :
      y * ((y * A 1 0 + z * B 1 0) * y +
        (y * A 2 0 + z * B 2 0) * z) = 0 := by
    have h0 := h 0 y z
    have h1 := h 1 y z
    simp only [rankTwoRowBorderPlane, rankOneColumnMatrix_det,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h0 h1
    linear_combination h1 - h0
  have h0 := hc 1 0
  have hp := hc 1 1
  have hm := hc 1 (-1)
  simp only [mul_one, mul_zero, add_zero, one_mul, zero_mul, mul_neg_one] at h0 hp hm
  refine ⟨h0, ?_, ?_⟩
  · linear_combination (hp + hm) / 2 - h0
  · linear_combination (hp - hm) / 2

/-- The canonical independent-row-border family after all determinant
coefficient relations have been imposed. -/
public def rankOneColumnTypeIPlane (A B : Fin 3 → ℝ)
    (a b c d e t y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![t + A 0 * y + B 0 * z, A 1 * y + B 1 * z, A 2 * y + B 2 * z, y;
     -c * z, t + a * y + (b - e) * z, (a - d) * z, 0;
     c * y, e * y, t + d * y + b * z, 0;
     0, y, z, 0]

/-- The linear left kernel has three independent parameter directions. -/
public theorem rankOneColumnTypeIPlane_leftKernel (A B : Fin 3 → ℝ)
    (a b c d e t y z : ℝ) :
    (![0, y, z, -(t + a * y + b * z)] : Fin 4 → ℝ) ᵥ*
      rankOneColumnTypeIPlane A B a b c d e t y z = 0 := by
  ext j
  fin_cases j <;>
    simp [rankOneColumnTypeIPlane, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;>
    ring

/-- Output map for the Type I presentation. -/
public def rankOneColumnTypeIPsi (a c d e : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![0, 0, c; 0, -1, e; 1, 0, d - a; 0, 0, 0]

/-- The free row of the normalized family. -/
public def rankOneColumnTypeIBeta (A B : Fin 3 → ℝ) (a b : ℝ) :
    Matrix (Fin 4) (Fin 3) ℝ :=
  !![A 0 - a, B 0 - b, -1; A 1, B 1, 0; A 2, B 2, 0; 1, 0, 0]

/-- Column permutation corresponding to the row order `(1,2,3,0)`. -/
public def rankOneColumnTypeIRight : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0]

public theorem rankOneColumnTypeIRight_det : rankOneColumnTypeIRight.det = -1 := by
  norm_num [rankOneColumnTypeIRight, Matrix.det_succ_row_zero, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove, Fin.sum_univ_four, Fin.sum_univ_three]

/-- An explicit Type I identity, with no divisions or nonzero parameters. -/
public theorem rankOneColumnTypeIPlane_typeI (A B : Fin 3 → ℝ)
    (a b c d e t y z : ℝ) :
    (rankOneColumnTypeIPlane A B a b c d e t y z).transpose =
      typeISlice (rankOneColumnTypeIPsi a c d e) (rankOneColumnTypeIBeta A B a b)
        ![y, z, -(t + a * y + b * z)] * rankOneColumnTypeIRight := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rankOneColumnTypeIPlane, typeISlice, rankOneColumnTypeIPsi,
      rankOneColumnTypeIBeta, rankOneColumnTypeIRight, crossMat,
      Matrix.mul_apply, Matrix.mulVec, dotProduct,
      Fin.sum_univ_three, Fin.sum_univ_four] <;> ring

/-- The independent-row-border normal form closes with any fourth slice,
including the case where its alternating-column coefficient vanishes. -/
public theorem rankOneColumnTypeIPlane_hasRankLe_eight (A B : Fin 3 → ℝ)
    (a b c d e : ℝ) (t y z : Fin 3 → ℝ) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![rankOneColumnTypeIPlane A B a b c d e (t 0) (y 0) (z 0),
      rankOneColumnTypeIPlane A B a b c d e (t 1) (y 1) (z 1),
      rankOneColumnTypeIPlane A B a b c d e (t 2) (y 2) (z 2), G] :
      Tensor3 ℝ 4 4 4) 8 := by
  have hb := singularPlane_typeI_linear_hasRankLe_eight 1 rankOneColumnTypeIRight
    (by simp) (by rw [rankOneColumnTypeIRight_det]; norm_num)
    (rankOneColumnTypeIPsi a c d e) (rankOneColumnTypeIBeta A B a b)
    (fun k ↦ ![y k, z k, -(t k + a * y k + b * z k)]) G.transpose
  have ht := hasRankLe_transpose hb
  simp only [Matrix.one_mul, ← rankOneColumnTypeIPlane_typeI] at ht
  convert ht using 1
  funext k
  fin_cases k <;> rfl

/-- The remaining determinant coefficients in the nonzero alternating
column branch. The identities are extracted at four scalar values. -/
public theorem rankTwoRowBorderPlane_core_relations
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0)
    (hc : A 2 0 ≠ 0) :
    A 1 2 = 0 ∧ B 2 1 = 0 ∧
      B 1 2 = A 1 1 - A 2 2 ∧ B 1 1 = B 2 2 - A 2 1 := by
  obtain ⟨ha, hb, hab⟩ := rankTwoRowBorderPlane_column_relations A B h
  have hab' : B 1 0 = -A 2 0 := by linarith
  have hf (z : ℝ) :
      -A 1 2 + (A 1 1 - A 2 2 - B 1 2) * z +
        (B 1 1 - B 2 2 + A 2 1) * z ^ 2 + B 2 1 * z ^ 3 = 0 := by
    have hd := h 0 1 z
    simp only [rankTwoRowBorderPlane, rankOneColumnMatrix_det,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at hd
    rw [ha, hb, hab'] at hd
    have he : A 2 0 *
        (-A 1 2 + (A 1 1 - A 2 2 - B 1 2) * z +
          (B 1 1 - B 2 2 + A 2 1) * z ^ 2 + B 2 1 * z ^ 3) = 0 := by
      linear_combination hd
    exact (mul_eq_zero.mp he).resolve_left hc
  have h0 := hf 0
  have hp := hf 1
  have hm := hf (-1)
  have h2 := hf 2
  norm_num only [zero_pow, one_pow, neg_one_sq, zero_mul, mul_zero, mul_one,
    mul_neg_one, add_zero, zero_add] at h0 hp hm h2
  have hb21 : B 2 1 = 0 := by
    linear_combination (h2 - 3 * hp - hm + 3 * h0) / 6
  refine ⟨by linarith, hb21, ?_, ?_⟩
  · linear_combination -(hp - hm) / 2 + hb21
  · linear_combination (hp + hm - 2 * h0) / 2

/-- Singularity forces exactly the displayed Type I coordinates when
the alternating lower-column coefficient is nonzero. -/
public theorem rankTwoRowBorderPlane_eq_typeI
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0)
    (hc : A 2 0 ≠ 0) (t y z : ℝ) :
    rankTwoRowBorderPlane A B t y z =
      rankOneColumnTypeIPlane (A 0) (B 0)
        (A 1 1) (B 2 2) (A 2 0) (A 2 2) (A 2 1) t y z := by
  obtain ⟨ha, hb, hab⟩ := rankTwoRowBorderPlane_column_relations A B h
  obtain ⟨ha12, hb21, hb12, hb11⟩ := rankTwoRowBorderPlane_core_relations A B h hc
  have hab' : B 1 0 = -A 2 0 := by linarith
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rankTwoRowBorderPlane, rankOneColumnMatrix, rankOneColumnTypeIPlane,
      ha, hb, hab', ha12, hb21, hb12, hb11] <;> ring

/-- This normalized nonzero-column-coefficient branch is unconditional
with respect to the fourth slice. -/
public theorem rankTwoRowBorderPlane_nonzero_hasRankLe_eight
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0)
    (hc : A 2 0 ≠ 0) (G : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![rankTwoRowBorderPlane A B 1 0 0,
      rankTwoRowBorderPlane A B 0 1 0, rankTwoRowBorderPlane A B 0 0 1, G] :
      Tensor3 ℝ 4 4 4) 8 := by
  simp only [rankTwoRowBorderPlane_eq_typeI A B h hc]
  exact rankOneColumnTypeIPlane_hasRankLe_eight (A 0) (B 0)
    (A 1 1) (B 2 2) (A 2 0) (A 2 2) (A 2 1)
    ![1, 0, 0] ![0, 1, 0] ![0, 0, 1] G

/-- The zero alternating-coefficient branch has a concrete `3 × 2`
zero block: columns zero and three are supported in row zero. -/
public theorem rankTwoRowBorderPlane_zero_block
    (A B : Matrix (Fin 3) (Fin 3) ℝ)
    (h : ∀ t y z : ℝ, (rankTwoRowBorderPlane A B t y z).det = 0)
    (hc : A 2 0 = 0) (t y z : ℝ) (i : Fin 4) (hi : 1 ≤ i.val) :
    rankTwoRowBorderPlane A B t y z i 0 = 0 ∧
      rankTwoRowBorderPlane A B t y z i 3 = 0 := by
  obtain ⟨ha, hb, hab⟩ := rankTwoRowBorderPlane_column_relations A B h
  have hab' : B 1 0 = 0 := by linarith
  fin_cases i
  · norm_num at hi
  all_goals simp [rankTwoRowBorderPlane, rankOneColumnMatrix, ha, hb, hc, hab']

/-- The constant coefficient in the one-dimensional row-border branch
forces one of the two remaining entry pencils to vanish identically.
Polynomial cancellation handles all zero-parameter specializations. -/
public theorem rankOneRowBorderPlane_entry_alternative
    (A B : Matrix (Fin 3) (Fin 3) ℝ) (a b : ℝ)
    (hn : a ≠ 0 ∨ b ≠ 0)
    (h : ∀ t y z : ℝ, (rankOneRowBorderPlane A B a b t y z).det = 0) :
    (A 1 2 = 0 ∧ B 1 2 = 0) ∨ (A 2 0 = 0 ∧ B 2 0 = 0) := by
  obtain ⟨ha, hb⟩ := rankOneRowBorderPlane_entry_zero A B a b hn h
  open Polynomial in
    have hp : (C a + C b * X : ℝ[X]) *
        ((C (A 1 2) + C (B 1 2) * X) * (C (A 2 0) + C (B 2 0) * X)) = 0 := by
      apply Polynomial.funext
      intro z
      simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C,
        Polynomial.eval_X, Polynomial.eval_zero]
      have hd := h 0 1 z
      rw [rankOneRowBorderPlane_det, ha, hb] at hd
      linear_combination -hd
  open Polynomial in
    have hpne : (C a + C b * X : ℝ[X]) ≠ 0 := by
      intro he
      have h0 := congrArg (fun p : Polynomial ℝ ↦ p.coeff 0) he
      have h1 := congrArg (fun p : Polynomial ℝ ↦ p.coeff 1) he
      simp at h0 h1
      rcases hn with hn | hn
      · exact hn h0
      · exact hn h1
  have hz := (mul_eq_zero.mp hp).resolve_left hpne
  rcases mul_eq_zero.mp hz with hz | hz
  · left
    constructor
    · simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 0) hz
    · simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 1) hz
  · right
    constructor
    · simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 0) hz
    · simpa using congrArg (fun p : Polynomial ℝ ↦ p.coeff 1) hz

end Maxrank444.Real
