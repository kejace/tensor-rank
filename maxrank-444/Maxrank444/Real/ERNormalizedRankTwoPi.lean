module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
public import Maxrank444.Real.EverywhereRepeated31Rank8
import Maxrank444.Real.ERNormalizedClassification
import Maxrank444.Real.ER2MasterClosure
import Maxrank444.Real.DefectiveForm22AllCDRank8
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Rank-Two Lower-Left Map (`rank π = 2`) Closure for Normalized ER 4-Spaces

Closes every normalized everywhere-repeated 4-space `span(1, erDefectiveX, U₁, U₂)`
whose lower-left `2 × 2` anticonformal map `π : span(U₁, U₂) → span(K, L)` is
invertible (`rank π = 2`), with **no division assumption**.

Using the complexification of `tr(T³) = 0` and `16 det(T) = tr(T²)²` on
`s • erDefectiveX + p • Y₁ + q • Y₂`, every solution lands unconditionally in either:
- the polynomial R52 §5 ER2 family `er2ComplexTensor a c w` (Branches I, IV, and generic
  Branches II/III with `r ≠ 1/2`), closed by `er2_complex_all_hasRankLe_eight`, or
- the exceptional `r = 1/2` Form (22) family `defectiveTensor (±1) c d`, closed for all
  real `(c, d)` by `defectiveTensor_all_cd_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

set_option maxHeartbeats 2400000

/-! ### Part 1: Tensor Equivalence, Centralizer, and Normal Form -/

private def R2TensorEquiv (T₁ T₂ : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ P R : Matrix (Fin 4) (Fin 4) ℝ,
    P.det ≠ 0 ∧ R.det ≠ 0 ∧
    ∀ k : Fin 4, T₁ k = P * (∑ h : Fin 4, R k h • T₂ h) * P⁻¹

private theorem r2_mat_mul_inv_rev {P₁ P₂ : Matrix (Fin 4) (Fin 4) ℝ}
    (h₁ : P₁.det ≠ 0) (h₂ : P₂.det ≠ 0) :
    (P₁ * P₂)⁻¹ = P₂⁻¹ * P₁⁻¹ := by
  apply Matrix.inv_eq_right_inv
  calc
    (P₁ * P₂) * (P₂⁻¹ * P₁⁻¹) = P₁ * (P₂ * P₂⁻¹) * P₁⁻¹ := by simp only [Matrix.mul_assoc]
    _ = P₁ * 1 * P₁⁻¹ := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₂)]
    _ = 1 := by rw [Matrix.mul_one, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr h₁)]

private theorem r2TensorEquiv_trans {T₁ T₂ T₃ : Tensor3 ℝ 4 4 4}
    (h₁₂ : R2TensorEquiv T₁ T₂) (h₂₃ : R2TensorEquiv T₂ T₃) : R2TensorEquiv T₁ T₃ := by
  rcases h₁₂ with ⟨P₁, R₁, hP₁, hR₁, h1⟩
  rcases h₂₃ with ⟨P₂, R₂, hP₂, hR₂, h2⟩
  refine ⟨P₁ * P₂, R₁ * R₂, by rw [Matrix.det_mul]; exact mul_ne_zero hP₁ hP₂,
    by rw [Matrix.det_mul]; exact mul_ne_zero hR₁ hR₂, fun k => ?_⟩
  rw [h1 k]
  have hsum : (∑ h : Fin 4, R₁ k h • T₂ h) =
      P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
    calc
      ∑ h : Fin 4, R₁ k h • T₂ h
          = ∑ h : Fin 4, R₁ k h • (P₂ * (∑ l : Fin 4, R₂ h l • T₃ l) * P₂⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [h2 h]
      _ = ∑ h : Fin 4, P₂ * (∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P₂ * (∑ h : Fin 4, ∑ l : Fin 4, (R₁ k h * R₂ h l) • T₃ l) * P₂⁻¹ := by
            rw [← Matrix.sum_mul, ← Matrix.mul_sum]
      _ = P₂ * (∑ l : Fin 4, (R₁ * R₂) k l • T₃ l) * P₂⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
  rw [hsum, r2_mat_mul_inv_rev hP₁ hP₂]
  simp only [Matrix.mul_assoc]

private theorem r2TensorEquiv_symm {T₁ T₂ : Tensor3 ℝ 4 4 4}
    (h : R2TensorEquiv T₁ T₂) : R2TensorEquiv T₂ T₁ := by
  rcases h with ⟨P, R, hP, hR, hT⟩
  have hPinv : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hRinv : R⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hR
  have hPinv_inv : (P⁻¹)⁻¹ = P := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  refine ⟨P⁻¹, R⁻¹, hPinv, hRinv, fun k => ?_⟩
  have hsum : (∑ h : Fin 4, R⁻¹ k h • T₁ h) = P * T₂ k * P⁻¹ := by
    calc
      ∑ h : Fin 4, R⁻¹ k h • T₁ h
          = ∑ h : Fin 4, R⁻¹ k h • (P * (∑ l : Fin 4, R h l • T₂ l) * P⁻¹) := by
            refine Finset.sum_congr rfl fun h _ => ?_; rw [hT h]
      _ = P * (∑ h : Fin 4, ∑ l : Fin 4, (R⁻¹ k h * R h l) • T₂ l) * P⁻¹ := by
            rw [Matrix.mul_sum, Matrix.sum_mul]
            refine Finset.sum_congr rfl fun h _ => ?_
            rw [← Matrix.smul_mul, ← Matrix.mul_smul, Finset.smul_sum]
            simp only [smul_smul]
      _ = P * (∑ l : Fin 4, (R⁻¹ * R) k l • T₂ l) * P⁻¹ := by
            congr 2
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun l _ => ?_
            rw [Matrix.mul_apply, Finset.sum_smul]
      _ = P * T₂ k * P⁻¹ := by
            rw [Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)]
            simp [Matrix.one_apply]
  rw [hsum, hPinv_inv]
  calc
    T₂ k = 1 * T₂ k * 1 := by simp
    _ = (P⁻¹ * P) * T₂ k * (P⁻¹ * P) := by
          rw [Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)]
    _ = P⁻¹ * (P * T₂ k * P⁻¹) * P := by simp only [Matrix.mul_assoc]

private theorem hasRankLe_of_r2TensorEquiv {T₁ T₂ : Tensor3 ℝ 4 4 4} {r : ℕ}
    (heq : R2TensorEquiv T₁ T₂) (hr : HasRankLe T₂ r) : HasRankLe T₁ r := by
  rcases heq with ⟨P, R, _, _, hT⟩
  have h1 := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P (hasRankLe_slice_map R hr))
  convert h1 using 1
  ext k i j
  exact congrFun (congrFun (hT k) i) j

private def r2Centralizer (ar ai br bi : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![ar, -ai, br, -bi;
     ai,  ar, bi,  br;
      0,   0, ar, -ai;
      0,   0, ai,  ar]

private theorem r2Centralizer_det (ar ai br bi : ℝ) :
    (r2Centralizer ar ai br bi).det = (ar ^ 2 + ai ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [r2Centralizer, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem r2Centralizer_comm_X (ar ai br bi : ℝ) :
    r2Centralizer ar ai br bi * erDefectiveX = erDefectiveX * r2Centralizer ar ai br bi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r2Centralizer, erDefectiveX, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul] <;> ring

private theorem r2Centralizer_conj_X (ar ai br bi : ℝ) (h : ar ^ 2 + ai ^ 2 ≠ 0) :
    r2Centralizer ar ai br bi * erDefectiveX * (r2Centralizer ar ai br bi)⁻¹ = erDefectiveX := by
  rw [r2Centralizer_comm_X, Matrix.mul_assoc,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr (by rw [r2Centralizer_det]; exact pow_ne_zero 2 h)),
    Matrix.mul_one]

/-- Real 4×4 matrix `Y_ζ` in normal form with 9 complex parameters (and `e'₁ = 0`). -/
private def r2NormalFormY (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ζ : ℂ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  let e := eps1 * ζ + eps2 * star ζ
  let ep := ep2 * star ζ
  let b := b1 * ζ + b2 * star ζ
  let bp := bp1 * ζ + bp2 * star ζ
  let gp := gp1 * ζ + gp2 * star ζ
  !![e.re + ep.re, -e.im + ep.im, b.re + bp.re, -b.im + bp.im;
     e.im + ep.im,  e.re - ep.re, b.im + bp.im,  b.re - bp.re;
     ζ.re,          ζ.im,         -e.re + gp.re, e.im + gp.im;
     ζ.im,         -ζ.re,         -e.im + gp.im, -e.re - gp.re]

private theorem r2_extract_normalForm_params
    (Y₁ Y₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : Y₁.trace = 0) (htr2 : Y₂.trace = 0)
    (horth1 : (erDefectiveX * Y₁).trace = 0) (horth2 : (erDefectiveX * Y₂).trace = 0)
    (hll1 : Y₁ 2 0 = 1 ∧ Y₁ 2 1 = 0 ∧ Y₁ 3 0 = 0 ∧ Y₁ 3 1 = -1)
    (hll2 : Y₂ 2 0 = 0 ∧ Y₂ 2 1 = 1 ∧ Y₂ 3 0 = 1 ∧ Y₂ 3 1 = 0)
    (hep1_r : (Y₁ 0 0 - Y₁ 1 1) + (Y₂ 0 1 + Y₂ 1 0) = 0)
    (hep1_i : (Y₁ 0 1 + Y₁ 1 0) - (Y₂ 0 0 - Y₂ 1 1) = 0) :
    ∃ eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ,
      Y₁ = r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 ∧
      Y₂ = r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I := by
  let mkC (x y : ℝ) : ℂ := ⟨x, y⟩
  let e_1 := mkC ((Y₁ 0 0 + Y₁ 1 1) / 2) ((Y₁ 1 0 - Y₁ 0 1) / 2)
  let e_i := mkC ((Y₂ 0 0 + Y₂ 1 1) / 2) ((Y₂ 1 0 - Y₂ 0 1) / 2)
  let ep_1 := mkC ((Y₁ 0 0 - Y₁ 1 1) / 2) ((Y₁ 0 1 + Y₁ 1 0) / 2)
  let b_1 := mkC ((Y₁ 0 2 + Y₁ 1 3) / 2) ((Y₁ 1 2 - Y₁ 0 3) / 2)
  let b_i := mkC ((Y₂ 0 2 + Y₂ 1 3) / 2) ((Y₂ 1 2 - Y₂ 0 3) / 2)
  let bp_1 := mkC ((Y₁ 0 2 - Y₁ 1 3) / 2) ((Y₁ 0 3 + Y₁ 1 2) / 2)
  let bp_i := mkC ((Y₂ 0 2 - Y₂ 1 3) / 2) ((Y₂ 0 3 + Y₂ 1 2) / 2)
  let gp_1 := mkC ((Y₁ 2 2 - Y₁ 3 3) / 2) ((Y₁ 2 3 + Y₁ 3 2) / 2)
  let gp_i := mkC ((Y₂ 2 2 - Y₂ 3 3) / 2) ((Y₂ 2 3 + Y₂ 3 2) / 2)
  have hlin1 : ∀ u v : ℂ, (u - Complex.I * v) / 2 * 1 + (u + Complex.I * v) / 2 * star (1 : ℂ) = u := by
    intro u v; simp only [mul_one, star_one]; ring
  have hlinI : ∀ u v : ℂ, (u - Complex.I * v) / 2 * Complex.I +
      (u + Complex.I * v) / 2 * star (Complex.I : ℂ) = v := by
    intro u v
    have hs : star (Complex.I : ℂ) = -Complex.I := by simp
    rw [hs]; ring_nf; simp only [Complex.I_sq]; ring
  have hst1 : star (1 : ℂ) = 1 := star_one ℂ
  have hstI : star (Complex.I : ℂ) = -Complex.I := by simp
  refine ⟨(e_1 - Complex.I * e_i) / 2, (e_1 + Complex.I * e_i) / 2,
          ep_1,
          (b_1 - Complex.I * b_i) / 2, (b_1 + Complex.I * b_i) / 2,
          (bp_1 - Complex.I * bp_i) / 2, (bp_1 + Complex.I * bp_i) / 2,
          (gp_1 - Complex.I * gp_i) / 2, (gp_1 + Complex.I * gp_i) / 2, ?_, ?_⟩
  · have htr1' : Y₁ 0 0 + Y₁ 1 1 + Y₁ 2 2 + Y₁ 3 3 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htr1
    have horth1' : -Y₁ 1 0 + Y₁ 0 1 + Y₁ 2 0 + Y₁ 3 1 - Y₁ 3 2 + Y₁ 2 3 = 0 := by
      simp only [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at horth1
      linarith
    dsimp only [r2NormalFormY]
    rw [hlin1 e_1 e_i, hlin1 b_1 b_i, hlin1 bp_1 bp_i, hlin1 gp_1 gp_i, hst1, mul_one]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [mkC, e_1, ep_1, b_1, bp_1, gp_1, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons, Complex.one_re, Complex.one_im,
        hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2] <;>
      linarith
  · have htr2' : Y₂ 0 0 + Y₂ 1 1 + Y₂ 2 2 + Y₂ 3 3 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four] using htr2
    have horth2' : -Y₂ 1 0 + Y₂ 0 1 + Y₂ 2 0 + Y₂ 3 1 - Y₂ 3 2 + Y₂ 2 3 = 0 := by
      simp only [erDefectiveX, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at horth2
      linarith
    have hep_i : ep_1 * star (Complex.I : ℂ) = mkC ((Y₂ 0 0 - Y₂ 1 1) / 2) ((Y₂ 0 1 + Y₂ 1 0) / 2) := by
      rw [hstI]
      apply Complex.ext
      · simp only [mkC, ep_1, Complex.mul_re, Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im]
        linarith
      · simp only [mkC, ep_1, Complex.mul_im, Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im]
        linarith
    dsimp only [r2NormalFormY]
    rw [hlinI e_1 e_i, hlinI b_1 b_i, hlinI bp_1 bp_i, hlinI gp_1 gp_i, hep_i]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [mkC, e_i, b_i, bp_i, gp_i, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
        Fin.isValue, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons, Complex.I_re, Complex.I_im,
        hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2] <;>
      linarith

private theorem r2_kill_ep1_by_centralizer
    (V₁ V₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hll1 : V₁ 2 0 = 1 ∧ V₁ 2 1 = 0 ∧ V₁ 3 0 = 0 ∧ V₁ 3 1 = -1)
    (hll2 : V₂ 2 0 = 0 ∧ V₂ 2 1 = 1 ∧ V₂ 3 0 = 1 ∧ V₂ 3 1 = 0) :
    let br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
    let bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
    let Q := r2Centralizer 1 0 br bi
    let Y₁ := Q * V₁ * Q⁻¹
    let Y₂ := Q * V₂ * Q⁻¹
    Q.det = 1 ∧ Q * erDefectiveX * Q⁻¹ = erDefectiveX ∧
    (Y₁ 2 0 = 1 ∧ Y₁ 2 1 = 0 ∧ Y₁ 3 0 = 0 ∧ Y₁ 3 1 = -1) ∧
    (Y₂ 2 0 = 0 ∧ Y₂ 2 1 = 1 ∧ Y₂ 3 0 = 1 ∧ Y₂ 3 1 = 0) ∧
    ((Y₁ 0 0 - Y₁ 1 1) + (Y₂ 0 1 + Y₂ 1 0) = 0) ∧
    ((Y₁ 0 1 + Y₁ 1 0) - (Y₂ 0 0 - Y₂ 1 1) = 0) := by
  dsimp only
  set br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
  set bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
  set Q := r2Centralizer 1 0 br bi
  have hQinv : Q⁻¹ = r2Centralizer 1 0 (-br) (-bi) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Q, r2Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
  have hQdet : Q.det = 1 := by rw [r2Centralizer_det]; norm_num
  refine ⟨hQdet, r2Centralizer_conj_X 1 0 br bi (by norm_num), ?_, ?_, ?_, ?_⟩
  · rw [hQinv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q, r2Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2,
        mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero]
  · rw [hQinv]
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Q, r2Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2,
        mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero]
  · rw [hQinv]
    simp only [Q, r2Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2, hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2, br, bi]
    ring
  · rw [hQinv]
    simp only [Q, r2Centralizer, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      hll1.1, hll1.2.1, hll1.2.2.1, hll1.2.2.2, hll2.1, hll2.2.1, hll2.2.2.1, hll2.2.2.2, br, bi]
    ring

private theorem r2_exists_unit_complex_sqrt (z : ℂ) (hz : z ≠ 0) :
    ∃ ur ui : ℝ, ur ^ 2 + ui ^ 2 = 1 ∧
      (⟨ur, ui⟩ : ℂ) ^ 2 * star z = ((Real.sqrt (Complex.normSq z) : ℝ) : ℂ) := by
  let r := Real.sqrt (Complex.normSq z)
  have hns : 0 < Complex.normSq z := Complex.normSq_pos.mpr hz
  have hr_pos : 0 < r := Real.sqrt_pos.mpr hns
  have hr_sq : r ^ 2 = z.re ^ 2 + z.im ^ 2 := by
    have := Real.sq_sqrt hns.le
    simpa [r, Complex.normSq_apply, sq] using this
  have hX_le : |z.re| ≤ r := by
    have h1 : |z.re| ^ 2 ≤ r ^ 2 := by rw [sq_abs, hr_sq]; nlinarith only [sq_nonneg z.im]
    nlinarith only [h1, abs_nonneg z.re, hr_pos]
  have hp1 : 0 ≤ (r + z.re) / (2 * r) := div_nonneg (by linarith [neg_abs_le z.re]) (by linarith)
  have hp2 : 0 ≤ (r - z.re) / (2 * r) := div_nonneg (by linarith [le_abs_self z.re]) (by linarith)
  let ur := Real.sqrt ((r + z.re) / (2 * r))
  let sgn : ℝ := if 0 ≤ z.im then 1 else -1
  let ui := sgn * Real.sqrt ((r - z.re) / (2 * r))
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  have hur_sq : ur ^ 2 = (r + z.re) / (2 * r) := Real.sq_sqrt hp1
  have hui_sq : ui ^ 2 = (r - z.re) / (2 * r) := by
    dsimp [ui]; rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hp2]
  have hprod : 2 * ur * ui = z.im / r := by
    dsimp only [ur, ui]
    have hmul : Real.sqrt ((r + z.re) / (2 * r)) * Real.sqrt ((r - z.re) / (2 * r)) =
        Real.sqrt (((r + z.re) / (2 * r)) * ((r - z.re) / (2 * r))) :=
      (Real.sqrt_mul hp1 _).symm
    have heq : ((r + z.re) / (2 * r)) * ((r - z.re) / (2 * r)) = (z.im / (2 * r)) ^ 2 := by
      field_simp [hr_pos.ne']
      linear_combination hr_sq
    calc
      2 * Real.sqrt ((r + z.re) / (2 * r)) * (sgn * Real.sqrt ((r - z.re) / (2 * r)))
          = sgn * (2 * Real.sqrt ((z.im / (2 * r)) ^ 2)) := by rw [← heq, ← hmul]; ring
      _ = sgn * (2 * |z.im / (2 * r)|) := by rw [Real.sqrt_sq_eq_abs]
      _ = sgn * (|z.im| / r) := by
            rw [abs_div, abs_of_pos (by linarith : 0 < 2 * r)]; field_simp [hr_pos.ne']
      _ = z.im / r := by
            dsimp [sgn]; split_ifs with him
            · rw [one_mul, abs_of_nonneg him]
            · rw [abs_of_neg (not_le.mp him)]; ring
  refine ⟨ur, ui, ?_, ?_⟩
  · rw [hur_sq, hui_sq]; field_simp [hr_pos.ne']; ring
  · apply Complex.ext
    · simp only [sq, Complex.mul_re, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im, Complex.ofReal_re]
      have h1 : (ur * ur - ui * ui) * z.re - (ur * ui + ui * ur) * (-z.im) =
          (ur ^ 2 - ui ^ 2) * z.re + (2 * ur * ui) * z.im := by ring
      rw [h1, hur_sq, hui_sq, hprod]
      field_simp [hr_pos.ne']
      linarith [hr_sq]
    · simp only [sq, Complex.mul_re, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im, Complex.ofReal_im]
      have h2 : (ur * ur - ui * ui) * (-z.im) + (ur * ui + ui * ur) * z.re =
          -(ur ^ 2 - ui ^ 2) * z.im + (2 * ur * ui) * z.re := by ring
      rw [h2, hur_sq, hui_sq, hprod]
      field_simp [hr_pos.ne']
      ring

private def r2RawY (e ep b bp gp ζ : ℂ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![e.re + ep.re, -e.im + ep.im, b.re + bp.re, -b.im + bp.im;
     e.im + ep.im,  e.re - ep.re, b.im + bp.im,  b.re - bp.re;
     ζ.re,          ζ.im,         -e.re + gp.re, e.im + gp.im;
     ζ.im,         -ζ.re,         -e.im + gp.im, -e.re - gp.re]

private theorem r2_rotate_rawY (ur ui : ℝ) (hu : ur ^ 2 + ui ^ 2 = 1) (e ep b bp gp ζ : ℂ) :
    let u : ℂ := ⟨ur, ui⟩
    let w : ℂ := u ^ 2
    r2Centralizer ur (-ui) 0 0 * r2RawY e (ep * w) b (bp * w) (gp * w) (ζ * w) *
      r2Centralizer ur ui 0 0 = r2RawY e ep b bp gp ζ := by
  dsimp only
  have hwr : ((⟨ur, ui⟩ : ℂ) ^ 2).re = ur ^ 2 - ui ^ 2 := by simp [sq]
  have hwi : ((⟨ur, ui⟩ : ℂ) ^ 2).im = 2 * ur * ui := by simp [sq]; ring
  have hmul_re (z : ℂ) : (z * (⟨ur, ui⟩ : ℂ) ^ 2).re = z.re * (ur ^ 2 - ui ^ 2) - z.im * (2 * ur * ui) := by
    rw [Complex.mul_re, hwr, hwi]
  have hmul_im (z : ℂ) : (z * (⟨ur, ui⟩ : ℂ) ^ 2).im = z.re * (2 * ur * ui) + z.im * (ur ^ 2 - ui ^ 2) := by
    rw [Complex.mul_im, hwr, hwi]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r2Centralizer, r2RawY, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      hmul_re, hmul_im, mul_zero, zero_mul, add_zero, zero_add] <;>
    (have h1 : ur ^ 2 + ui ^ 2 - 1 = 0 := by linarith;
     first
     | linear_combination e.re * h1 + ep.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -e.im * h1 + ep.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination e.im * h1 + ep.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination e.re * h1 - ep.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination b.re * h1 + bp.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -b.im * h1 + bp.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination b.im * h1 + bp.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination b.re * h1 - bp.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination ζ.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination ζ.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -ζ.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -e.re * h1 + gp.re * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination e.im * h1 + gp.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -e.im * h1 + gp.im * (ur ^ 2 + ui ^ 2 + 1) * h1
     | linear_combination -e.re * h1 - gp.re * (ur ^ 2 + ui ^ 2 + 1) * h1)

private theorem r2NormalFormY_linear (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (x y : ℝ) :
    x • r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 +
      y • r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I =
    r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 ⟨x, y⟩ := by
  have hlin (z1 z2 : ℂ) :
      (x : ℂ) * (z1 * 1 + z2 * star (1 : ℂ)) + (y : ℂ) * (z1 * Complex.I + z2 * star Complex.I) =
      z1 * ⟨x, y⟩ + z2 * star (⟨x, y⟩ : ℂ) := by
    apply Complex.ext <;> simp <;> ring
  have hlin_ep (z2 : ℂ) :
      (x : ℂ) * (z2 * star (1 : ℂ)) + (y : ℂ) * (z2 * star Complex.I) =
      z2 * star (⟨x, y⟩ : ℂ) := by
    apply Complex.ext <;> simp <;> ring
  have hre_lin (z1 z2 : ℂ) :
      x * (z1 * 1 + z2 * star (1 : ℂ)).re + y * (z1 * Complex.I + z2 * star Complex.I).re =
      (z1 * ⟨x, y⟩ + z2 * star (⟨x, y⟩ : ℂ)).re := by
    have := congrArg Complex.re (hlin z1 z2)
    simpa [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im] using this
  have him_lin (z1 z2 : ℂ) :
      x * (z1 * 1 + z2 * star (1 : ℂ)).im + y * (z1 * Complex.I + z2 * star Complex.I).im =
      (z1 * ⟨x, y⟩ + z2 * star (⟨x, y⟩ : ℂ)).im := by
    have := congrArg Complex.im (hlin z1 z2)
    simpa [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im] using this
  have hre_ep (z2 : ℂ) :
      x * (z2 * star (1 : ℂ)).re + y * (z2 * star Complex.I).re =
      (z2 * star (⟨x, y⟩ : ℂ)).re := by
    have := congrArg Complex.re (hlin_ep z2)
    simpa [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im] using this
  have him_ep (z2 : ℂ) :
      x * (z2 * star (1 : ℂ)).im + y * (z2 * star Complex.I).im =
      (z2 * star (⟨x, y⟩ : ℂ)).im := by
    have := congrArg Complex.im (hlin_ep z2)
    simpa [Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im] using this
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r2NormalFormY, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      Complex.one_re, Complex.one_im, Complex.I_re, Complex.I_im] <;>
    linarith [hre_lin eps1 eps2, him_lin eps1 eps2, hre_ep ep2, him_ep ep2,
      hre_lin b1 b2, him_lin b1 b2, hre_lin bp1 bp2, him_lin bp1 bp2,
      hre_lin gp1 gp2, him_lin gp1 gp2]

private theorem r2_rotate_normalForm
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ur ui : ℝ) (hu : ur ^ 2 + ui ^ 2 = 1) :
    let u : ℂ := ⟨ur, ui⟩
    let w : ℂ := u ^ 2
    let Y₁' := r2NormalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) 1
    let Y₂' := r2NormalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) Complex.I
    R2TensorEquiv
      (![1, erDefectiveX, r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
         r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I])
      (![1, erDefectiveX, Y₁', Y₂']) := by
  dsimp only
  let u : ℂ := ⟨ur, ui⟩
  let w : ℂ := u ^ 2
  let Y₁' := r2NormalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
    (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) 1
  let Y₂' := r2NormalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
    (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) Complex.I
  change R2TensorEquiv
    (![1, erDefectiveX, r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
       r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I])
    (![1, erDefectiveX, Y₁', Y₂'])
  have hw_re : w.re = ur ^ 2 - ui ^ 2 := by simp [w, u, sq]
  have hw_im : w.im = 2 * ur * ui := by simp [w, u, sq]; ring
  have hw_norm : w.re ^ 2 + w.im ^ 2 = 1 := by
    rw [hw_re, hw_im]; linear_combination (ur ^ 2 + ui ^ 2 + 1) * hu
  have hww : w * star w = 1 := by
    apply Complex.ext
    · simp only [Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.one_re]
      linarith [hw_norm]
    · simp only [Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.one_im]
      ring
  have hww' : star w * w = 1 := by rw [mul_comm]; exact hww
  let Q := r2Centralizer ur ui 0 0
  have hQdet : Q.det = 1 := by rw [r2Centralizer_det, hu]; norm_num
  have hQinv : Q⁻¹ = r2Centralizer ur (-ui) 0 0 := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Q, r2Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;>
      first | linear_combination hu | ring
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       0, 0, w.re, w.im;
       0, 0, -w.im, w.re]
  have hRdet : R.det = 1 := by
    rw [Matrix.det_succ_row_zero]
    simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    linear_combination hw_norm
  have hQinv_det : Q⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, hQdet]; simp
  have hQinv_inv : (Q⁻¹)⁻¹ = Q := by
    apply Matrix.inv_eq_right_inv
    exact Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr (by rw [hQdet]; norm_num))
  have hraw (ζ : ℂ) :
      r2NormalFormY (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) (ζ * w) =
      r2RawY (eps1 * ζ + eps2 * star ζ) ((ep2 * star ζ) * w)
        (b1 * ζ + b2 * star ζ) ((bp1 * ζ + bp2 * star ζ) * w)
        ((gp1 * ζ + gp2 * star ζ) * w) (ζ * w) := by
    change r2RawY _ _ _ _ _ _ = r2RawY _ _ _ _ _ _
    have hA (z1 z2 : ℂ) : z1 * star w * (ζ * w) + z2 * w * star (ζ * w) = z1 * ζ + z2 * star ζ := by
      rw [star_mul, show z1 * star w * (ζ * w) = z1 * ζ * (star w * w) by ring,
          show z2 * w * (star w * star ζ) = z2 * star ζ * (w * star w) by ring,
          hww', hww, mul_one, mul_one]
    have hB (z1 z2 : ℂ) : z1 * (ζ * w) + z2 * w ^ 2 * star (ζ * w) = (z1 * ζ + z2 * star ζ) * w := by
      rw [star_mul, show z2 * w ^ 2 * (star w * star ζ) = z2 * star ζ * w * (w * star w) by ring,
          hww, mul_one]; ring
    have hC (z2 : ℂ) : z2 * w ^ 2 * star (ζ * w) = z2 * star ζ * w := by
      rw [star_mul, show z2 * w ^ 2 * (star w * star ζ) = z2 * star ζ * w * (w * star w) by ring,
          hww, mul_one]
    rw [hA eps1 eps2, hC ep2, hA b1 b2, hB bp1 bp2, hB gp1 gp2]
  refine ⟨Q⁻¹, R, hQinv_det, by rw [hRdet]; norm_num, fun k => ?_⟩
  rw [hQinv_inv]
  fin_cases k
  · simp [R, Fin.sum_univ_four,
      Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr (by rw [hQdet]; norm_num))]
  · have hsum1 : (∑ h : Fin 4, R 1 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) =
        erDefectiveX := by
      simp [R, Fin.sum_univ_four]
    change erDefectiveX =
      Q⁻¹ * (∑ h : Fin 4, R 1 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) * Q
    rw [hsum1]
    dsimp only [Q]
    rw [Matrix.mul_assoc, ← r2Centralizer_comm_X, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul (r2Centralizer ur ui 0 0)
        (isUnit_iff_ne_zero.mpr (by rw [r2Centralizer_det, hu]; norm_num)),
      Matrix.one_mul]
  · have hsum2 : (∑ h : Fin 4, R 2 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) =
        w.re • Y₁' + w.im • Y₂' := by
      simp [R, Fin.sum_univ_four]
    change r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 =
      Q⁻¹ * (∑ h : Fin 4, R 2 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) * Q
    rw [hsum2, r2NormalFormY_linear, show (⟨w.re, w.im⟩ : ℂ) = 1 * w by rw [one_mul],
      hraw 1, hQinv]
    exact (r2_rotate_rawY ur ui hu _ _ _ _ _ 1).symm
  · have hsum3 : (∑ h : Fin 4, R 3 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) =
        (-w.im) • Y₁' + w.re • Y₂' := by
      simp [R, Fin.sum_univ_four]
    change r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I =
      Q⁻¹ * (∑ h : Fin 4, R 3 h • (![1, erDefectiveX, Y₁', Y₂'] : Tensor3 ℝ 4 4 4) h) * Q
    have hIw : (⟨-w.im, w.re⟩ : ℂ) = Complex.I * w := by apply Complex.ext <;> simp
    rw [hsum3, r2NormalFormY_linear, hIw, hraw Complex.I, hQinv]
    exact (r2_rotate_rawY ur ui hu _ _ _ _ _ Complex.I).symm

/-! ### Part 2: Complexification `T(s, p, q)` and Polynomial Extension -/

private def R2Tmat {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) :
    Matrix (Fin 4) (Fin 4) R :=
  let c := algebraMap ℂ R
  let e := c eps1 * p + c eps2 * q
  let ec := c (star eps2) * p + c (star eps1) * q
  let ep := c ep2 * q
  let epc := c (star ep2) * p
  let b := c b1 * p + c b2 * q
  let bc := c (star b2) * p + c (star b1) * q
  let bp := c bp1 * p + c bp2 * q
  let bpc := c (star bp2) * p + c (star bp1) * q
  let gp := c gp1 * p + c gp2 * q
  let gpc := c (star gp2) * p + c (star gp1) * q
  !![c Complex.I * s + e,   ep,                    s + b,   bp;
     epc,                   -(c Complex.I) * s + ec, bpc,     s + bc;
     0,                     p,                     c Complex.I * s - e, gp;
     q,                     0,                     gpc,     -(c Complex.I) * s - ec]

private def R2PpolyR {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) : R :=
  let T := R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q
  (T * T * T).trace

private def R2QpolyR {R : Type*} [CommRing R] [Algebra ℂ R]
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s p q : R) : R :=
  let T := R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q
  16 * T.det - ((T * T).trace) ^ 2

private def R2Ppoly (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q : ℂ) : ℂ :=
  R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q

private def R2Qpoly (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q : ℂ) : ℂ :=
  R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q

private def r2Cmat : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1,  Complex.I, 0, 0;
     1, -Complex.I, 0, 0;
     0,  0,         1,  Complex.I;
     0,  0,         1, -Complex.I]

