module

public import Maxrank444.Real.ER2BranchesIIAndIIIClosureRank8
import Mathlib.Tactic

/-!
Transport and chart facts for the R55 Branch II and Branch III families.
This file establishes the original-coordinate frame equations and rank transport.
The unconditional branch rank bounds are not established here: the actual
polarization and residual exclusions still have to be connected to Theorem T.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial Filter
open scoped Topology

set_option maxHeartbeats 2000000
set_option backward.isDefEq.respectTransparency false

private theorem column_frame_det (N : Matrix (Fin 4) (Fin 4) ℝ) (c : ℝ) :
    Matrix.det (fun i j : Fin 4 => if j = 0 then c*N i 0 else
      if j = 1 then c*N i 1 else
      if j = 2 then (1 : Matrix (Fin 4) (Fin 4) ℝ) i 0 else
        (1 : Matrix (Fin 4) (Fin 4) ℝ) i 1) =
      c^2*(N 2 0*N 3 1-N 2 1*N 3 0) := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix_apply, Fin.succAbove, Matrix.one_apply]
  ring

/-- The original-coordinate frame has the determinant specified in R55. -/
public theorem er2Frame_det (branchIII : Bool) (r tau : ℝ) :
    (er2Frame branchIII r tau).det = frameDet r tau := by
  dsimp only [er2Frame]
  rw [Matrix.det_mul]
  rw [column_frame_det]
  cases branchIII <;>
    simp [DoubleJordan.nilpotentPart, er2M, chartLambda,
      beta, chartN, frameDet, pow_two,
      Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix_apply,
      Fin.succAbove] <;> field_simp <;> ring

/-- Invertibility of the actual frame on the exact R55 parameter range. -/
public theorem er2Frame_det_ne_zero (branchIII : Bool) (r tau : ℝ)
    (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2) :
    (er2Frame branchIII r tau).det ≠ 0 := by
  rw [er2Frame_det branchIII r tau]
  exact (frameDet_pos r tau hr hrhalf htau).ne'

/-- Intertwining the original Jordan slice avoids expanding an inverse. -/
public theorem er2Frame_intertwines_M (branchIII : Bool) (r tau : ℝ)
    (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    er2M branchIII r (beta r*(tau^2-1)/(8*tau)) * er2Frame branchIII r tau =
      er2Frame branchIII r tau *
        eigenM (chartLambda r tau) (chartU11 r tau) (chartU12 r tau) := by
  have hN := (chartN_pos tau).ne'
  cases branchIII <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [er2Frame, DoubleJordan.nilpotentPart, er2M, eigenM,
      chartLambda, chartU11, chartU12, Matrix.mul_apply,
      Fin.sum_univ_four, Matrix.one_apply, pow_two] <;>
    field_simp <;> simp only [beta, chartN] <;> ring

/-- The defective complex-structure slice has the claimed normal form. -/
public theorem er2Frame_intertwines_X (branchIII : Bool) (r tau : ℝ)
    (htau : tau ≠ 0) (hb : beta r ≠ 0) :
    er2X * er2Frame branchIII r tau = er2Frame branchIII r tau *
      eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
        (x12 r tau) (x21 r tau) := by
  have hN := (chartN_pos tau).ne'
  cases branchIII <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [er2Frame, DoubleJordan.nilpotentPart, er2M, er2X, eigenX,
      chartLambda, chartJ11, chartJ12, chartJ21, x12, x21, Matrix.mul_apply,
      Fin.sum_univ_four, Matrix.one_apply, pow_two] <;>
    field_simp <;> simp only [beta, chartN] <;> ring

/-- Rank bounds transport through any invertible real frame. -/
public theorem hasRankLe_conjugation_iff
    (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0)
    (T : Tensor3 ℝ 4 4 4) (k : ℕ) :
    HasRankLe (fun i => P⁻¹ * T i * P) k ↔ HasRankLe T k := by
  have hr := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  constructor
  · intro h
    have hh := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h)
    have heq : (fun i => P * (P⁻¹ * T i * P) * P⁻¹) = T := by
      funext i
      calc
        _ = (P*P⁻¹)*T i*(P*P⁻¹) := by simp only [Matrix.mul_assoc]
        _ = T i := by rw [hr, Matrix.one_mul, Matrix.mul_one]
    rwa [heq] at hh
  · intro h
    exact hasRankLe_mul_right P (hasRankLe_mul_left P⁻¹ h)

/-- The actual ER2 family and its ordered eigenframe have the same rank bounds.
The order here remains `(I,X,M,Z)` on both sides. -/
public theorem er2Tensor_hasRankLe_iff_eigenframe (branchIII : Bool) (r tau : ℝ)
    (hr : 0 < r) (htau : 0 < tau) (hrhalf : r ≠ 1/2) (k : ℕ) :
    HasRankLe (er2Tensor branchIII r (beta r*(tau^2-1)/(8*tau))) k ↔
      HasRankLe
        (![1,
          eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
            (x12 r tau) (x21 r tau),
          eigenM (chartLambda r tau) (chartU11 r tau) (chartU12 r tau),
          er2EigenZ branchIII r tau] : Tensor3 ℝ 4 4 4) k := by
  let P := er2Frame branchIII r tau
  have hP := er2Frame_det_ne_zero branchIII r tau hr htau hrhalf
  have hl := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hM := er2Frame_intertwines_M branchIII r tau htau.ne'
    (beta_ne_zero r hr hrhalf)
  have hX := er2Frame_intertwines_X branchIII r tau htau.ne'
    (beta_ne_zero r hr hrhalf)
  have conjugate (B E : Matrix (Fin 4) (Fin 4) ℝ) (h : B*P = P*E) :
      P⁻¹*B*P = E := by
    rw [Matrix.mul_assoc, h, ← Matrix.mul_assoc, hl, Matrix.one_mul]
  have heq : (fun i => P⁻¹ *
      er2Tensor branchIII r (beta r*(tau^2-1)/(8*tau)) i * P) =
      (![1,
        eigenX (chartJ11 r tau) (chartJ12 r tau) (chartJ21 r tau)
          (x12 r tau) (x21 r tau),
        eigenM (chartLambda r tau) (chartU11 r tau) (chartU12 r tau),
        er2EigenZ branchIII r tau] : Tensor3 ℝ 4 4 4) := by
    funext i
    fin_cases i
    · simpa [er2Tensor] using hl
    · exact conjugate _ _ hX
    · exact conjugate _ _ hM
    · rfl
  rw [← heq]
  exact (hasRankLe_conjugation_iff P hP _ k).symm

end Maxrank444.Real.ER2
