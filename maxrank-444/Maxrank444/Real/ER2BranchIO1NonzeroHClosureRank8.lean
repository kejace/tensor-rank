module

import Maxrank444.Real.DoubleJordanTheoremT
public import Maxrank444.Real.ER2BranchesIIAndIIIRank8
import Mathlib.Tactic

/-! Astra R56 O1: the nonzero-h stratum in normalized ER2 coordinates.
The parameters are a = x - ig, c = e - x + ig, w.
All Pfaffians below are computed in the displayed eigenframe. -/
@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O1
open Matrix Polynomial
open DoubleJordan
set_option maxRecDepth 4000
set_option maxHeartbeats 4000000

public def er2M (x g e w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![e - 4*g*x, 2*(-g + x)*(g + x), -(16*e^4 + 64*e^2*g - 64*e^2*x^2 + 8*e^2 - 64*e*g*w - 128*e*g*x + 32*e*w + 64*g^4 + 128*g^2*x^2 - 16*g^2 - 16*w^2 + 64*x^4 + 16*x^2 + 1)/16, (-8*e^3*g - 4*e^3 + 16*e^2*g*x - 4*e^2*w - 8*e*g^2 - 2*e*g + 8*e*x^2 + e - 4*g*x - w)/2;
    2*(-g + x)*(g + x), e + 4*g*x, -(8*e^3*g - 4*e^3 - 16*e^2*g*x + 4*e^2*w - 8*e*g^2 + 2*e*g + 8*e*x^2 + e + 4*g*x + w)/2, (16*e^4 - 64*e^2*g - 64*e^2*x^2 + 8*e^2 - 64*e*g*w + 128*e*g*x - 32*e*w + 64*g^4 + 128*g^2*x^2 - 16*g^2 - 16*w^2 + 64*x^4 + 16*x^2 + 1)/16;
    1, 0, -e + 4*g*x, (-4*e^2 - 4*g^2 + 4*x^2 + 1)/2;
    0, -1, (-4*e^2 - 4*g^2 + 4*x^2 + 1)/2, -e - 4*g*x]

public def er2Z (x g e w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![2*(-g^2 + g + x^2), e + 4*g*x - 2*x, (-8*e^3*g - 4*e^3 + 16*e^2*g*x + 4*e^2*w + 24*e^2*x - 8*e*g^2 - 2*e*g - 16*e*w*x - 40*e*x^2 - e + 16*g^2*w + 16*g^2*x - 8*g*w - 4*g*x + 16*w*x^2 + w + 16*x^3 + 2*x)/2, -(16*e^4 - 128*e^3*x + 128*e^2*g^2 + 128*e^2*g + 320*e^2*x^2 + 8*e^2 - 256*e*g^2*x + 64*e*g*w - 256*e*g*x - 32*e*w - 256*e*x^3 - 32*e*x + 64*g^4 + 128*g^3 + 128*g^2*x^2 + 48*g^2 + 128*g*x^2 - 16*g - 16*w^2 + 64*w*x + 64*x^4 + 16*x^2 + 1)/16;
    -e + 4*g*x + 2*x, -2*(-g^2 - g + x^2), -(16*e^4 - 128*e^3*x + 128*e^2*g^2 - 128*e^2*g + 320*e^2*x^2 + 8*e^2 - 256*e*g^2*x + 64*e*g*w + 256*e*g*x + 32*e*w - 256*e*x^3 - 32*e*x + 64*g^4 - 128*g^3 + 128*g^2*x^2 + 48*g^2 - 128*g*x^2 + 16*g - 16*w^2 - 64*w*x + 64*x^4 + 16*x^2 + 1)/16, (8*e^3*g - 4*e^3 - 16*e^2*g*x - 4*e^2*w + 24*e^2*x - 8*e*g^2 + 2*e*g + 16*e*w*x - 40*e*x^2 - e - 16*g^2*w + 16*g^2*x - 8*g*w + 4*g*x - 16*w*x^2 - w + 16*x^3 + 2*x)/2;
    0, 1, -(4*e^2 - 16*e*x - 12*g^2 + 4*g + 12*x^2 + 1)/2, -8*e*g - e + 12*g*x + 2*x;
    1, 0, -8*e*g + e + 12*g*x - 2*x, (4*e^2 - 16*e*x - 12*g^2 - 4*g + 12*x^2 + 1)/2]

/-- The ER2 slices for a=x-ig and c=e-x+ig, in order I,X,Y₁,Yᵢ. -/
public def er2Tensor (x g e w : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, ER2.er2X, er2M x g e w, er2Z x g e w]

private def Me (h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![h, 0, 1/(2*h), 0;
    0, -h, 0, -1/(2*h);
    0, 0, h, 0;
    0, 0, 0, -h]

private def A (h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-1/(2*h), -1, 0, (8*h^2 - 4*h + 1)/(8*h^3);
    -1, -1/(2*h), (8*h^2 + 4*h + 1)/(8*h^3), 1/h^2;
    0, -2*h, 1/(2*h), 1;
    -2*h, 0, 1, 1/(2*h)]

private def frame (x g h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-h*(-4*g^2 - 8*g*x + 2*h + 4*x^2 + 1)/2, -h*(-4*g^2 - 8*g*x - 2*h + 4*x^2 + 1)/2, (-4*g^2 - 32*g*h*x - 8*g*x + 8*h^2 + 2*h + 4*x^2 + 1)/(8*h), (-4*g^2 - 32*g*h*x - 8*g*x - 8*h^2 + 6*h + 4*x^2 + 1)/(8*h);
    -h*(-4*g^2 + 8*g*x + 2*h + 4*x^2 + 1)/2, -h*(-4*g^2 + 8*g*x - 2*h + 4*x^2 + 1)/2, (-16*g^2*h - 4*g^2 + 8*g*x + 16*h*x^2 - 2*h + 4*x^2 + 1)/(8*h), (-16*g^2*h - 4*g^2 + 8*g*x + 16*h*x^2 + 2*h + 4*x^2 + 1)/(8*h);
    -h, -h, (4*h + 1)/(4*h), (4*h + 1)/(4*h);
    h, h, -1/(4*h), -1/(4*h)]

private def D (x g h : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(8*g^2*h - 4*g^2 + 4*g*h + 8*h*x^2 - h + 4*x^2 - 2*x)/(2*h), -8*g*x + h + 8*x^2 - 2*x, -(-8*g^2 - 16*g*x + 4*g + 16*h*x - 4*h + 8*x^2 - 4*x + 1)/(4*h^2), -(-4*g^2 - 64*g*h^2*x + 8*g*h + 8*h^3 + 16*h^2*x - 8*h^2 + h + 4*x^2 - 2*x)/(8*h^3);
    -8*g^2 - 8*g*x - h - 2*x, -(8*g^2*h + 4*g^2 - 4*g*h + 8*h*x^2 - h - 4*x^2 + 2*x)/(2*h), -(-4*g^2 - 64*g*h^2*x + 32*g*h^2 + 8*g*h - 8*h^3 - 16*h^2*x - h + 4*x^2 - 2*x)/(8*h^3), -(-8*g^2 + 16*g*h - 16*g*x + 4*g + 8*x^2 - 4*x - 1)/(4*h^2);
    0, 2*h*(-4*g^2 + h + 4*x^2 - 2*x), (8*g^2*h + 4*g^2 - 4*g*h + 8*h*x^2 - 8*h*x + h - 4*x^2 + 2*x)/(2*h), 8*g^2 + 8*g*x - 4*g - h - 2*x + 1;
    2*h*(-4*g^2 - h + 4*x^2 - 2*x), 0, 8*g*x - 4*g + h - 8*x^2 + 6*x - 1, -(8*g^2*h - 4*g^2 + 4*g*h + 8*h*x^2 - 8*h*x + h + 4*x^2 - 2*x)/(2*h)]

private def Ω (h y : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, -h, 0;
    0, 0, 0, h;
    -h, 0, y, 0;
    0, h, 0, -(y - 2)/(y - 1)]

private def v (h y : ℝ) : Fin 4 → ℝ :=
  ![(h*y + 1)/(2*h^2), (4*h*y - 8*h + y - 1)/(4*h^2*(y - 1)), 1, 2]

private def B (h y : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-(4*h + y - 1)/(2*h*(y - 1)), -1, (y^2 + 4*y - 1)/(4*h^2*(y - 1)), (8*h^2 - 4*h + 1)/(8*h^3);
    -1, (h*y - h - 1)/(2*h), (8*h^2 + 4*h + 1)/(8*h^3), -(y - 3)^2/(16*h^2*(y - 1));
    0, -2*h, (-4*h + y - 1)/(2*h*(y - 1)), 1;
    -2*h, 0, 1, (h*y - h + 1)/(2*h)]

private def Kry (h y : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(h*y + 1)/(2*h^2), (h*y + 2)/(2*h), (h*y + 3)/2, h*(h*y + 4)/2;
    (4*h*y - 8*h + y - 1)/(4*h^2*(y - 1)), -(4*h*y - 8*h + 5*y - 5)/(4*h*(y - 1)), (4*h*y - 8*h + 9*y - 9)/(4*(y - 1)), -h*(4*h*y - 8*h + 13*y - 13)/(4*(y - 1));
    1, h, h^2, h^3;
    2, -2*h, 2*h^2, -2*h^3]

public def transversality (y x g : ℝ) : ℝ :=
  (8*g^2+16*g*x-4*g+8*x^2-4*x+1)*y^2 +
    (-32*g*x+8*g-32*x^2+16*x-4)*y + 32*x^2-16*x+4

public theorem transversality_sos (x g : ℝ) :
    transversality 0 x g - 3*transversality 2 x g +
      2*transversality 3 x g = 3*((4*g+4*x-1)^2+1) := by
  unfold transversality
  ring

public theorem exists_transverse_chart (x g : ℝ) :
    ∃ y : ℝ, (y = 0 ∨ y = 2 ∨ y = 3) ∧ transversality y x g ≠ 0 := by
  by_contra! hn
  have hs := transversality_sos x g
  rw [hn 0 (Or.inl rfl), hn 2 (Or.inr (Or.inl rfl)),
    hn 3 (Or.inr (Or.inr rfl))] at hs
  nlinarith [sq_nonneg (4*g+4*x-1)]

private theorem frame_data (x g h : ℝ) (hh : h ≠ 0) :
    (frame x g h).det = 4*h^4 ∧
    er2M x g (1/2) (h-g) * frame x g h = frame x g h * Me h ∧
    ER2.er2X * frame x g h = frame x g h * A h ∧
    er2Z x g (1/2) (h-g) * frame x g h = frame x g h * D x g h := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [frame, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
    field_simp [hh]
    ring
  all_goals
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [frame, er2M, er2Z, ER2.er2X, Me, A, D, Matrix.mul_apply,
        Fin.sum_univ_four] <;> field_simp [hh] <;> ring

private theorem form_data (h y : ℝ) (hh : h ≠ 0) (hy : y-1 ≠ 0) :
    (Ω h y).transpose = Ω h y ∧ (Ω h y).det = h^4 ∧
    Ω h y * Me h = (Me h).transpose * Ω h y ∧
    Div443.pfaffian (Ω h y * A h - (A h).transpose * Ω h y) = 0 ∧
    (Ω h y * A h - (A h).transpose * Ω h y) 0 1 = 4*h^2 ∧
    (Ω h y * A h - (A h).transpose * Ω h y) *ᵥ v h y = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [Ω]
  · simp [Ω, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
    ring
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Ω, Me, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  · simp [Div443.pfaffian, Ω, A, Matrix.mul_apply, Fin.sum_univ_four]
    field_simp [hh, hy]
    ring
  · simp [Ω, A, Matrix.mul_apply, Fin.sum_univ_four]
    ring
  · ext i
    fin_cases i <;>
      simp [Ω, A, v, Matrix.mulVec, dotProduct, Matrix.mul_apply,
        Fin.sum_univ_four] <;> field_simp [hh, hy] <;> ring

private theorem polarization (x g h y : ℝ) (hh : h ≠ 0) (hy : y-1 ≠ 0) :
    (y-1) * (Div443.pfaffian ((Ω h y*A h-(A h).transpose*Ω h y)+
      (Ω h y*D x g h-(D x g h).transpose*Ω h y)) -
      Div443.pfaffian (Ω h y*A h-(A h).transpose*Ω h y) -
      Div443.pfaffian (Ω h y*D x g h-(D x g h).transpose*Ω h y)) =
        2*h^2*transversality y x g := by
  simp [Div443.pfaffian, Ω, A, D, transversality, Matrix.mul_apply,
    Fin.sum_univ_four]
  field_simp [hh, hy]
  ring

private theorem cyclic_data (h y : ℝ) (hh : h ≠ 0) (hy : y-1 ≠ 0) :
    Div443.realKrylov (Me h) (v h y) = Kry h y ∧ (Kry h y).det = 16*h^2 := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Div443.realKrylov, Me, v, Kry, pow_succ, Matrix.mul_apply,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> field_simp [hh, hy] <;> ring
  · simp [Kry, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
    field_simp [hh, hy]
    ring

private theorem residual_eq (h y : ℝ) (hh : h ≠ 0) (hy : y-1 ≠ 0) :
    interpolationResidual (Me h) (A h) (v h y) = B h y := by
  have hv : (Div443.realKrylov (Me h) (v h y)).det ≠ 0 := by
    rw [(cyclic_data h y hh hy).1, (cyclic_data h y hh hy).2]
    exact mul_ne_zero (by norm_num) (pow_ne_zero _ hh)
  have he : A h - B h y = Div443.krylovOperator (Me h) (v h y) (A h *ᵥ v h y) := by
    apply Div443.krylovOperator_unique _ _ _ _ hv
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Me, A, B, Matrix.mul_apply, Fin.sum_univ_four] <;>
        field_simp [hh, hy] <;> ring
    · ext i
      fin_cases i <;> simp [A, B, v, Matrix.mulVec, dotProduct,
        Fin.sum_univ_four] <;> field_simp [hh, hy] <;> ring
  unfold interpolationResidual
  rw [← he]
  abel

private theorem characteristic (h : ℝ) :
    (Me h).charpoly = (X^2-C (h^2))^2 := by
  apply Polynomial.funext
  intro t
  rw [Matrix.eval_charpoly]
  simp [Me, Matrix.scalar_apply, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

private theorem secular (h y : ℝ) (hh : h ≠ 0) :
    (Div443.secularPolynomial (Me h) (v h y) (Ω h y *ᵥ v h y)).eval h = -2*h^2 ∧
    (Div443.secularPolynomial (Me h) (v h y) (Ω h y *ᵥ v h y)).eval (-h) = -8*h^2 := by
  constructor <;>
    simp [Div443.eval_secularPolynomial, Me, v, Ω, Matrix.mulVec, dotProduct,
      Matrix.scalar_apply, Matrix.adjugate_fin_succ_eq_det_submatrix,
      Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove] <;>
    field_simp [hh] <;> ring

private theorem residual_data (h y : ℝ) (hh : h ≠ 0) (hy : y-1 ≠ 0) :
    (nilpotentPart (Me h) (h^2) * B h y).charpoly = X^4-C (4*h^2)*X^2 ∧
    (nilpotentPart (Me h) (h^2) * B h y).trace = 0 ∧
    ((B h y).adjugate * nilpotentPart (Me h) (h^2)).trace =
      -3*(y+1)^2/(4*(y-1)) := by
  refine ⟨?_, ?_, ?_⟩
  · apply Polynomial.funext
    intro t
    rw [Matrix.eval_charpoly]
    simp [nilpotentPart, Me, B, pow_two, Matrix.mul_apply,
      Matrix.scalar_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    field_simp [hh, hy]
    ring
  · simp [nilpotentPart, Me, B, pow_two, Matrix.mul_apply, Matrix.trace,
      Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
  · simp [nilpotentPart, Me, B, pow_two, Matrix.mul_apply, Matrix.trace,
      Matrix.smul_apply, smul_eq_mul,
      Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_succ_row_zero,
      Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
    field_simp [hh, hy]
    ring

set_option maxHeartbeats 200000 in
private theorem eigenframe_hasRankLe_eight (x g h : ℝ) (hh : h ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, Me h, A h, D x g h] i) 8 := by
  obtain ⟨y, hyset, hq⟩ := exists_transverse_chart x g
  have hy : y-1 ≠ 0 := by rcases hyset with rfl | rfl | rfl <;> norm_num
  have hyp : y+1 ≠ 0 := by rcases hyset with rfl | rfl | rfl <;> norm_num
  obtain ⟨hsym, hdet, hsymm, hpf, hpivot, hker⟩ := form_data h y hh hy
  have hpos : 0 < h^2 := sq_pos_of_ne_zero hh
  have hpol := polarization x g h y hh hy
  have hpol0 : Div443.pfaffian ((Ω h y*A h-(A h).transpose*Ω h y)+
      (Ω h y*D x g h-(D x g h).transpose*Ω h y)) -
      Div443.pfaffian (Ω h y*A h-(A h).transpose*Ω h y) -
      Div443.pfaffian (Ω h y*D x g h-(D x g h).transpose*Ω h y) ≠ 0 := by
    intro hz
    rw [hz, mul_zero] at hpol
    exact (mul_ne_zero (mul_ne_zero (by norm_num) (ne_of_gt hpos)) hq) hpol.symm
  have hv : (Div443.realKrylov (Me h) (v h y)).det ≠ 0 := by
    rw [(cyclic_data h y hh hy).1, (cyclic_data h y hh hy).2]
    positivity
  have hsign (t : ℝ) (ht : t = h ∨ t = -h) :
      (Div443.secularPolynomial (Me h) (v h y) (Ω h y *ᵥ v h y)).eval t < 0 := by
    rcases ht with hp | hm
    · rw [hp, (secular h y hh).1]
      exact mul_neg_of_neg_of_pos (by norm_num) hpos
    · rw [hm, (secular h y hh).2]
      exact mul_neg_of_neg_of_pos (by norm_num) hpos
  have hsqrt : Real.sqrt (h^2) = h ∨ Real.sqrt (h^2) = -h := by
    rw [Real.sqrt_sq_eq_abs]
    rcases le_total 0 h with hp | hn
    · exact Or.inl (abs_of_nonneg hp)
    · exact Or.inr (abs_of_nonpos hn)
  have hc : (nilpotentPart (Me h) (h^2) * B h y).charpoly.coeff 2 = -4*h^2 := by
    rw [(residual_data h y hh hy).1]
    simp only [Polynomial.coeff_sub, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul]
    norm_num
  apply doubleJordan_absorption_hasRankLe_eight_q1 (Me h) (A h) (D x g h)
    (Ω h y) (v h y) (h^2) hsym (by rw [hdet]; exact pow_ne_zero _ hh)
    hsymm hpos (characteristic h) ⟨0, 1, by decide, by rw [hpivot]; positivity⟩
    hpf hker hpol0 hv
    (hsign _ (by
      rcases hsqrt with hp | hn
      · exact Or.inr (congrArg Neg.neg hp)
      · exact Or.inl (by rw [hn, neg_neg])))
    (hsign _ hsqrt)
  all_goals rw [residual_eq h y hh hy]
  · rw [hc]
    exact mul_ne_zero (by norm_num) (ne_of_gt hpos)
  · rw [hc, (residual_data h y hh hy).2.1]
    nlinarith only [hpos]
  · rw [(residual_data h y hh hy).2.2]
    exact div_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ hyp))
      (mul_ne_zero (by norm_num) hy)

set_option maxHeartbeats 200000 in
/-- R56 O1 in the normalized positive-half chart, for every nonzero h. -/
public theorem normalized_hasRankLe_eight (x g h : ℝ) (hh : h ≠ 0) :
    HasRankLe (er2Tensor x g (1/2) (h-g)) 8 := by
  obtain ⟨hd, hm, hx, hz⟩ := frame_data x g h hh
  have hunit : IsUnit (frame x g h).det := by
    rw [hd]
    exact isUnit_iff_ne_zero.mpr (mul_ne_zero (by norm_num) (pow_ne_zero _ hh))
  have hinv := Matrix.mul_nonsing_inv (frame x g h) hunit
  have back (U V : Matrix (Fin 4) (Fin 4) ℝ)
      (he : U * frame x g h = frame x g h * V) :
      frame x g h * V * (frame x g h)⁻¹ = U := by
    rw [← he, Matrix.mul_assoc, hinv, Matrix.mul_one]
  have hr := hasRankLe_mul_right (frame x g h)⁻¹
    (hasRankLe_mul_left (frame x g h) (eigenframe_hasRankLe_eight x g h hh))
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hr using 1
  funext i
  fin_cases i <;> simp [er2Tensor, Fin.sum_univ_four, back _ _ hm,
    back _ _ hx, back _ _ hz, hinv]

private def phase : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]

private theorem phase_entries (U : Matrix (Fin 4) (Fin 4) ℝ) :
    phase * U * phase =
      !![-U 1 1, U 1 0, -U 1 3, U 1 2;
          U 0 1, -U 0 0, U 0 3, -U 0 2;
          -U 3 1, U 3 0, -U 3 3, U 3 2;
          U 2 1, -U 2 0, U 2 3, -U 2 2] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [phase, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]

private theorem reflected_slices (x g w : ℝ) :
    phase * er2M (-x) (-g) (1/2) w * phase = er2M x g (-1/2) w ∧
    phase * er2Z (-x) (-g) (1/2) w * phase = er2Z x g (-1/2) w := by
  constructor <;> rw [phase_entries] <;> ext i j
  all_goals fin_cases i <;> fin_cases j <;> norm_num [er2M, er2Z] <;> ring

set_option maxHeartbeats 200000 in
/-- The negative-half chart has h=w-g, with the same nonzero-h conclusion. -/
public theorem reflected_hasRankLe_eight (x g h : ℝ) (hh : h ≠ 0) :
    HasRankLe (er2Tensor x g (-1/2) (h+g)) 8 := by
  have hphase : phase * phase = -1 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [phase, Matrix.mul_apply, Fin.sum_univ_four]
  have hx : phase * ER2.er2X * phase = -ER2.er2X := by
    rw [phase_entries]
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [ER2.er2X]
  obtain ⟨hm, hz⟩ := reflected_slices x g (h+g)
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
  have he : er2Tensor x g (-1/2) (h+g) =
      fun i : Fin 4 => ∑ k : Fin 4, C i k •
        (phase * er2Tensor (-x) (-g) (1/2) (h-(-g)) k * phase) := by
    funext i
    fin_cases i <;> simp [er2Tensor, C, Fin.sum_univ_four, sub_neg_eq_add, hx, hphase]
    · simpa using hm.symm
    · simpa using hz.symm
  rw [he]
  exact hasRankLe_slice_map C (hasRankLe_mul_right phase (hasRankLe_mul_left phase
    (normalized_hasRankLe_eight (-x) (-g) h hh)))

set_option maxHeartbeats 200000 in
/-- Every normalized ER2 space with |e|=1/2 and h=w+2ge nonzero has rank at most 8. -/
public theorem abs_half_hasRankLe_eight (x g e w : ℝ)
    (he : |e| = 1/2) (hh : w+2*g*e ≠ 0) : HasRankLe (er2Tensor x g e w) 8 := by
  rcases le_total 0 e with hp | hn
  · rw [abs_of_nonneg hp] at he
    subst e
    convert normalized_hasRankLe_eight x g (w+g) (by convert hh using 1; ring) using 1;
      congr 1; ring
  · rw [abs_of_nonpos hn] at he
    have he' : e = -1/2 := by linarith
    subst e
    convert reflected_hasRankLe_eight x g (w-g) (by convert hh using 1; ring) using 1;
      congr 1; ring

end Maxrank444.Real.ER2.O1