private def r2Cinv : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1/2, 1/2, 0, 0;
     -Complex.I/2, Complex.I/2, 0, 0;
     0, 0, 1/2, 1/2;
     0, 0, -Complex.I/2, Complex.I/2]

private theorem r2_I_pow3 : (Complex.I : ℂ) ^ 3 = -Complex.I := by
  rw [show (3 : ℕ) = 2 + 1 from rfl, pow_succ, Complex.I_sq]; ring

private theorem r2_I_pow4 : (Complex.I : ℂ) ^ 4 = 1 := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, Complex.I_sq]; ring

private theorem r2_star_I_eq : star (Complex.I : ℂ) = -Complex.I := by
  simp

private theorem r2_star_I_div2 : star (Complex.I / 2 : ℂ) = -Complex.I / 2 := by
  simp

private theorem r2_star_ofReal_eq (r : ℝ) : star (r : ℂ) = (r : ℂ) := by
  simp

private theorem r2Cmat_mul_Cinv : r2Cmat * r2Cinv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r2Cmat, r2Cinv, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      ↓reduceIte, mul_zero, zero_mul, add_zero, zero_add] <;>
    (ring_nf; simp only [Complex.I_sq]; ring)

private theorem r2Cinv_mul_Cmat : r2Cinv * r2Cmat = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [r2Cmat, r2Cinv, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      ↓reduceIte, mul_zero, zero_mul, add_zero, zero_add] <;>
    first | (ring; done) | (ring_nf; simp only [Complex.I_sq]; ring)

private theorem r2Cmat_conj_normalForm
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (s pr qr : ℝ) :
    let Y₁ := r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1
    let Y₂ := r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I
    let Mreal := s • erDefectiveX + pr • Y₁ + qr • Y₂
    r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv =
      R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    apply Complex.ext <;>
    simp only [r2Cmat, r2Cinv, R2Tmat, erDefectiveX, r2NormalFormY, Matrix.mul_apply, Fin.sum_univ_four,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Algebra.algebraMap_self, RingHom.id_apply,
      Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Complex.coe_algebraMap,
      Complex.star_def, Complex.conj_re, Complex.conj_im,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im,
      mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul, neg_zero] <;>
    ring

private theorem r2_poly_eq_zero_of_eval_real (f : Polynomial ℂ)
    (h : ∀ r : ℝ, f.eval (r : ℂ) = 0) : f = 0 := by
  by_contra hf
  have hinf : Set.Infinite (Set.range (fun r : ℝ => (r : ℂ))) :=
    Set.infinite_range_of_injective Complex.ofReal_injective
  have hsub : Set.range (fun r : ℝ => (r : ℂ)) ⊆ (f.roots.toFinset : Set ℂ) := by
    rintro _ ⟨r, rfl⟩
    simp [Polynomial.mem_roots hf, h r]
  exact hinf ((f.roots.toFinset.finite_toSet).subset hsub)

private theorem r2Tmat_map_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).map (Polynomial.evalRingHom z) =
      R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [R2Tmat, Polynomial.algebraMap_eq]

private theorem r2_ringHom_map_trace {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (A : Matrix (Fin 4) (Fin 4) R) :
    f A.trace = (A.map f).trace := by
  simp [Matrix.trace, Matrix.diag, map_sum]

private theorem r2_matrix_map_mul {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (A B : Matrix (Fin 4) (Fin 4) R) :
    (A * B).map f = A.map f * B.map f := by
  ext i j; simp [Matrix.mul_apply, map_sum, map_mul]

private theorem r2Ppoly_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).eval z =
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  change (Polynomial.evalRingHom z) (R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q) = _
  unfold R2Ppoly R2PpolyR
  dsimp only
  rw [r2_ringHom_map_trace, r2_matrix_map_mul, r2_matrix_map_mul, r2Tmat_map_eval]

private theorem r2Qpoly_eval (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (s p q : Polynomial ℂ) (z : ℂ) :
    (R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q).eval z =
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s.eval z) (p.eval z) (q.eval z) := by
  change (Polynomial.evalRingHom z) (R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q) = _
  unfold R2Qpoly R2QpolyR
  dsimp only
  rw [map_sub, map_mul, map_ofNat, RingHom.map_det, RingHom.mapMatrix_apply, map_pow,
    r2_ringHom_map_trace, r2_matrix_map_mul, r2Tmat_map_eval]

private theorem r2_PQ_vanish_all_complex
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP : ∀ s pr qr : ℝ, R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0)
    (hQ : ∀ s pr qr : ℝ, R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0) :
    (∀ s p q : ℂ, R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) ∧
    (∀ s p q : ℂ, R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) := by
  have hP1 : ∀ (s : ℂ) (pr qr : ℝ), R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    intro s pr qr
    let f := R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Polynomial.X
      (Polynomial.C ((pr : ℂ) + Complex.I * (qr : ℂ)))
      (Polynomial.C ((pr : ℂ) - Complex.I * (qr : ℂ)))
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Ppoly_eval]; simpa using hP r pr qr)
    have hs := congrArg (Polynomial.eval s) hf
    dsimp [f] at hs; rw [r2Ppoly_eval] at hs; simpa using hs
  have hP2 : ∀ (s x : ℂ) (qr : ℝ), R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * (qr : ℂ)) (x - Complex.I * (qr : ℂ)) = 0 := by
    intro s x qr
    let f := R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.X + Polynomial.C (Complex.I * (qr : ℂ)))
      (Polynomial.X - Polynomial.C (Complex.I * (qr : ℂ)))
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Ppoly_eval]; simpa using hP1 s r qr)
    have hx := congrArg (Polynomial.eval x) hf
    dsimp [f] at hx; rw [r2Ppoly_eval] at hx; simpa using hx
  have hP3 : ∀ (s x y : ℂ), R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * y) (x - Complex.I * y) = 0 := by
    intro s x y
    let f := R2PpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.C x + Polynomial.C Complex.I * Polynomial.X)
      (Polynomial.C x - Polynomial.C Complex.I * Polynomial.X)
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Ppoly_eval]; simpa using hP2 s x r)
    have hy := congrArg (Polynomial.eval y) hf
    dsimp [f] at hy; rw [r2Ppoly_eval] at hy; simpa using hy
  have hQ1 : ∀ (s : ℂ) (pr qr : ℝ), R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    intro s pr qr
    let f := R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Polynomial.X
      (Polynomial.C ((pr : ℂ) + Complex.I * (qr : ℂ)))
      (Polynomial.C ((pr : ℂ) - Complex.I * (qr : ℂ)))
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Qpoly_eval]; simpa using hQ r pr qr)
    have hs := congrArg (Polynomial.eval s) hf
    dsimp [f] at hs; rw [r2Qpoly_eval] at hs; simpa using hs
  have hQ2 : ∀ (s x : ℂ) (qr : ℝ), R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * (qr : ℂ)) (x - Complex.I * (qr : ℂ)) = 0 := by
    intro s x qr
    let f := R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.X + Polynomial.C (Complex.I * (qr : ℂ)))
      (Polynomial.X - Polynomial.C (Complex.I * (qr : ℂ)))
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Qpoly_eval]; simpa using hQ1 s r qr)
    have hx := congrArg (Polynomial.eval x) hf
    dsimp [f] at hx; rw [r2Qpoly_eval] at hx; simpa using hx
  have hQ3 : ∀ (s x y : ℂ), R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s
      (x + Complex.I * y) (x - Complex.I * y) = 0 := by
    intro s x y
    let f := R2QpolyR eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (Polynomial.C s)
      (Polynomial.C x + Polynomial.C Complex.I * Polynomial.X)
      (Polynomial.C x - Polynomial.C Complex.I * Polynomial.X)
    have hf : f = 0 := r2_poly_eq_zero_of_eval_real f (fun r => by
      dsimp [f]; rw [r2Qpoly_eval]; simpa using hQ2 s x r)
    have hy := congrArg (Polynomial.eval y) hf
    dsimp [f] at hy; rw [r2Qpoly_eval] at hy; simpa using hy
  constructor
  · intro s p q
    have hp : (p + q) / 2 + Complex.I * ((p - q) / (2 * Complex.I)) = p := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    have hq : (p + q) / 2 - Complex.I * ((p - q) / (2 * Complex.I)) = q := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    simpa only [hp, hq] using hP3 s ((p + q) / 2) ((p - q) / (2 * Complex.I))
  · intro s p q
    have hp : (p + q) / 2 + Complex.I * ((p - q) / (2 * Complex.I)) = p := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    have hq : (p + q) / 2 - Complex.I * ((p - q) / (2 * Complex.I)) = q := by
      have hI : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
      field_simp [hI]; ring
    simpa only [hp, hq] using hQ3 s ((p + q) / 2) ((p - q) / (2 * Complex.I))

private theorem r2_det_Tmat_expand (M : Matrix (Fin 4) (Fin 4) ℂ)
    (h20 : M 2 0 = 0) (h31 : M 3 1 = 0) :
    M.det =
      M 0 0 * (M 1 1 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (M 2 1 * M 3 3) + M 1 3 * (M 2 1 * M 3 2)) -
      M 0 1 * (M 1 0 * (M 2 2 * M 3 3 - M 2 3 * M 3 2) - M 1 2 * (-M 2 3 * M 3 0) + M 1 3 * (-M 2 2 * M 3 0)) +
      M 0 2 * (M 1 0 * (-M 2 3 * M 3 1) + M 1 0 * (M 2 1 * M 3 3) - M 1 1 * (-M 2 3 * M 3 0) - M 1 3 * (M 2 1 * M 3 0)) -
      M 0 3 * (M 1 0 * (M 2 1 * M 3 2) - M 1 1 * (-M 2 2 * M 3 0) - M 1 2 * (M 2 1 * M 3 0)) := by
  rw [Matrix.det_succ_row_zero]
  simp [h20, h31, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem r2_low_order_elim
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP : ∀ s p q : ℂ, R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0)
    (hQ : ∀ s p q : ℂ, R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) :
    ep2 = 2 * Complex.I * star eps1 ^ 2 ∧
    gp2 = -(2 * Complex.I * eps2 ^ 2) ∧
    gp1 = Complex.I / 2 - 4 * Complex.I * eps1 * eps2 := by
  have hp101 : R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 -
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 =
      3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2 := by
    simp only [R2Ppoly, R2PpolyR, R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring
  have hq101 : (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 =
      16 * (Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2) := by
    simp only [R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl,
        r2_det_Tmat_expand _ rfl rfl,
        r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf; simp only [Complex.I_sq]; ring
  have heq_p101 : 3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2 = 0 := by
    rw [← hp101, hP, hP, sub_self]
  have heq_q101 : Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2 = 0 := by
    have h0 : (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1 = 0 := by
      rw [hQ, hQ, hQ]; ring
    rw [hq101] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have hep2 : ep2 = 2 * Complex.I * star eps1 ^ 2 := by
    have h := congrArg (fun z => z / 6) (show (3 * ep2 - 6 * Complex.I * star eps1 ^ 2 + 6 * Complex.I * eps2 ^ 2 + 3 * gp2) -
        3 * Complex.I * (Complex.I * ep2 + 2 * star eps1 ^ 2 + 2 * eps2 ^ 2 - Complex.I * gp2) = 0 by
      rw [heq_p101, heq_q101]; ring)
    ring_nf at h; simp only [Complex.I_sq] at h
    linear_combination h
  have hgp2 : gp2 = -(2 * Complex.I * eps2 ^ 2) := by
    rw [hep2] at heq_p101
    linear_combination heq_p101 / 3
  have hp111 : (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) =
      2 * (12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 + 3 * gp1 + 3 * star gp1) := by
    simp only [R2Ppoly, R2PpolyR, R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring
  have hq111 : ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1)) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) =
      32 * (4 * eps1 * eps2 + 4 * star eps1 * star eps2 - Complex.I * gp1 + Complex.I * star gp1 - 1) := by
    simp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul]
    ring_nf; simp only [Complex.I_sq]; ring
  have heq_p111 : 12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 +
      3 * gp1 + 3 * star gp1 = 0 := by
    have h0 : (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) = 0 := by
      rw [hP, hP, hP, hP]; ring
    rw [hp111] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have heq_q111 : 4 * eps1 * eps2 + 4 * star eps1 * star eps2 -
      Complex.I * gp1 + Complex.I * star gp1 - 1 = 0 := by
    have h0 : ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1) -
      ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) +
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1)) / 2 -
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) = 0 := by
      rw [hQ, hQ, hQ, hQ, hQ, hQ]; ring
    rw [hq111] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  have hgp1 : gp1 = Complex.I / 2 - 4 * Complex.I * eps1 * eps2 := by
    have h : (12 * Complex.I * eps1 * eps2 - 12 * Complex.I * star eps1 * star eps2 +
        3 * gp1 + 3 * star gp1) +
        3 * Complex.I * (4 * eps1 * eps2 + 4 * star eps1 * star eps2 -
        Complex.I * gp1 + Complex.I * star gp1 - 1) = 0 := by
      rw [heq_p111, heq_q111]; ring
    ring_nf at h; simp only [Complex.I_sq] at h
    linear_combination h / 6
  exact ⟨hep2, hgp2, hgp1⟩

/-! ### Part 3: Identification of `r2NormalFormY` with `er2Slice` and `defectiveTensor` -/

private theorem r2NormalFormY_eq_er2Slice (a c : ℂ) (w : ℝ) (z : ℂ) :
    let A : ℂ := ((a.re ^ 2 + a.im ^ 2 : ℝ) : ℂ)
    let C : ℂ := ((c.re ^ 2 + c.im ^ 2 : ℝ) : ℂ)
    let ω : ℂ := A - C - (1 / 4 : ℂ) + Complex.I * (w : ℂ)
    let b1 := 2 * Complex.I * star c * (A + C) - Complex.I * a / 2 - 2 * star c * (w : ℂ)
    let b2 := -2 * Complex.I * star a * A + 6 * Complex.I * star a * C -
      2 * star a * (w : ℂ) - Complex.I * c / 2
    let bp1 := -(A + C + (1 / 4 : ℂ) + Complex.I * (w : ℂ)) ^ 2
    let bp2 := 4 * star a * c * star ω - star a ^ 2
    r2NormalFormY a c (2 * Complex.I * star a ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * a * c) (-(2 * Complex.I * c ^ 2)) z =
    er2Slice a c w z := by
  dsimp only [r2NormalFormY, er2Slice]
  have hgp : (Complex.I / 2 - 4 * Complex.I * a * c) * z + -(2 * Complex.I * c ^ 2) * star z =
      (Complex.I / 2 - 4 * Complex.I * a * c) * z - 2 * Complex.I * c ^ 2 * starRingEnd ℂ z := by
    change _ = (Complex.I / 2 - 4 * Complex.I * a * c) * z - 2 * Complex.I * c ^ 2 * star z
    ring
  have hst (x : ℂ) : star x = starRingEnd ℂ x := rfl
  simp only [hst] at hgp ⊢
  rw [hgp]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [er2Block, er2Conf, er2Anti, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.add_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
      Matrix.tail_cons, Complex.neg_re, Complex.neg_im, neg_neg, sub_eq_add_neg]

set_option maxHeartbeats 2000000 in
private theorem r2_branch_I_eq_er2Complex
    (eps1 eps2 b1 b2 bp1 bp2 : ℂ) (he1 : eps1 ≠ 0) (he2 : eps2 ≠ 0)
    (hP : ∀ s p q : ℂ, R2Ppoly eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) s p q = 0)
    (hQ : ∀ s p q : ℂ, R2Qpoly eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) s p q = 0) :
    ∃ w : ℝ,
      (![1, erDefectiveX,
         r2NormalFormY eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
           (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) 1,
         r2NormalFormY eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
           (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) Complex.I]
        : Tensor3 ℝ 4 4 4) = er2ComplexTensor eps1 eps2 w := by
  set ep2 := 2 * Complex.I * star eps1 ^ 2
  set gp2 := -(2 * Complex.I * eps2 ^ 2)
  set gp1 := Complex.I / 2 - 4 * Complex.I * eps1 * eps2
  have hstar_ep2 : star ep2 = -(2 * Complex.I * eps1 ^ 2) := by simp [ep2]
  have hstar_gp2 : star gp2 = 2 * Complex.I * star eps2 ^ 2 := by simp [gp2]
  have hstar_gp1 : star gp1 = -Complex.I / 2 + 4 * Complex.I * star eps1 * star eps2 := by simp [gp1]
  let T30 := R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0
  let D30 := (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 0 -
              R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 0) / 32
  let Q040 := R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0 / 16
  let T21 := (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1 -
              R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 (-1)) / 2 -
              R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 0 1
  let D21 := ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
               R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) -
              (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 (-1) -
               R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 (-1))) / 64 -
             (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 0 1 -
              R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 0 1) / 32
  let T12 := (R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 1 -
              R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 (-1) 1) / 2 -
              R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 0 1 0
  let D12 := ((R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 1 -
               R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 1) -
              (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 (-1) 1 -
               R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) (-1) 1)) / 64 -
             (R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1 1 0 -
              R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (-1) 1 0) / 32
  have hT30_0 : T30 = 0 := hP 0 1 0
  have hD30_0 : D30 = 0 := by simp only [D30, hQ]; ring
  have hQ040_0 : Q040 = 0 := by simp only [Q040, hQ]; ring
  have hT21_0 : T21 = 0 := by simp only [T21, hP]; ring
  have hD21_0 : D21 = 0 := by simp only [D21, hQ]; ring
  have hT12_0 : T12 = 0 := by simp only [T12, hP]; ring
  have hD12_0 : D12 = 0 := by simp only [D12, hQ]; ring
  let a := eps1; let c := eps2; let ac := star eps1; let cc := star eps2
  have hB3_1 : T30 / 3 + Complex.I * D30 =
      -(2 * a) * (2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc) := by
    dsimp only [T30, D30, R2Ppoly, R2PpolyR, R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3, r2_I_pow4]; ring
  have hB3_2 : T30 / 3 - Complex.I * D30 =
      (2 * cc) * (2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) := by
    dsimp only [T30, D30, R2Ppoly, R2PpolyR, R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3, r2_I_pow4]; ring
  have hcc_ne : cc ≠ 0 := by simpa [cc] using he2
  have hac_ne : ac ≠ 0 := by simpa [ac] using he1
  have ha_ne : a ≠ 0 := he1
  have hc_ne : c ≠ 0 := he2
  have hI_ne : (Complex.I : ℂ) ≠ 0 := Complex.I_ne_zero
  have hE1 : 2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc = 0 := by
    rw [hT30_0, hD30_0] at hB3_1
    have h0 : -(2 * a) * (2 * Complex.I * a * b1 + star bp2 + 8 * a * c * cc ^ 2 + a * cc) = 0 := by
      linear_combination -hB3_1
    exact (mul_eq_zero.mp h0).resolve_left (by simp [a, he1])
  have hE2 : 2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2 = 0 := by
    rw [hT30_0, hD30_0] at hB3_2
    have h0 : (2 * cc) * (2 * Complex.I * cc * star b2 + star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) = 0 := by
      linear_combination -hB3_2
    exact (mul_eq_zero.mp h0).resolve_left (by simp [hcc_ne])
  have hE1c : -(2 * Complex.I * ac * star b1) + bp2 + 8 * ac * cc * c ^ 2 + ac * c = 0 := by
    have h := congrArg star hE1
    dsimp only [a, c, ac, cc] at h ⊢
    simp only [star_add, star_mul, star_pow, star_ofNat, star_zero, star_star, r2_star_I_eq] at h
    linear_combination h
  have hE2c : -(2 * Complex.I * c * b2) + bp2 + ac ^ 2 - 8 * ac * cc * c ^ 2 + ac * c + c ^ 2 = 0 := by
    have h := congrArg star hE2
    dsimp only [a, c, ac, cc] at h ⊢
    simp only [star_add, star_sub, star_mul, star_pow, star_ofNat, star_zero, star_star, r2_star_I_eq] at h
    linear_combination h
  have hb1 : b1 = -(star bp2 + 8 * a * c * cc ^ 2 + a * cc) / (2 * Complex.I * a) := by
    have hd : 2 * Complex.I * a ≠ 0 := by simp [a, he1, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination hE1
  have hb2c : star b2 = -(star bp2 + a ^ 2 - 8 * a * c * cc ^ 2 + a * cc + cc ^ 2) / (2 * Complex.I * cc) := by
    have hd : 2 * Complex.I * cc ≠ 0 := by simp [hcc_ne, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination hE2
  have hb1c : star b1 = (bp2 + 8 * ac * cc * c ^ 2 + ac * c) / (2 * Complex.I * ac) := by
    have hd : 2 * Complex.I * ac ≠ 0 := by simp [hac_ne, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination -hE1c
  have hb2 : b2 = (bp2 + ac ^ 2 - 8 * ac * cc * c ^ 2 + ac * c + c ^ 2) / (2 * Complex.I * c) := by
    have hd : 2 * Complex.I * c ≠ 0 := by simp [c, he2, Complex.I_ne_zero]
    rw [eq_div_iff hd]; linear_combination -hE2c
  let A : ℂ := a * ac
  let C : ℂ := c * cc
  let m : ℂ := a * cc
  let wv : ℂ := star bp2 + a ^ 2
  let dl : ℂ := bp1 - star bp1
  let R4 : ℂ := 4 * m * dl + (4 * A + 4 * C + 1) * wv - m * (4 * A - 4 * C - 1) * (4 * A + 4 * C + 1)
  let F : ℂ := 16 * star bp1 * m ^ 2 + (wv - 8 * A * m) ^ 2
  have hT21_exp : T21 =
      -12 * Complex.I * b1 * a * c + 3 * Complex.I * b1 / 2 + 6 * Complex.I * star b1 * cc ^ 2 -
      6 * Complex.I * b2 * a ^ 2 + 12 * Complex.I * star b2 * ac * cc - 3 * Complex.I * star b2 / 2 +
      3 * bp1 * a - 3 * bp1 * cc - 3 * star bp1 * a + 3 * star bp1 * cc +
      3 * star bp2 * ac - 3 * star bp2 * c +
      12 * a ^ 3 * ac ^ 2 + 12 * a ^ 2 * ac ^ 2 * cc - 48 * a ^ 2 * ac * c * cc +
      6 * a ^ 2 * c - 72 * a * ac * c * cc ^ 2 + 6 * a * ac * cc -
      36 * a * c ^ 2 * cc ^ 2 + 6 * a * c * cc - 3 * a / 4 + 9 * ac * cc ^ 2 -
      12 * c ^ 2 * cc ^ 3 + 3 * c * cc ^ 2 - 3 * cc / 4 := by
    dsimp only [T21, R2Ppoly, R2PpolyR]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq]; ring
  have hD21_exp : D21 =
      -4 * b1 * a * c - b1 / 2 - 2 * star b1 * cc ^ 2 - 2 * b2 * a ^ 2 -
      4 * star b2 * ac * cc - star b2 / 2 - Complex.I * bp1 * a - Complex.I * bp1 * cc +
      Complex.I * star bp1 * a + Complex.I * star bp1 * cc + Complex.I * star bp2 * ac +
      Complex.I * star bp2 * c - 4 * Complex.I * a ^ 3 * ac ^ 2 +
      4 * Complex.I * a ^ 2 * ac ^ 2 * cc + 16 * Complex.I * a ^ 2 * ac * c * cc +
      2 * Complex.I * a ^ 2 * ac - 2 * Complex.I * a ^ 2 * c - 24 * Complex.I * a * ac * c * cc ^ 2 +
      2 * Complex.I * a * ac * cc + 12 * Complex.I * a * c ^ 2 * cc ^ 2 -
      2 * Complex.I * a * c * cc - Complex.I * a / 4 + 3 * Complex.I * ac * cc ^ 2 -
      4 * Complex.I * c ^ 2 * cc ^ 3 + Complex.I * c * cc ^ 2 + Complex.I * cc / 4 := by
    dsimp only [D21, R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3]; ring
  have hT12_exp : T12 = star T21 := by
    have hs := congrArg star hT21_exp
    dsimp only [T12, R2Ppoly, R2PpolyR]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    rw [hs]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
      star_star, r2_star_I_eq]
    ring_nf; simp only [Complex.I_sq]; ring
  have hD12_exp : D12 = star D21 := by
    have hs := congrArg star hD21_exp
    dsimp only [D12, R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    rw [hs]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
      star_star, r2_star_I_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3]; ring
  have hQ040_exp : Q040 =
      2 * Complex.I * b1 * a ^ 2 * cc + 2 * Complex.I * star b2 * a * cc ^ 2 -
      4 * bp1 * a ^ 2 * cc ^ 2 - star bp2 ^ 2 / 4 - star bp2 * a ^ 2 / 2 -
      4 * star bp2 * a * c * cc ^ 2 + star bp2 * a * cc - a ^ 4 / 4 -
      4 * a ^ 3 * c * cc ^ 2 - 16 * a ^ 2 * c ^ 2 * cc ^ 4 -
      8 * a ^ 2 * c * cc ^ 3 + a ^ 2 * cc ^ 2 + a * cc ^ 3 := by
    dsimp only [Q040, R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, hstar_ep2, hstar_gp2, hstar_gp1]
    dsimp only [ep2, gp2, gp1, a, c, ac, cc]
    ring_nf; simp only [Complex.I_sq, r2_I_pow4]; ring
  let Up := (T21 / 3 + Complex.I * D21) * (2 * C)
  let Wp := (T21 / 3 - Complex.I * D21) * (-2 * A)
  let Up_c := (T12 / 3 - Complex.I * D12) * (2 * C)
  have hUp0 : Up = 0 := by simp [Up, hT21_0, hD21_0]
  have hWp0 : Wp = 0 := by simp [Wp, hT21_0, hD21_0]
  have hUpc0 : Up_c = 0 := by simp [Up_c, hT12_0, hD12_0]
  have hB4a : (C - A) * R4 = 0 := by
    have hid : cc * Up - a * Wp = (C - A) * R4 := by
      dsimp only [Up, Wp, R4, A, C, m, wv, dl]
      rw [hT21_exp, hD21_exp, hb1c, hb2c, hb1, hb2]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring_nf; simp only [Complex.I_sq]; ring
    rw [← hid, hUp0, hWp0]; ring
  have hB4b : c * (4 * C + 1 - 4 * A) * R4 = 0 := by
    have hid : (4 * C + 1) * Up + 4 * a ^ 2 * Up_c = c * (4 * C + 1 - 4 * A) * R4 := by
      have hstar_a : star a = ac := rfl
      have hstar_c : star c = cc := rfl
      have hstar_ac : star ac = a := star_star eps1
      have hstar_cc : star cc = c := star_star eps2
      dsimp only [Up, Up_c, R4, A, C, m, wv, dl]
      rw [hT12_exp, hD12_exp, hT21_exp, hD21_exp]
      simp only [star_add, star_sub, star_mul, star_div₀, star_pow, star_neg, star_ofNat,
        star_star, r2_star_I_eq, hstar_a, hstar_c, hstar_ac, hstar_cc]
      rw [hb1c, hb2c, hb1, hb2]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring_nf; simp only [Complex.I_sq]; ring
    rw [← hid, hUp0, hUpc0]; ring
  have hR4 : R4 = 0 := by
    by_cases hCA : C - A = 0
    · have h1 : 4 * C + 1 - 4 * A = 1 := by linear_combination 4 * hCA
      rw [h1, mul_one] at hB4b
      exact (mul_eq_zero.mp hB4b).resolve_left hc_ne
    · exact (mul_eq_zero.mp hB4a).resolve_left hCA
  have hF : F = 0 := by
    have hid : Q040 + F / 4 + m * R4 = 0 := by
      dsimp only [F, R4, A, C, m, wv, dl]
      rw [hQ040_exp, hb2c, hb1]
      field_simp [ha_ne, hac_ne, hc_ne, hcc_ne, hI_ne]
      ring
    rw [hQ040_0, hR4] at hid
    linear_combination 4 * hid
  let Ar : ℝ := eps1.re ^ 2 + eps1.im ^ 2
  let Cr : ℝ := eps2.re ^ 2 + eps2.im ^ 2
  have hA_eq : A = (Ar : ℂ) := by
    apply Complex.ext <;> simp [A, a, ac, Ar, sq]; ring
  have hC_eq : C = (Cr : ℂ) := by
    apply Complex.ext <;> simp [C, c, cc, Cr, sq]; ring
  have hm_ne : m ≠ 0 := mul_ne_zero ha_ne hcc_ne
  let om : ℂ := wv / (4 * m)
  have hw_om : wv = 4 * m * om := by dsimp only [om]; field_simp [hm_ne]
  have hdl_om : dl = -(4 * A + 4 * C + 1) * (om - (A - C - 1 / 4)) := by
    have h1 := hR4
    dsimp only [R4] at h1
    rw [hw_om] at h1
    have h2 : 4 * m * (dl + (4 * A + 4 * C + 1) * (om - (A - C - 1 / 4))) = 0 := by
      linear_combination h1
    have h3 := (mul_eq_zero.mp h2).resolve_left (mul_ne_zero (by norm_num) hm_ne)
    linear_combination h3
  have hbp1c_om : star bp1 = -(om - 2 * A) ^ 2 := by
    have h1 := hF
    dsimp only [F] at h1
    rw [hw_om] at h1
    have h2 : 16 * m ^ 2 * (star bp1 + (om - 2 * A) ^ 2) = 0 := by
      linear_combination h1
    have h3 := (mul_eq_zero.mp h2).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hm_ne))
    linear_combination h3
  have hom_re : om.re = Ar - Cr - 1 / 4 := by
    have hre := congrArg Complex.re hdl_om
    rw [hA_eq, hC_eq] at hre
    have hdl_re : dl.re = 0 := by simp [dl]
    rw [hdl_re] at hre
    have hden_pos : (0 : ℝ) < 4 * Ar + 4 * Cr + 1 := by dsimp [Ar, Cr]; positivity
    simp only [Complex.mul_re, Complex.mul_im, Complex.neg_re, Complex.neg_im, Complex.add_re,
      Complex.add_im, Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.one_re, Complex.one_im, Complex.re_ofNat, Complex.im_ofNat, Complex.div_ofNat_re,
      Complex.div_ofNat_im] at hre
    nlinarith only [hre, hden_pos]
  let w : ℝ := om.im
  have hom_eq : om = (Ar : ℂ) - (Cr : ℂ) - (1 / 4 : ℂ) + Complex.I * (w : ℂ) := by
    apply Complex.ext <;> simp [hom_re, w]
  have hbp2_eq : bp2 = 4 * star eps1 * eps2 * star om - star eps1 ^ 2 := by
    have h1 : star bp2 = 4 * a * cc * om - a ^ 2 := by
      dsimp only [wv, m] at hw_om; linear_combination hw_om
    have h2 := congrArg star h1
    dsimp only [a, cc] at h2
    simp only [star_sub, star_mul, star_pow, star_ofNat, star_star] at h2
    rw [h2]; ring
  have hbp1_eq : bp1 = -((Ar : ℂ) + (Cr : ℂ) + (1 / 4 : ℂ) + Complex.I * (w : ℂ)) ^ 2 := by
    have h1 := congrArg star hbp1c_om
    rw [star_star, hA_eq, hom_eq] at h1
    simp only [star_neg, star_pow, star_sub, star_add, star_mul, star_div₀, star_ofNat,
      star_one, r2_star_I_eq, r2_star_ofReal_eq] at h1
    rw [h1]; ring
  have hb1_eq : b1 = 2 * Complex.I * star eps2 * ((Ar : ℂ) + (Cr : ℂ)) -
      Complex.I * eps1 / 2 - 2 * star eps2 * (w : ℂ) := by
    have h1 : star bp2 = 4 * a * cc * om - a ^ 2 := by
      dsimp only [wv, m] at hw_om; linear_combination hw_om
    rw [hb1, h1, hom_eq]
    have hcc2 : c * cc = (Cr : ℂ) := hC_eq
    have hd : 2 * Complex.I * a ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero hI_ne) ha_ne
    rw [div_eq_iff hd]
    dsimp only [a, c, ac, cc] at hcc2 ⊢
    calc
      -(4 * eps1 * star eps2 * (↑Ar - ↑Cr - 1 / 4 + Complex.I * ↑w) - eps1 ^ 2 +
          8 * eps1 * eps2 * star eps2 ^ 2 + eps1 * star eps2)
          = -(4 * eps1 * star eps2 * (↑Ar - ↑Cr - 1 / 4 + Complex.I * ↑w) - eps1 ^ 2 +
              8 * eps1 * (eps2 * star eps2) * star eps2 + eps1 * star eps2) := by ring
      _ = -(4 * eps1 * star eps2 * (↑Ar - ↑Cr - 1 / 4 + Complex.I * ↑w) - eps1 ^ 2 +
              8 * eps1 * ↑Cr * star eps2 + eps1 * star eps2) := by rw [hcc2]
      _ = (2 * Complex.I * star eps2 * (↑Ar + ↑Cr) - Complex.I * eps1 / 2 -
              2 * star eps2 * ↑w) * (2 * Complex.I * eps1) := by
            ring_nf; simp only [Complex.I_sq]; ring
  have hb2_eq : b2 = -2 * Complex.I * star eps1 * (Ar : ℂ) + 6 * Complex.I * star eps1 * (Cr : ℂ) -
      2 * star eps1 * (w : ℂ) - Complex.I * eps2 / 2 := by
    rw [hb2, hbp2_eq, hom_eq]
    have hstar_om : star ((Ar : ℂ) - (Cr : ℂ) - 1 / 4 + Complex.I * (w : ℂ)) =
        (Ar : ℂ) - (Cr : ℂ) - 1 / 4 - Complex.I * (w : ℂ) := by
      simp [r2_star_I_eq, r2_star_ofReal_eq]; ring
    rw [hstar_om]
    have hcc2 : c * cc = (Cr : ℂ) := hC_eq
    have hd : 2 * Complex.I * c ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero hI_ne) hc_ne
    rw [div_eq_iff hd]
    dsimp only [a, c, ac, cc] at hcc2 ⊢
    calc
      4 * star eps1 * eps2 * (↑Ar - ↑Cr - 1 / 4 - Complex.I * ↑w) - star eps1 ^ 2 +
          star eps1 ^ 2 - 8 * star eps1 * star eps2 * eps2 ^ 2 + star eps1 * eps2 + eps2 ^ 2
          = 4 * star eps1 * eps2 * (↑Ar - ↑Cr - 1 / 4 - Complex.I * ↑w) -
              8 * star eps1 * (eps2 * star eps2) * eps2 + star eps1 * eps2 + eps2 ^ 2 := by ring
      _ = 4 * star eps1 * eps2 * (↑Ar - ↑Cr - 1 / 4 - Complex.I * ↑w) -
              8 * star eps1 * ↑Cr * eps2 + star eps1 * eps2 + eps2 ^ 2 := by rw [hcc2]
      _ = (-2 * Complex.I * star eps1 * ↑Ar + 6 * Complex.I * star eps1 * ↑Cr -
              2 * star eps1 * ↑w - Complex.I * eps2 / 2) * (2 * Complex.I * eps2) := by
            ring_nf; simp only [Complex.I_sq]; ring
  refine ⟨w, ?_⟩
  have hX : erDefectiveX = ER2.er2X := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  have h1 : r2NormalFormY eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) 1 =
      er2Slice eps1 eps2 w 1 := by
    rw [hb1_eq, hb2_eq, hbp1_eq, hbp2_eq, hom_eq]
    exact r2NormalFormY_eq_er2Slice eps1 eps2 w 1
  have h2 : r2NormalFormY eps1 eps2 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2 - 4 * Complex.I * eps1 * eps2) (-(2 * Complex.I * eps2 ^ 2)) Complex.I =
      er2Slice eps1 eps2 w Complex.I := by
    rw [hb1_eq, hb2_eq, hbp1_eq, hbp2_eq, hom_eq]
    exact r2NormalFormY_eq_er2Slice eps1 eps2 w Complex.I
  rw [er2ComplexTensor, ← hX, ← h1, ← h2]

private theorem r2_branch_IV_eq_er2Complex
    (b1 b2 bp1 bp2 : ℂ)
    (hP : ∀ s p q : ℂ, R2Ppoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 s p q = 0)
    (hQ : ∀ s p q : ℂ, R2Qpoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 s p q = 0) :
    ∃ w : ℝ,
      (![1, erDefectiveX,
         r2NormalFormY 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 1,
         r2NormalFormY 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 Complex.I]
        : Tensor3 ℝ 4 4 4) = er2ComplexTensor 0 0 w := by
  have hq004 : R2Qpoly 0 0 0 b1 b2 bp1 bp2 (Complex.I / 2) 0 0 0 1 = -(4 * bp2 ^ 2) := by
    dsimp only [R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring
  have hbp2 : bp2 = 0 := by
    rw [hQ 0 0 1] at hq004
    exact eq_zero_of_pow_eq_zero (by linear_combination hq004 / 4 : bp2 ^ 2 = 0)
  subst hbp2
  have hq112 : (R2Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 1 1 1 -
      R2Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 (-1) 1 1) =
      -16 * (star b1 + b2 + b1 + star b2) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring_nf; simp only [Complex.I_sq]; ring
  have hq112m : (R2Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 1 1 (-1) -
      R2Qpoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 (-1) 1 (-1)) =
      -16 * (star b1 + b2 - b1 - star b2) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring_nf; simp only [Complex.I_sq]; ring
  have hp012 : R2Ppoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 0 1 1 =
      (3 / 2) * Complex.I * (b1 - star b1 + b2 - star b2) := by
    dsimp only [R2Ppoly, R2PpolyR]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring
  have hp012m : R2Ppoly 0 0 0 b1 b2 bp1 0 (Complex.I / 2) 0 0 1 (-1) =
      (3 / 2) * Complex.I * (-b1 - star b1 + b2 + star b2) := by
    dsimp only [R2Ppoly, R2PpolyR]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring
  rw [hQ 1 1 1, hQ (-1) 1 1] at hq112
  rw [hQ 1 1 (-1), hQ (-1) 1 (-1)] at hq112m
  rw [hP 0 1 1] at hp012
  rw [hP 0 1 (-1)] at hp012m
  have h1 : star b1 + b2 + b1 + star b2 = 0 := by linear_combination hq112 / 16
  have h2 : star b1 + b2 - b1 - star b2 = 0 := by linear_combination hq112m / 16
  have h3 : b1 - star b1 + b2 - star b2 = 0 := by
    exact (mul_eq_zero.mp (by linear_combination -hp012 :
      (3 / 2 * Complex.I) * (b1 - star b1 + b2 - star b2) = 0)).resolve_left
      (by simp [Complex.I_ne_zero])
  have h4 : -b1 - star b1 + b2 + star b2 = 0 := by
    exact (mul_eq_zero.mp (by linear_combination -hp012m :
      (3 / 2 * Complex.I) * (-b1 - star b1 + b2 + star b2) = 0)).resolve_left
      (by simp [Complex.I_ne_zero])
  have hb1 : b1 = 0 := by linear_combination (h1 - h2 + h3 - h4) / 4
  have hb2 : b2 = 0 := by linear_combination (h1 + h2 + h3 + h4) / 4
  subst hb1; subst hb2
  have hq022 : R2Qpoly 0 0 0 0 0 bp1 0 (Complex.I / 2) 0 0 1 1 =
      -(4 * bp1 ^ 2) + 8 * bp1 * star bp1 - 4 * star bp1 ^ 2 - 2 * bp1 - 2 * star bp1 - 1 / 4 := by
    dsimp only [R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, r2_star_I_div2]
    ring_nf; simp only [Complex.I_sq, r2_I_pow4]; ring
  rw [hQ 0 1 1] at hq022
  have hre := congrArg Complex.re hq022
  simp only [Complex.zero_re, Complex.sub_re, Complex.add_re, Complex.neg_re,
    Complex.mul_re, Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im,
    Complex.div_ofNat_re, Complex.one_re, Complex.re_ofNat, Complex.im_ofNat,
    pow_two] at hre
  have hbp1_re : bp1.re = 4 * bp1.im ^ 2 - 1 / 16 := by linarith
  let w : ℝ := -2 * bp1.im
  have hbp1_eq : bp1 = -((1 / 4 : ℂ) + Complex.I * (w : ℂ)) ^ 2 := by
    apply Complex.ext
    · simp [w, hbp1_re, sq]; ring
    · simp [w, sq]; ring
  refine ⟨w, ?_⟩
  have hX : erDefectiveX = ER2.er2X := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  have h1 : r2NormalFormY 0 0 0 0 0 bp1 0 (Complex.I / 2) 0 1 = er2Slice 0 0 w 1 := by
    rw [hbp1_eq]
    have h := r2NormalFormY_eq_er2Slice 0 0 w 1
    simp only [Complex.zero_re, Complex.zero_im, zero_pow two_ne_zero, add_zero, Complex.ofReal_zero,
      star_zero, mul_zero, zero_mul, zero_div, sub_zero, zero_sub, neg_zero, zero_add] at h
    exact h
  have h2 : r2NormalFormY 0 0 0 0 0 bp1 0 (Complex.I / 2) 0 Complex.I = er2Slice 0 0 w Complex.I := by
    rw [hbp1_eq]
    have h := r2NormalFormY_eq_er2Slice 0 0 w Complex.I
    simp only [Complex.zero_re, Complex.zero_im, zero_pow two_ne_zero, add_zero, Complex.ofReal_zero,
      star_zero, mul_zero, zero_mul, zero_div, sub_zero, zero_sub, neg_zero, zero_add] at h
    exact h
  rw [er2ComplexTensor, ← hX, ← h1, ← h2]

private theorem r2_family_II_eq_defectiveTensor (c d : ℝ) :
    let bp1 : ℂ := ⟨c, d⟩
    r2NormalFormY 0 (1 / 2 : ℂ) 0 ⟨d, 1 / 4⟩ ⟨0, -1 / 4⟩ bp1 0 (Complex.I / 2) (-Complex.I / 2) 1 =
      defectiveB c d ∧
    r2NormalFormY 0 (1 / 2 : ℂ) 0 ⟨d, 1 / 4⟩ ⟨0, -1 / 4⟩ bp1 0 (Complex.I / 2) (-Complex.I / 2) Complex.I =
      defectiveC (-1) c d := by
  constructor <;> (ext i j; fin_cases i <;> fin_cases j <;>
    simp only [r2NormalFormY, defectiveB, defectiveC, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.add_re, Complex.add_im,
      Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.I_re, Complex.I_im, Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im] <;>
    ring)

private theorem r2_family_III_equiv_defectiveTensor (c d : ℝ) :
    let bp1 : ℂ := ⟨c, d⟩
    let Y₁ := r2NormalFormY (1 / 2 : ℂ) 0 (Complex.I / 2) ⟨0, -1 / 4⟩ ⟨d, -1 / 4⟩ bp1 (-(1 / 4 : ℂ)) (Complex.I / 2) 0 1
    let Y₂ := r2NormalFormY (1 / 2 : ℂ) 0 (Complex.I / 2) ⟨0, -1 / 4⟩ ⟨d, -1 / 4⟩ bp1 (-(1 / 4 : ℂ)) (Complex.I / 2) 0 Complex.I
    R2TensorEquiv (![1, erDefectiveX, Y₁, Y₂]) (defectiveTensor 1 c d) := by
  dsimp only
  let Pg := r2Centralizer 1 0 0 (1 / 2)
  have hPg_det : Pg.det = 1 := by rw [r2Centralizer_det]; norm_num
  have hPg_inv : Pg⁻¹ = r2Centralizer 1 0 0 (-(1 / 2)) := by
    apply Matrix.inv_eq_right_inv
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Pg, r2Centralizer, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;> ring
  refine ⟨Pg, 1, by rw [hPg_det]; norm_num, by simp, fun k => ?_⟩
  simp only [Matrix.one_apply, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ,
    ite_true]
  fin_cases k
  · simp [defectiveTensor, Matrix.mul_nonsing_inv Pg (isUnit_iff_ne_zero.mpr (by rw [hPg_det]; norm_num))]
  · exact (r2Centralizer_conj_X 1 0 0 (1 / 2) (by norm_num)).symm
  · rw [hPg_inv]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Pg, r2Centralizer, r2NormalFormY, defectiveTensor, defectiveB,
        Matrix.mul_apply, Fin.sum_univ_four, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.add_re, Complex.add_im,
        Complex.neg_re, Complex.neg_im,
        Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
        Complex.I_re, Complex.I_im, Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im] <;> ring
  · rw [hPg_inv]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Pg, r2Centralizer, r2NormalFormY, defectiveTensor, defectiveC,
        Matrix.mul_apply, Fin.sum_univ_four, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.add_re, Complex.add_im,
        Complex.neg_re, Complex.neg_im,
        Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re, Complex.div_ofNat_im,
        Complex.I_re, Complex.I_im, Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im] <;> ring

private theorem r2_branch_II_hasRankLe_eight
    (r : ℝ) (hr : 0 < r) (b1 b2 bp1 bp2 : ℂ)
    (hQ : ∀ s p q : ℂ, R2Qpoly 0 (r : ℂ) 0 b1 b2 bp1 bp2
      (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) s p q = 0) :
    HasRankLe (![1, erDefectiveX,
      r2NormalFormY 0 (r : ℂ) 0 b1 b2 bp1 bp2 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 1,
      r2NormalFormY 0 (r : ℂ) 0 b1 b2 bp1 bp2 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) Complex.I]
      : Tensor3 ℝ 4 4 4) 8 := by
  have hq004 : R2Qpoly 0 (r : ℂ) 0 b1 b2 bp1 bp2 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 0 1 =
      -(4 * bp2 ^ 2) := by
    dsimp only [R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_I_div2, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow4]; ring
  have hbp2 : bp2 = 0 := by
    rw [hQ 0 0 1] at hq004
    exact eq_zero_of_pow_eq_zero (by linear_combination hq004 / 4 : bp2 ^ 2 = 0)
  subst hbp2
  have hq103 : R2Qpoly 0 (r : ℂ) 0 b1 b2 bp1 0 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 0 1 -
      R2Qpoly 0 (r : ℂ) 0 b1 b2 bp1 0 (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) 0 1 =
      -32 * (r : ℂ) ^ 2 * (2 * b2 + Complex.I * (r : ℂ)) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_I_div2, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3]; ring
  rw [hQ 1 0 1, hQ (-1) 0 1] at hq103
  have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  have hb2 : b2 = -(Complex.I * (r : ℂ) / 2) := by
    have h0 : (-32 * (r : ℂ) ^ 2) * (2 * b2 + Complex.I * (r : ℂ)) = 0 := by
      linear_combination -hq103
    have h1 := (mul_eq_zero.mp h0).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hrC))
    linear_combination h1 / 2
  subst hb2
  have hq112 : ((R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 1 1 -
      R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) 1 1) -
      (R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 (-1) 1 -
      R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) (-1) (-1) 1)) =
      64 * (-2 * (r : ℂ) ^ 2 * b1 - star b1 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
        4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3]; ring
  rw [hQ 1 1 1, hQ (-1) 1 1, hQ 1 (-1) 1, hQ (-1) (-1) 1] at hq112
  have heq112 : -2 * (r : ℂ) ^ 2 * b1 - star b1 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
      4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3 = 0 := by
    linear_combination -hq112 / 64
  have hx1_eq : (4 * r ^ 2 + 1) * b1.re = 4 * r * bp1.im := by
    have hre := congrArg Complex.re heq112
    simp only [← Complex.ofReal_pow, Complex.zero_re, Complex.add_re,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im,
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  have hy1_eq : (4 * r ^ 2 - 1) * (2 * r ^ 3 - b1.im) = 0 := by
    have him := congrArg Complex.im heq112
    simp only [← Complex.ofReal_pow, Complex.zero_im, Complex.add_im,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im,
      Complex.re_ofNat, Complex.im_ofNat] at him
    linarith
  have hq022 : (R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 1 1 +
      R2Qpoly 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0 (Complex.I / 2)
      (-(2 * Complex.I * (r : ℂ) ^ 2)) 0 1 (-1)) / 32 =
      (-4 * (r : ℂ) ^ 8 - 4 * (r : ℂ) ^ 6 + (r : ℂ) ^ 4 / 2 - 1 / 64 +
       (-2 * (r : ℂ) ^ 4 + (r : ℂ) ^ 2 - 1 / 8) * (bp1 + star bp1) -
       (bp1 - star bp1) ^ 2 / 4 - b1 * star b1 -
       2 * Complex.I * (r : ℂ) ^ 3 * (b1 - star b1)) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow4]; ring
  rw [hQ 0 1 1, hQ 0 1 (-1)] at hq022
  have hq022_re : -4 * r ^ 8 - 4 * r ^ 6 + r ^ 4 / 2 - 1 / 64 +
      (-4 * r ^ 4 + 2 * r ^ 2 - 1 / 4) * bp1.re +
      bp1.im ^ 2 - b1.re ^ 2 - b1.im ^ 2 + 4 * r ^ 3 * b1.im = 0 := by
    have hre := congrArg Complex.re hq022
    simp only [← Complex.ofReal_pow, zero_add, zero_div, Complex.zero_re,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
      Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
      Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith
  by_cases hr_half : r = 1 / 2
  · subst hr_half
    have hx1 : b1.re = bp1.im := by linarith
    rw [hx1] at hq022_re
    have hy1 : b1.im = 1 / 4 := by
      have hsq : (b1.im - 1 / 4) ^ 2 = 0 := by linear_combination -hq022_re
      linarith only [sq_eq_zero_iff.mp hsq]
    have hb1_eq : b1 = ⟨bp1.im, 1 / 4⟩ := Complex.ext hx1 hy1
    have hfam := r2_family_II_eq_defectiveTensor bp1.re bp1.im
    have hbp1_eta : (⟨bp1.re, bp1.im⟩ : ℂ) = bp1 := Complex.eta bp1
    rw [hbp1_eta] at hfam
    have h1_half : ((1 / 2 : ℝ) : ℂ) = (1 / 2 : ℂ) := by norm_num
    have hgp2_half : -(2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2) = -Complex.I / 2 := by
      rw [h1_half]; ring
    have hb2_half : -(Complex.I * ((1 / 2 : ℝ) : ℂ) / 2) = ⟨0, -1 / 4⟩ := by
      apply Complex.ext <;> simp; ring
    have hX_def : erDefectiveX = defectiveM := by ext i j; fin_cases i <;> fin_cases j <;> rfl
    have heq : (![1, erDefectiveX,
        r2NormalFormY 0 ((1 / 2 : ℝ) : ℂ) 0 b1 (-(Complex.I * ((1 / 2 : ℝ) : ℂ) / 2)) bp1 0
          (Complex.I / 2) (-(2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2)) 1,
        r2NormalFormY 0 ((1 / 2 : ℝ) : ℂ) 0 b1 (-(Complex.I * ((1 / 2 : ℝ) : ℂ) / 2)) bp1 0
          (Complex.I / 2) (-(2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2)) Complex.I] : Tensor3 ℝ 4 4 4) =
        defectiveTensor (-1) bp1.re bp1.im := by
      rw [defectiveTensor, hX_def, hb1_eq, hb2_half, hgp2_half, h1_half, hfam.1, hfam.2]
    rw [heq]
    exact defectiveTensor_all_cd_hasRankLe_eight (-1) bp1.re bp1.im (Or.inr rfl)
  · have h4r : 4 * r ^ 2 - 1 ≠ 0 := by
      intro h; apply hr_half
      have : (2 * r - 1) * (2 * r + 1) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_right (by linarith)]
    have hy1 : b1.im = 2 * r ^ 3 := by
      have := (mul_eq_zero.mp hy1_eq).resolve_left h4r; linarith
    have hden_pos : 0 < 4 * r ^ 2 + 1 := by positivity
    have hx1 : b1.re = 4 * r * bp1.im / (4 * r ^ 2 + 1) := by
      field_simp [hden_pos.ne']; linarith
    rw [hx1, hy1] at hq022_re
    have hfac : -(4 * r ^ 2 - 1) ^ 2 *
        ((4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2) = 0 := by
      have hmul := congrArg (fun x => x * (64 * (4 * r ^ 2 + 1) ^ 2)) hq022_re
      have hne : 4 * r ^ 2 + 1 ≠ 0 := hden_pos.ne'
      field_simp [hne] at hmul
      linarith
    have hQ2 : (4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2 = 0 :=
      (mul_eq_zero.mp hfac).resolve_left (neg_ne_zero.mpr (pow_ne_zero 2 h4r))
    let w : ℝ := -2 * bp1.im / (4 * r ^ 2 + 1)
    have hbp1_eq : bp1 = -(((r ^ 2 : ℝ) : ℂ) + (1 / 4 : ℂ) + Complex.I * (w : ℂ)) ^ 2 := by
      apply Complex.ext
      · simp only [Complex.neg_re, sq, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
          Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.one_re, Complex.one_im]
        dsimp only [w]
        field_simp [hden_pos.ne']
        linear_combination hQ2
      · simp only [Complex.neg_im, sq, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
          Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.one_re, Complex.one_im]
        dsimp only [w]
        field_simp [hden_pos.ne']
        ring
    have hb1_eq : b1 = 2 * Complex.I * (r : ℂ) * ((r ^ 2 : ℝ) : ℂ) - 2 * (r : ℂ) * (w : ℂ) := by
      apply Complex.ext
      · simp only [Complex.sub_re, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat, Complex.im_ofNat, hx1, w]; ring
      · simp only [Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat, Complex.im_ofNat, hy1]; ring
    have hX : erDefectiveX = ER2.er2X := by ext i j; fin_cases i <;> fin_cases j <;> rfl
    have h1 : r2NormalFormY 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0
        (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 1 = er2Slice 0 (r : ℂ) w 1 := by
      rw [hb1_eq, hbp1_eq]
      have h := r2NormalFormY_eq_er2Slice 0 (r : ℂ) w 1
      simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im,
        zero_pow two_ne_zero, add_zero, zero_add, Complex.ofReal_zero, star_zero, mul_zero,
        zero_mul, zero_div, sub_zero, zero_sub, r2_star_ofReal_eq] at h
      exact h
    have h2 : r2NormalFormY 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0
        (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) Complex.I = er2Slice 0 (r : ℂ) w Complex.I := by
      rw [hb1_eq, hbp1_eq]
      have h := r2NormalFormY_eq_er2Slice 0 (r : ℂ) w Complex.I
      simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im,
        zero_pow two_ne_zero, add_zero, zero_add, Complex.ofReal_zero, star_zero, mul_zero,
        zero_mul, zero_div, sub_zero, zero_sub, r2_star_ofReal_eq] at h
      exact h
    have heq : (![1, erDefectiveX,
        r2NormalFormY 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0
          (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) 1,
        r2NormalFormY 0 (r : ℂ) 0 b1 (-(Complex.I * (r : ℂ) / 2)) bp1 0
          (Complex.I / 2) (-(2 * Complex.I * (r : ℂ) ^ 2)) Complex.I] : Tensor3 ℝ 4 4 4) =
        er2ComplexTensor 0 (r : ℂ) w := by
      rw [er2ComplexTensor, ← hX, ← h1, ← h2]
    rw [heq]
    exact er2_complex_all_hasRankLe_eight 0 (r : ℂ) w

private theorem r2_branch_III_hasRankLe_eight
    (r : ℝ) (hr : 0 < r) (b1 b2 bp1 bp2 : ℂ)
    (hQ : ∀ s p q : ℂ, R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2
      (Complex.I / 2) 0 s p q = 0) :
    HasRankLe (![1, erDefectiveX,
      r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2 (Complex.I / 2) 0 1,
      r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2 (Complex.I / 2) 0 Complex.I]
      : Tensor3 ℝ 4 4 4) 8 := by
  have hq004 : R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 bp2 (Complex.I / 2) 0 0 0 1 =
      -(4 * (bp2 + (r : ℂ) ^ 2) ^ 2) := by
    dsimp only [R2Qpoly, R2QpolyR]
    rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_I_div2, r2_star_ofReal_eq]
    ring
  have hbp2 : bp2 = -((r : ℂ) ^ 2) := by
    rw [hQ 0 0 1] at hq004
    exact eq_neg_of_add_eq_zero_left
      (eq_zero_of_pow_eq_zero (by linear_combination hq004 / 4 : (bp2 + (r : ℂ) ^ 2) ^ 2 = 0))
  subst hbp2
  have hq103 : R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 0 1 -
      R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) b1 b2 bp1 (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) 0 1 =
      -32 * (r : ℂ) ^ 2 * (2 * star b1 - Complex.I * (r : ℂ)) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_I_div2, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq]; ring
  rw [hQ 1 0 1, hQ (-1) 0 1] at hq103
  have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr.ne'
  have hb1 : b1 = -(Complex.I * (r : ℂ) / 2) := by
    have h0 : (-32 * (r : ℂ) ^ 2) * (2 * star b1 - Complex.I * (r : ℂ)) = 0 := by
      linear_combination -hq103
    have h1 := (mul_eq_zero.mp h0).resolve_left (mul_ne_zero (by norm_num) (pow_ne_zero 2 hrC))
    have h2 := congrArg star h1
    simp only [star_sub, star_mul, star_ofNat, star_zero, star_star, r2_star_I_eq, r2_star_ofReal_eq] at h2
    linear_combination h2 / 2
  subst hb1
  have hq112 : ((R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 1 1 -
      R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) 1 1) -
      (R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 (-1) 1 -
      R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 (-1) (-1) 1)) =
      64 * (-2 * (r : ℂ) ^ 2 * star b2 - b2 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
        4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow3]; ring
  rw [hQ 1 1 1, hQ (-1) 1 1, hQ 1 (-1) 1, hQ (-1) (-1) 1] at hq112
  have heq112 : -2 * (r : ℂ) ^ 2 * star b2 - b2 / 2 - Complex.I * (r : ℂ) * (bp1 - star bp1) +
      4 * Complex.I * (r : ℂ) ^ 5 - Complex.I * (r : ℂ) ^ 3 = 0 := by
    linear_combination -hq112 / 64
  have hx2_eq : (4 * r ^ 2 + 1) * b2.re = 4 * r * bp1.im := by
    have hre := congrArg Complex.re heq112
    simp only [← Complex.ofReal_pow, Complex.zero_re, Complex.add_re,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_re,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im,
      Complex.re_ofNat, Complex.im_ofNat] at hre
    linarith
  have hy2_eq : (4 * r ^ 2 - 1) * (2 * r ^ 3 + b2.im) = 0 := by
    have him := congrArg Complex.im heq112
    simp only [← Complex.ofReal_pow, Complex.zero_im, Complex.add_im,
      Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im,
      Complex.mul_re, Complex.mul_im, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im,
      Complex.re_ofNat, Complex.im_ofNat] at him
    linarith
  have hq022 : (R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 0 1 1 +
      R2Qpoly (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
      (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 0 1 (-1)) / 32 =
      (-4 * (r : ℂ) ^ 8 - 4 * (r : ℂ) ^ 6 + (r : ℂ) ^ 4 / 2 - 1 / 64 +
       (-2 * (r : ℂ) ^ 4 + (r : ℂ) ^ 2 - 1 / 8) * (bp1 + star bp1) -
       (bp1 - star bp1) ^ 2 / 4 - b2 * star b2 +
       2 * Complex.I * (r : ℂ) ^ 3 * (b2 - star b2)) := by
    dsimp only [R2Qpoly, R2QpolyR]
    repeat rw [r2_det_Tmat_expand _ rfl rfl]
    simp only [R2Tmat, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      Algebra.algebraMap_self, RingHom.id_apply, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, add_zero, zero_add,
      mul_one, one_mul, star_zero, star_neg, star_div₀, star_mul, star_pow, star_ofNat,
      r2_star_I_eq, r2_star_ofReal_eq]
    ring_nf; simp only [Complex.I_sq, r2_I_pow4]; ring
  rw [hQ 0 1 1, hQ 0 1 (-1)] at hq022
  have hq022_re : -4 * r ^ 8 - 4 * r ^ 6 + r ^ 4 / 2 - 1 / 64 +
      (-4 * r ^ 4 + 2 * r ^ 2 - 1 / 4) * bp1.re +
      bp1.im ^ 2 - b2.re ^ 2 - b2.im ^ 2 - 4 * r ^ 3 * b2.im = 0 := by
    have hre := congrArg Complex.re hq022
    simp only [← Complex.ofReal_pow, zero_add, zero_div, Complex.zero_re,
      Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
      Complex.div_ofNat_re, Complex.div_ofNat_im,
      Complex.star_def, Complex.conj_re, Complex.conj_im, Complex.I_re, Complex.I_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.one_re, Complex.one_im,
      Complex.re_ofNat, Complex.im_ofNat, pow_two] at hre
    linarith
  by_cases hr_half : r = 1 / 2
  · subst hr_half
    have hx2 : b2.re = bp1.im := by linarith
    rw [hx2] at hq022_re
    have hy2 : b2.im = -1 / 4 := by
      have hsq : (b2.im + 1 / 4) ^ 2 = 0 := by linear_combination -hq022_re
      linarith only [sq_eq_zero_iff.mp hsq]
    have hb2_eq : b2 = ⟨bp1.im, -1 / 4⟩ := Complex.ext hx2 hy2
    have hfam := r2_family_III_equiv_defectiveTensor bp1.re bp1.im
    have hbp1_eta : (⟨bp1.re, bp1.im⟩ : ℂ) = bp1 := Complex.eta bp1
    rw [hbp1_eta] at hfam
    have h1_half : ((1 / 2 : ℝ) : ℂ) = (1 / 2 : ℂ) := by norm_num
    have hep2_half : 2 * Complex.I * ((1 / 2 : ℝ) : ℂ) ^ 2 = Complex.I / 2 := by
      rw [h1_half]; ring
    have hb1_half : -(Complex.I * ((1 / 2 : ℝ) : ℂ) / 2) = ⟨0, -1 / 4⟩ := by
      apply Complex.ext <;> simp; ring
    have hbp2_half : -(((1 / 2 : ℝ) : ℂ) ^ 2) = -(1 / 4 : ℂ) := by
      rw [h1_half]; ring
    rw [hb2_eq, hb1_half, hep2_half, hbp2_half, h1_half]
    exact hasRankLe_of_r2TensorEquiv hfam
      (defectiveTensor_all_cd_hasRankLe_eight 1 bp1.re bp1.im (Or.inl rfl))
  · have h4r : 4 * r ^ 2 - 1 ≠ 0 := by
      intro h; apply hr_half
      have : (2 * r - 1) * (2 * r + 1) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_right (by linarith)]
    have hy2 : b2.im = -(2 * r ^ 3) := by
      have := (mul_eq_zero.mp hy2_eq).resolve_left h4r; linarith
    have hden_pos : 0 < 4 * r ^ 2 + 1 := by positivity
    have hx2 : b2.re = 4 * r * bp1.im / (4 * r ^ 2 + 1) := by
      field_simp [hden_pos.ne']; linarith
    rw [hx2, hy2] at hq022_re
    have hfac : -(4 * r ^ 2 - 1) ^ 2 *
        ((4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2) = 0 := by
      have hmul := congrArg (fun x => x * (64 * (4 * r ^ 2 + 1) ^ 2)) hq022_re
      have hne : 4 * r ^ 2 + 1 ≠ 0 := hden_pos.ne'
      field_simp [hne] at hmul
      linarith
    have hQ2 : (4 * r ^ 2 + 1) ^ 4 + 16 * (4 * r ^ 2 + 1) ^ 2 * bp1.re - 64 * bp1.im ^ 2 = 0 :=
      (mul_eq_zero.mp hfac).resolve_left (neg_ne_zero.mpr (pow_ne_zero 2 h4r))
    let w : ℝ := -2 * bp1.im / (4 * r ^ 2 + 1)
    have hbp1_eq : bp1 = -(((r ^ 2 : ℝ) : ℂ) + (1 / 4 : ℂ) + Complex.I * (w : ℂ)) ^ 2 := by
      apply Complex.ext
      · simp only [Complex.neg_re, sq, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
          Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.one_re, Complex.one_im]
        dsimp only [w]
        field_simp [hden_pos.ne']
        linear_combination hQ2
      · simp only [Complex.neg_im, sq, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
          Complex.div_ofNat_re, Complex.div_ofNat_im, Complex.one_re, Complex.one_im]
        dsimp only [w]
        field_simp [hden_pos.ne']
        ring
    have hb2_eq : b2 = -2 * Complex.I * (r : ℂ) * ((r ^ 2 : ℝ) : ℂ) - 2 * (r : ℂ) * (w : ℂ) := by
      apply Complex.ext
      · simp only [Complex.sub_re, Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
          Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.re_ofNat, Complex.im_ofNat, hx2, w]; ring
      · simp only [Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im,
          Complex.I_re, Complex.I_im, Complex.ofReal_re, Complex.ofReal_im,
          Complex.re_ofNat, Complex.im_ofNat, hy2]; ring
    have hX : erDefectiveX = ER2.er2X := by ext i j; fin_cases i <;> fin_cases j <;> rfl
    have h1 : r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
        (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1 = er2Slice (r : ℂ) 0 w 1 := by
      rw [hb2_eq, hbp1_eq]
      have h := r2NormalFormY_eq_er2Slice (r : ℂ) 0 w 1
      simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im,
        zero_pow two_ne_zero, add_zero, Complex.ofReal_zero, star_zero, mul_zero,
        zero_mul, zero_div, sub_zero, zero_sub, neg_zero, r2_star_ofReal_eq] at h
      exact h
    have h2 : r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
        (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 Complex.I = er2Slice (r : ℂ) 0 w Complex.I := by
      rw [hb2_eq, hbp1_eq]
      have h := r2NormalFormY_eq_er2Slice (r : ℂ) 0 w Complex.I
      simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im,
        zero_pow two_ne_zero, add_zero, Complex.ofReal_zero, star_zero, mul_zero,
        zero_mul, zero_div, sub_zero, zero_sub, neg_zero, r2_star_ofReal_eq] at h
      exact h
    have heq : (![1, erDefectiveX,
        r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
          (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 1,
        r2NormalFormY (r : ℂ) 0 (2 * Complex.I * (r : ℂ) ^ 2) (-(Complex.I * (r : ℂ) / 2)) b2 bp1
          (-((r : ℂ) ^ 2)) (Complex.I / 2) 0 Complex.I] : Tensor3 ℝ 4 4 4) =
        er2ComplexTensor (r : ℂ) 0 w := by
      rw [er2ComplexTensor, ← hX, ← h1, ← h2]
    rw [heq]
    exact er2_complex_all_hasRankLe_eight (r : ℂ) 0 w

private theorem r2_rotate_normalForm_PQ
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ) (ur ui : ℝ) (hu : ur ^ 2 + ui ^ 2 = 1)
    (hP : ∀ s p q : ℂ, R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0)
    (hQ : ∀ s p q : ℂ, R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s p q = 0) :
    let u : ℂ := ⟨ur, ui⟩
    let w : ℂ := u ^ 2
    (∀ s p q : ℂ, R2Ppoly (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q = 0) ∧
    (∀ s p q : ℂ, R2Qpoly (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
      (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q = 0) := by
  dsimp only
  let u : ℂ := ⟨ur, ui⟩
  let w : ℂ := u ^ 2
  have hu_norm : u * star u = 1 := by
    apply Complex.ext
    · simp only [u, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im,
        Complex.one_re]; linarith [hu]
    · simp only [u, Complex.mul_im, Complex.star_def, Complex.conj_re, Complex.conj_im,
        Complex.one_im]; ring
  have hu_ne : u ≠ 0 := by
    intro h; rw [h, zero_mul] at hu_norm; exact zero_ne_one hu_norm
  have hsu : star u = u⁻¹ := (inv_eq_of_mul_eq_one_right hu_norm).symm
  have hsu_inv : star u⁻¹ = u := by rw [← hsu, star_star]
  have hw_eq : w = u ^ 2 := rfl
  let D : Matrix (Fin 4) (Fin 4) ℂ :=
    !![u, 0, 0, 0; 0, star u, 0, 0; 0, 0, u, 0; 0, 0, 0, star u]
  let Dinv : Matrix (Fin 4) (Fin 4) ℂ :=
    !![star u, 0, 0, 0; 0, u, 0, 0; 0, 0, star u, 0; 0, 0, 0, u]
  have hDD : D * Dinv = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [D, Dinv, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hsu, mul_inv_cancel₀ hu_ne, inv_mul_cancel₀ hu_ne, mul_zero, zero_mul, add_zero, zero_add]
  have hDD' : Dinv * D = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [D, Dinv, Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceEq, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        hsu, mul_inv_cancel₀ hu_ne, inv_mul_cancel₀ hu_ne, mul_zero, zero_mul, add_zero, zero_add]
  have hDdet : D.det * Dinv.det = 1 := by rw [← Matrix.det_mul, hDD, Matrix.det_one]
  have hconj (s p q : ℂ) :
      R2Tmat (eps1 * star w) (eps2 * w) (ep2 * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) gp1 (gp2 * w ^ 2) s p q =
      D * R2Tmat eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s (p * star w) (q * w) * Dinv := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [R2Tmat, D, Dinv, Matrix.mul_apply, Fin.sum_univ_four,
        Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
        Algebra.algebraMap_self, RingHom.id_apply,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        star_mul, star_pow, hsu, hsu_inv, hw_eq, mul_zero, zero_mul, add_zero, zero_add] <;>
      field_simp [hu_ne]
  constructor
  · intro s p q
    unfold R2Ppoly R2PpolyR
    dsimp only
    rw [hconj s p q]
    have h3 : ∀ A : Matrix (Fin 4) (Fin 4) ℂ,
        (D * A * Dinv) * (D * A * Dinv) * (D * A * Dinv) = D * (A * A * A) * Dinv := by
      intro A
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul,
          ← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul]
    rw [h3, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hDD', Matrix.one_mul]
    exact hP s (p * star w) (q * w)
  · intro s p q
    unfold R2Qpoly R2QpolyR
    dsimp only
    rw [hconj s p q, Matrix.det_mul, Matrix.det_mul]
    have h2 : ∀ A : Matrix (Fin 4) (Fin 4) ℂ,
        (D * A * Dinv) * (D * A * Dinv) = D * (A * A) * Dinv := by
      intro A
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc Dinv D, hDD', Matrix.one_mul]
    rw [h2, Matrix.trace_mul_comm, ← Matrix.mul_assoc, hDD', Matrix.one_mul]
    have hdet : ∀ d : ℂ, D.det * d * Dinv.det = d := by
      intro d; calc D.det * d * Dinv.det = (D.det * Dinv.det) * d := by ring
        _ = d := by rw [hDdet, one_mul]
    rw [hdet]
    exact hQ s (p * star w) (q * w)

private theorem r2_normalForm_hasRankLe_eight
    (eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 : ℂ)
    (hP_real : ∀ s pr qr : ℝ, R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0)
    (hQ_real : ∀ s pr qr : ℝ, R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
      ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0) :
    HasRankLe (![1, erDefectiveX,
      r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 1,
      r2NormalFormY eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 Complex.I] : Tensor3 ℝ 4 4 4) 8 := by
  obtain ⟨hP, hQ⟩ := r2_PQ_vanish_all_complex eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 hP_real hQ_real
  obtain ⟨hep2, hgp2, hgp1⟩ := r2_low_order_elim eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 hP hQ
  subst hep2; subst hgp2; subst hgp1
  by_cases he1 : eps1 = 0
  · by_cases he2 : eps2 = 0
    · subst he1; subst he2
      simp only [star_zero, zero_pow two_ne_zero, mul_zero, neg_zero, sub_zero] at hP hQ ⊢
      obtain ⟨w, hw⟩ := r2_branch_IV_eq_er2Complex b1 b2 bp1 bp2 hP hQ
      rw [hw]
      exact er2_complex_all_hasRankLe_eight 0 0 w
    · subst he1
      obtain ⟨ur, ui, hu, hrot⟩ := r2_exists_unit_complex_sqrt (star eps2) (by simpa using he2)
      set w : ℂ := (⟨ur, ui⟩ : ℂ) ^ 2
      set r := Real.sqrt (Complex.normSq eps2)
      have hr : 0 < r := Real.sqrt_pos.mpr (Complex.normSq_pos.mpr he2)
      have hw_eps2 : eps2 * w = (r : ℂ) := by
        have h1 : star (star eps2) = eps2 := star_star eps2
        have hns : Complex.normSq (star eps2) = Complex.normSq eps2 := by
          rw [Complex.star_def, Complex.normSq_conj]
        rw [h1, hns] at hrot
        simpa [w, r, mul_comm] using hrot
      have hrot_eq := r2_rotate_normalForm 0 eps2 (2 * Complex.I * star (0 : ℂ) ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * 0 * eps2) (-(2 * Complex.I * eps2 ^ 2)) ur ui hu
      obtain ⟨_, hQr⟩ := r2_rotate_normalForm_PQ 0 eps2 (2 * Complex.I * star (0 : ℂ) ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * 0 * eps2) (-(2 * Complex.I * eps2 ^ 2)) ur ui hu hP hQ
      dsimp only at hrot_eq hQr
      change R2TensorEquiv _
        (![1, erDefectiveX,
           r2NormalFormY (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
             (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) 1,
           r2NormalFormY (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
             (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) Complex.I]) at hrot_eq
      change ∀ s p q : ℂ, R2Qpoly (0 * star w) (eps2 * w) ((2 * Complex.I * star (0 : ℂ) ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * 0 * eps2)
        (-(2 * Complex.I * eps2 ^ 2) * w ^ 2) s p q = 0 at hQr
      have hgp2_rot : -(2 * Complex.I * eps2 ^ 2) * w ^ 2 = -(2 * Complex.I * (r : ℂ) ^ 2) := by
        rw [← hw_eps2]; ring
      simp only [zero_mul, star_zero, zero_pow two_ne_zero, mul_zero, sub_zero, hw_eps2, hgp2_rot] at hrot_eq hQr ⊢
      exact hasRankLe_of_r2TensorEquiv hrot_eq
        (r2_branch_II_hasRankLe_eight r hr (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) hQr)
  · by_cases he2 : eps2 = 0
    · subst he2
      obtain ⟨ur, ui, hu, hrot⟩ := r2_exists_unit_complex_sqrt eps1 he1
      set w : ℂ := (⟨ur, ui⟩ : ℂ) ^ 2
      set r := Real.sqrt (Complex.normSq eps1)
      have hr : 0 < r := Real.sqrt_pos.mpr (Complex.normSq_pos.mpr he1)
      have hw_eps1 : eps1 * star w = (r : ℂ) := by
        have h1 := congrArg star hrot
        simp only [star_mul, star_star, r2_star_ofReal_eq] at h1
        simpa [w, r, mul_comm] using h1
      have hrot_eq := r2_rotate_normalForm eps1 0 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * eps1 * 0) (-(2 * Complex.I * (0 : ℂ) ^ 2)) ur ui hu
      obtain ⟨_, hQr⟩ := r2_rotate_normalForm_PQ eps1 0 (2 * Complex.I * star eps1 ^ 2) b1 b2 bp1 bp2
        (Complex.I / 2 - 4 * Complex.I * eps1 * 0) (-(2 * Complex.I * (0 : ℂ) ^ 2)) ur ui hu hP hQ
      dsimp only at hrot_eq hQr
      change R2TensorEquiv _
        (![1, erDefectiveX,
           r2NormalFormY (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
             (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) 1,
           r2NormalFormY (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
             (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
             (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) Complex.I]) at hrot_eq
      change ∀ s p q : ℂ, R2Qpoly (eps1 * star w) (0 * w) ((2 * Complex.I * star eps1 ^ 2) * w ^ 2)
        (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) (Complex.I / 2 - 4 * Complex.I * eps1 * 0)
        (-(2 * Complex.I * (0 : ℂ) ^ 2) * w ^ 2) s p q = 0 at hQr
      have hep2_rot : 2 * Complex.I * star eps1 ^ 2 * w ^ 2 = 2 * Complex.I * (r : ℂ) ^ 2 := by
        have h1 : w * star eps1 = (r : ℂ) := by simpa [w, r] using hrot
        calc
          2 * Complex.I * star eps1 ^ 2 * w ^ 2 = 2 * Complex.I * (w * star eps1) ^ 2 := by ring
          _ = 2 * Complex.I * (r : ℂ) ^ 2 := by rw [h1]
      simp only [zero_mul, mul_zero, zero_pow two_ne_zero, neg_zero, sub_zero, hw_eps1, hep2_rot] at hrot_eq hQr ⊢
      exact hasRankLe_of_r2TensorEquiv hrot_eq
        (r2_branch_III_hasRankLe_eight r hr (b1 * star w) (b2 * w) bp1 (bp2 * w ^ 2) hQr)
    · obtain ⟨w, hw⟩ := r2_branch_I_eq_er2Complex eps1 eps2 b1 b2 bp1 bp2 he1 he2 hP hQ
      rw [hw]
      exact er2_complex_all_hasRankLe_eight eps1 eps2 w

/-! ### Part 4: Public Entry Theorem for `rank π = 2` -/

/-- **Unconditional `rank π = 2` Closure for Normalized ER 4-Spaces:**
every normalized everywhere-repeated 4-space `span(1, erDefectiveX, U₁, U₂)` with
traceless, `erDefectiveX`-orthogonal generators `U₁, U₂` whose lower-left anticonformal
map is invertible has real tensor rank at most 8. -/
public theorem er_defective_rankTwoPi_hasRankLe_eight
    (U₁ U₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (htr1 : U₁.trace = 0) (htr2 : U₂.trace = 0)
    (horth1 : (erDefectiveX * U₁).trace = 0) (horth2 : (erDefectiveX * U₂).trace = 0)
    (hll1 : U₁ 2 1 = U₁ 3 0 ∧ U₁ 2 0 + U₁ 3 1 = 0)
    (hll2 : U₂ 2 1 = U₂ 3 0 ∧ U₂ 2 0 + U₂ 3 1 = 0)
    (hdet_ne : U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0 ≠ 0)
    (hER : IsEverywhereRepeatedNormalized (![1, erDefectiveX, U₁, U₂])) :
    HasRankLe (![1, erDefectiveX, U₁, U₂]) 8 := by
  let Δ := U₁ 2 0 * U₂ 2 1 - U₁ 2 1 * U₂ 2 0
  have hΔ : Δ ≠ 0 := hdet_ne
  let p₁₁ := U₂ 2 1 / Δ
  let p₁₂ := -U₁ 2 1 / Δ
  let p₂₁ := -U₂ 2 0 / Δ
  let p₂₂ := U₁ 2 0 / Δ
  let V₁ := p₁₁ • U₁ + p₁₂ • U₂
  let V₂ := p₂₁ • U₁ + p₂₂ • U₂
  have hV_det : p₁₁ * p₂₂ - p₁₂ * p₂₁ ≠ 0 := by
    have h : p₁₁ * p₂₂ - p₁₂ * p₂₁ = 1 / Δ := by
      dsimp only [p₁₁, p₁₂, p₂₁, p₂₂]; field_simp [hΔ]; dsimp [Δ]; ring
    rw [h]; exact div_ne_zero one_ne_zero hΔ
  have heq_V : R2TensorEquiv (![1, erDefectiveX, V₁, V₂]) (![1, erDefectiveX, U₁, U₂]) := by
    let R : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, p₁₁, p₁₂; 0, 0, p₂₁, p₂₂]
    have hR : R.det ≠ 0 := by
      have hd : R.det = p₁₁ * p₂₂ - p₁₂ * p₂₁ := by
        rw [Matrix.det_succ_row_zero]
        simp [R, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      rw [hd]; exact hV_det
    refine ⟨1, R, by simp, hR, fun k => ?_⟩
    fin_cases k <;> simp [R, Fin.sum_univ_four, V₁, V₂]
  have hV1_ll : V₁ 2 0 = 1 ∧ V₁ 2 1 = 0 ∧ V₁ 3 0 = 0 ∧ V₁ 3 1 = -1 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      field_simp [hΔ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂, ← hll1.1, ← hll2.1]
      field_simp [hΔ]; ring
    · simp only [V₁, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₁₁, p₁₂]
      have h31 : U₁ 3 1 = -U₁ 2 0 := by linarith [hll1.2]
      have h31' : U₂ 3 1 = -U₂ 2 0 := by linarith [hll2.2]
      rw [h31, h31']; field_simp [hΔ]; dsimp [Δ]; ring
  have hV2_ll : V₂ 2 0 = 0 ∧ V₂ 2 1 = 1 ∧ V₂ 3 0 = 1 ∧ V₂ 3 1 = 0 := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      field_simp [hΔ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂, ← hll1.1, ← hll2.1]
      field_simp [hΔ]; dsimp [Δ]; ring
    · simp only [V₂, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, p₂₁, p₂₂]
      have h31 : U₁ 3 1 = -U₁ 2 0 := by linarith [hll1.2]
      have h31' : U₂ 3 1 = -U₂ 2 0 := by linarith [hll2.2]
      rw [h31, h31']; field_simp [hΔ]; ring
  have hkill := r2_kill_ep1_by_centralizer V₁ V₂ hV1_ll hV2_ll
  dsimp only at hkill
  set br := -((V₁ 0 0 - V₁ 1 1) + (V₂ 0 1 + V₂ 1 0)) / 4
  set bi := -((V₁ 0 1 + V₁ 1 0) - (V₂ 0 0 - V₂ 1 1)) / 4
  set Q := r2Centralizer 1 0 br bi
  set Y₁ := Q * V₁ * Q⁻¹
  set Y₂ := Q * V₂ * Q⁻¹
  rcases hkill with ⟨hQdet, hQM, hY1_ll, hY2_ll, hep1_r, hep1_i⟩
  have hQne : Q.det ≠ 0 := by rw [hQdet]; norm_num
  have hQconj_tr (M : Matrix (Fin 4) (Fin 4) ℝ) : (Q * M * Q⁻¹).trace = M.trace := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQne), Matrix.one_mul]
  have hQconj_mul (M N : Matrix (Fin 4) (Fin 4) ℝ) :
      (Q * M * Q⁻¹) * (Q * N * Q⁻¹) = Q * (M * N) * Q⁻¹ := by
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Q⁻¹ Q, Matrix.nonsing_inv_mul Q (isUnit_iff_ne_zero.mpr hQne),
      Matrix.one_mul]
  have hQconj_det (M : Matrix (Fin 4) (Fin 4) ℝ) : (Q * M * Q⁻¹).det = M.det := by
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, hQdet]; simp
  have heq_Y : R2TensorEquiv (![1, erDefectiveX, Y₁, Y₂]) (![1, erDefectiveX, V₁, V₂]) := by
    refine ⟨Q, 1, hQne, by simp, fun k => ?_⟩
    fin_cases k
    · simp [Matrix.one_apply, Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr hQne)]
    · simpa [Matrix.one_apply] using hQM.symm
    · simp [Matrix.one_apply, Y₁]
    · simp [Matrix.one_apply, Y₂]
  have hY_comb (s pr qr : ℝ) :
      s • erDefectiveX + pr • Y₁ + qr • Y₂ =
        Q * (s • erDefectiveX + (pr * p₁₁ + qr * p₂₁) • U₁ + (pr * p₁₂ + qr * p₂₂) • U₂) * Q⁻¹ := by
    have hV : s • erDefectiveX + pr • V₁ + qr • V₂ =
        s • erDefectiveX + (pr * p₁₁ + qr * p₂₁) • U₁ + (pr * p₁₂ + qr * p₂₂) • U₂ := by
      dsimp only [V₁, V₂]; module
    rw [← hV]
    simp only [Y₁, Y₂, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, hQM]
  have hXtr : erDefectiveX.trace = 0 := by
    simp [erDefectiveX, Matrix.trace, Matrix.diag, Fin.sum_univ_four]
  have hU_id (s y₁ y₂ : ℝ) :
      let Z := s • erDefectiveX + y₁ • U₁ + y₂ • U₂
      Z.trace = 0 ∧ (Z * Z * Z).trace = 0 ∧ Z.det = (erTraceNorm Z) ^ 2 := by
    dsimp only
    set Z := s • erDefectiveX + y₁ • U₁ + y₂ • U₂
    have hZtr : Z.trace = 0 := by
      simp [Z, Matrix.trace_add, Matrix.trace_smul, hXtr, htr1, htr2]
    have hZmem : Z ∈ Submodule.span ℝ (Set.range (![1, erDefectiveX, U₁, U₂] : Tensor3 ℝ 4 4 4)) := by
      rw [Submodule.mem_span_range_iff_exists_fun]
      refine ⟨![0, s, y₁, y₂], ?_⟩
      simp [Z, Fin.sum_univ_four, add_assoc]
    have hid := er_traceless_identities (![1, erDefectiveX, U₁, U₂]) hER Z hZmem hZtr
    exact ⟨hZtr, hid.2.1, hid.2.2.1⟩
  have hY1_tr : Y₁.trace = 0 := by
    have := hY_comb 0 1 0; simp only [zero_smul, zero_add, one_smul, add_zero] at this
    rw [this, hQconj_tr]; simpa using (hU_id 0 p₁₁ p₁₂).1
  have hY2_tr : Y₂.trace = 0 := by
    have := hY_comb 0 0 1; simp only [zero_smul, zero_add, one_smul, add_zero] at this
    rw [this, hQconj_tr]; simpa using (hU_id 0 p₂₁ p₂₂).1
  have hY1_orth : (erDefectiveX * Y₁).trace = 0 := by
    rw [← hQM]; dsimp only [Y₁]; rw [hQconj_mul, hQconj_tr]
    dsimp only [V₁]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, horth1, horth2]
    simp
  have hY2_orth : (erDefectiveX * Y₂).trace = 0 := by
    rw [← hQM]; dsimp only [Y₂]; rw [hQconj_mul, hQconj_tr]
    dsimp only [V₂]
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.trace_add,
      Matrix.trace_smul, Matrix.trace_smul, horth1, horth2]
    simp
  obtain ⟨eps1, eps2, ep2, b1, b2, bp1, bp2, gp1, gp2, hY1_eq, hY2_eq⟩ :=
    r2_extract_normalForm_params Y₁ Y₂ hY1_tr hY2_tr hY1_orth hY2_orth hY1_ll hY2_ll hep1_r hep1_i
  have hPQ_real (s pr qr : ℝ) :
      R2Ppoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 ∧
      R2Qpoly eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 (s : ℂ)
        ((pr : ℂ) + Complex.I * (qr : ℂ)) ((pr : ℂ) - Complex.I * (qr : ℂ)) = 0 := by
    let Mreal := s • erDefectiveX + pr • Y₁ + qr • Y₂
    have hT := r2Cmat_conj_normalForm eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2 s pr qr
    dsimp only at hT
    rw [← hY1_eq, ← hY2_eq] at hT
    have hM_props := hU_id s (pr * p₁₁ + qr * p₂₁) (pr * p₁₂ + qr * p₂₂)
    dsimp only at hM_props
    have hM_tr3 : (Mreal * Mreal * Mreal).trace = 0 := by
      dsimp only [Mreal]; rw [hY_comb, hQconj_mul, hQconj_mul, hQconj_tr]; exact hM_props.2.1
    have hM_det : 16 * Mreal.det - ((Mreal * Mreal).trace) ^ 2 = 0 := by
      have hd : Mreal.det = (erTraceNorm Mreal) ^ 2 := by
        dsimp only [Mreal]; rw [hY_comb, hQconj_det]
        unfold erTraceNorm
        rw [hQconj_mul, hQconj_tr]
        exact hM_props.2.2
      rw [hd]; unfold erTraceNorm; ring
    have hCdet : r2Cmat.det * r2Cinv.det = 1 := by
      rw [← Matrix.det_mul, r2Cmat_mul_Cinv, Matrix.det_one]
    constructor
    · unfold R2Ppoly R2PpolyR
      dsimp only
      rw [← hT]
      have h3 : (r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv) *
          (r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv) *
          (r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv) =
          r2Cmat * (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)) * r2Cinv := by
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc r2Cinv r2Cmat, r2Cinv_mul_Cmat, Matrix.one_mul,
            ← Matrix.mul_assoc r2Cinv r2Cmat, r2Cinv_mul_Cmat, Matrix.one_mul]
      rw [h3, Matrix.trace_mul_comm, ← Matrix.mul_assoc, r2Cinv_mul_Cmat, Matrix.one_mul]
      have hmap : (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)).trace =
          algebraMap ℝ ℂ ((Mreal * Mreal * Mreal).trace) := by
        rw [r2_ringHom_map_trace, r2_matrix_map_mul, r2_matrix_map_mul]
      rw [hmap, hM_tr3, map_zero]
    · unfold R2Qpoly R2QpolyR
      dsimp only
      rw [← hT]
      have h2 : (r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv) *
          (r2Cmat * Mreal.map (algebraMap ℝ ℂ) * r2Cinv) =
          r2Cmat * (Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)) * r2Cinv := by
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc r2Cinv r2Cmat, r2Cinv_mul_Cmat, Matrix.one_mul]
      rw [h2, Matrix.trace_mul_comm, ← Matrix.mul_assoc, r2Cinv_mul_Cmat, Matrix.one_mul,
        Matrix.det_mul, Matrix.det_mul]
      have hdet_eq : r2Cmat.det * (Mreal.map (algebraMap ℝ ℂ)).det * r2Cinv.det =
          (Mreal.map (algebraMap ℝ ℂ)).det := by
        calc
          r2Cmat.det * (Mreal.map (algebraMap ℝ ℂ)).det * r2Cinv.det
              = (r2Cmat.det * r2Cinv.det) * (Mreal.map (algebraMap ℝ ℂ)).det := by ring
          _ = (Mreal.map (algebraMap ℝ ℂ)).det := by rw [hCdet, one_mul]
      rw [hdet_eq]
      have hmap : 16 * (Mreal.map (algebraMap ℝ ℂ)).det -
          ((Mreal.map (algebraMap ℝ ℂ) * Mreal.map (algebraMap ℝ ℂ)).trace) ^ 2 =
          algebraMap ℝ ℂ (16 * Mreal.det - ((Mreal * Mreal).trace) ^ 2) := by
        rw [map_sub, map_mul, map_ofNat, map_pow, RingHom.map_det, RingHom.mapMatrix_apply,
          r2_ringHom_map_trace, r2_matrix_map_mul]
      rw [hmap, hM_det, map_zero]
  have hrY : HasRankLe (![1, erDefectiveX, Y₁, Y₂] : Tensor3 ℝ 4 4 4) 8 := by
    rw [hY1_eq, hY2_eq]
    exact r2_normalForm_hasRankLe_eight eps1 eps2 ep2 b1 b2 bp1 bp2 gp1 gp2
      (fun s pr qr => (hPQ_real s pr qr).1) (fun s pr qr => (hPQ_real s pr qr).2)
  exact hasRankLe_of_r2TensorEquiv (r2TensorEquiv_symm (r2TensorEquiv_trans heq_Y heq_V)) hrY

end Maxrank444.Real
