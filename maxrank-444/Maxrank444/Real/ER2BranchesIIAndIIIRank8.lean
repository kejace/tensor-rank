module

public import Maxrank444.Real.DoubleJordanAbsorptionRank8
import Mathlib.Tactic

/-!
The R55 II/III tensors and eigenframe parameter identities. The Boolean branch
parameter is `false` for II and `true` for III. The leading Pfaffian coefficient
below is explicitly the eigenframe coefficient, as corrected by Audit 77.
The universal rank-eight conclusions and the implicit-function construction
on Gamma remain unproved; no such conclusions are asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial
open scoped Topology

/-- The fixed defective complex-structure slice. -/
public def er2X : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0]

/-- `Y_1` in the original ER2 coordinates, expanded over the reals. -/
public def er2M (branchIII : Bool) (r w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  if branchIII then
    !![r,2*r^2,-r^4-3*r^2/2-2*r*w+w^2-1/16,2*r^3-2*r^2*w+r/2-w/2;
       2*r^2,r,-2*r^3-2*r^2*w-r/2-w/2,r^4+3*r^2/2-2*r*w-w^2+1/16;
       1,0,-r,1/2; 0,-1,1/2,-r]
  else
    !![r,0,-r^4-r^2/2-2*r*w+w^2-1/16,-2*r^3-2*r^2*w+r/2-w/2;
       0,r,2*r^3-2*r^2*w-r/2-w/2,r^4+r^2/2-2*r*w-w^2+1/16;
       1,0,-r,1/2-2*r^2; 0,-1,1/2-2*r^2,-r]

/-- `Y_i` in the same coordinates and with the same branch convention. -/
public def er2Z (branchIII : Bool) (r w : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  if branchIII then
    !![2*r^2,-r,-2*r^3+2*r^2*w+r/2+w/2,-r^4+r^2/2-2*r*w+w^2-1/16;
       r,-2*r^2,-r^4+r^2/2+2*r*w+w^2-1/16,-2*r^3-2*r^2*w+r/2-w/2;
       0,1,-1/2,r; 1,0,-r,1/2]
  else
    !![0,r,-2*r^3+2*r^2*w-r/2+w/2,-r^4-r^2/2+2*r*w+w^2-1/16;
       -r,0,-r^4-r^2/2-2*r*w+w^2-1/16,-2*r^3-2*r^2*w-r/2-w/2;
       0,1,-2*r^2-1/2,-r; 1,0,r,2*r^2+1/2]

/-- The unified family, in the original slice order `(I,X,Y_1,Y_i)`. -/
public def er2Tensor (branchIII : Bool) (r w : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, er2X, er2M branchIII r w, er2Z branchIII r w]

public def beta (r : ℝ) : ℝ := 4 * r ^ 2 - 1
public def chartN (tau : ℝ) : ℝ := tau ^ 2 + 1

/-- The repeated quadratic is verified on the actual original-coordinate
generators, independently of the rational eigenframe. -/
public theorem er2M_charpoly (branchIII : Bool) (r w : ℝ) :
    (er2M branchIII r w).charpoly = (X^2 - C ((beta r/4)^2+w^2))^2 := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  cases branchIII <;>
    simp [er2M, beta, Matrix.det_succ_row_zero,
      Fin.sum_univ_succ, Matrix.submatrix_apply, Fin.succAbove, Matrix.scalar_apply,
      Matrix.diagonal_apply] <;> ring

public theorem er2M_quadratic_parameter_pos (r w : ℝ)
    (hb : beta r ≠ 0) : 0 < (beta r/4)^2+w^2 := by
  have hs : 0 < (beta r/4)^2 := sq_pos_of_ne_zero (div_ne_zero hb (by norm_num))
  linarith [sq_nonneg w]

/-- The exceptional curve for the unperturbed choice `A=X`. -/
public def Gamma (r tau : ℝ) : Prop := r * chartN tau = tau

/-- The two sum-of-squares numerators in the eigenframe. -/
public def transversalityS (branchIII : Bool) (r tau : ℝ) : ℝ :=
  if branchIII then
    4*r^3*(chartN tau)^2 + 4*r^2*tau*chartN tau - 4*r*tau^2 - tau*chartN tau
  else
    4*r^3*(chartN tau)^2 - 4*r^2*tau*chartN tau - 4*r*tau^2 + tau*chartN tau

/-- This is `t₂ᵉ`, not the original-coordinate coefficient. -/
public def eigenFramePfaffianLeading (branchIII : Bool) (r tau : ℝ) : ℝ :=
  2^15 * tau^4 * (beta r)^6 * chartN tau *
    ((transversalityS branchIII r tau)^2 + r^2*(tau^2-1)^4)

/-- The positive determinant of the R55 eigenframe. -/
public def frameDet (r tau : ℝ) : ℝ :=
  1024 * tau^4 * (beta r)^4 * (chartN tau)^2

/-- The lower-left entries controlling the induced map in H5. -/
public def x12 (r tau : ℝ) : ℝ := -32*tau*beta r*(r*chartN tau-tau)
public def x21 (r tau : ℝ) : ℝ := -32*tau*beta r*(r*chartN tau+tau)
public def z12 (r tau : ℝ) : ℝ :=
  4*r*(beta r)^2*(4*r*tau*chartN tau+tau^4-6*tau^2+1)

public theorem chartN_pos (tau : ℝ) : 0 < chartN tau := by
  unfold chartN
  positivity

public theorem beta_ne_zero (r : ℝ) (hr : 0 < r) (hrhalf : r ≠ 1/2) :
    beta r ≠ 0 := by
  unfold beta
  intro hz
  have hprod : (2*r-1)*(2*r+1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hprod with h | h
  · apply hrhalf
    linarith
  · linarith

public theorem transversalityS_at_one (branchIII : Bool) (r : ℝ) :
    transversalityS branchIII r 1 =
      if branchIII then 2*(2*r+1)^2*(2*r-1) else 2*(2*r-1)^2*(2*r+1) := by
  cases branchIII <;> simp [transversalityS, chartN] <;> ring

public theorem transversalityS_at_one_ne_zero (branchIII : Bool) (r : ℝ)
    (hr : 0 < r) (hrhalf : r ≠ 1/2) : transversalityS branchIII r 1 ≠ 0 := by
  have hm : 2*r-1 ≠ 0 := by intro h; apply hrhalf; linarith
  have hp : 2*r+1 ≠ 0 := by linarith
  rw [transversalityS_at_one]
  cases branchIII <;> simp only [Bool.false_eq_true, ↓reduceIte]
  · exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ hm)) hp
  · exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ hp)) hm

/-- The transversality numerator is positive everywhere, including Gamma. -/
public theorem transversality_sum_sq_pos (branchIII : Bool) (r tau : ℝ)
    (hr : 0 < r) (hrhalf : r ≠ 1/2) (htau : 0 < tau) :
    0 < (transversalityS branchIII r tau)^2 + r^2*(tau^2-1)^4 := by
  by_cases ht : tau = 1
  · subst tau
    simpa using sq_pos_of_ne_zero (transversalityS_at_one_ne_zero branchIII r hr hrhalf)
  · have hn : tau^2-1 ≠ 0 := by
      intro hz
      have hprod : (tau-1)*(tau+1) = 0 := by nlinarith
      rcases mul_eq_zero.mp hprod with h | h
      · apply ht; linarith
      · linarith
    have hp : 0 < r^2*(tau^2-1)^4 :=
      mul_pos (sq_pos_of_pos hr) ((by norm_num : Even 4).pow_pos hn)
    linarith [sq_nonneg (transversalityS branchIII r tau)]

public theorem eigenFramePfaffianLeading_pos (branchIII : Bool) (r tau : ℝ)
    (hr : 0 < r) (hrhalf : r ≠ 1/2) (htau : 0 < tau) :
    0 < eigenFramePfaffianLeading branchIII r tau := by
  have hb := beta_ne_zero r hr hrhalf
  have hsum := transversality_sum_sq_pos branchIII r tau hr hrhalf htau
  unfold eigenFramePfaffianLeading
  exact mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) (pow_pos htau _))
    ((by norm_num : Even _).pow_pos hb)) (chartN_pos tau)) hsum

public theorem frameDet_pos (r tau : ℝ) (hr : 0 < r) (hrhalf : r ≠ 1/2)
    (htau : 0 < tau) : 0 < frameDet r tau := by
  have hb := beta_ne_zero r hr hrhalf
  unfold frameDet
  exact mul_pos (mul_pos (mul_pos (by norm_num) (pow_pos htau _))
    ((by norm_num : Even _).pow_pos hb)) (sq_pos_of_pos (chartN_pos tau))

/-- Audit 77's determinant correction preserves strict positivity. -/
public theorem originalPfaffianLeading_pos (branchIII : Bool) (r tau : ℝ)
    (hr : 0 < r) (hrhalf : r ≠ 1/2) (htau : 0 < tau) :
    0 < eigenFramePfaffianLeading branchIII r tau / frameDet r tau := by
  exact div_pos (eigenFramePfaffianLeading_pos branchIII r tau hr hrhalf htau)
    (frameDet_pos r tau hr hrhalf htau)

public theorem gamma_tau_ne_one (r tau : ℝ) (hrhalf : r ≠ 1/2)
    (hg : Gamma r tau) : tau ≠ 1 := by
  intro ht
  subst tau
  unfold Gamma chartN at hg
  apply hrhalf
  linarith

public theorem gamma_beta_identity (r tau : ℝ) (hg : Gamma r tau) :
    beta r * (chartN tau)^2 = -(tau^2-1)^2 := by
  have hid : beta r * (chartN tau)^2 + (tau^2-1)^2 =
      4*(r*chartN tau-tau)*(r*chartN tau+tau) := by
    unfold beta chartN
    ring
  rw [show r*chartN tau = tau from hg] at hid
  nlinarith

public theorem gamma_beta_neg (r tau : ℝ) (htau : 0 < tau)
    (hrhalf : r ≠ 1/2) (hg : Gamma r tau) : beta r < 0 := by
  have ht := gamma_tau_ne_one r tau hrhalf hg
  have hn : tau^2-1 ≠ 0 := by
    intro hz
    apply ht
    nlinarith
  have hid := gamma_beta_identity r tau hg
  have hp := sq_pos_of_ne_zero hn
  have hN := sq_pos_of_pos (chartN_pos tau)
  nlinarith

public theorem gamma_x12_zero (r tau : ℝ) (hg : Gamma r tau) : x12 r tau = 0 := by
  simp [x12, show r*chartN tau = tau from hg]

public theorem gamma_x21 (r tau : ℝ) (hg : Gamma r tau) :
    x21 r tau = -64*tau^2*beta r := by
  rw [x21, show r*chartN tau = tau from hg]
  ring

public theorem gamma_x21_pos (r tau : ℝ) (htau : 0 < tau)
    (hrhalf : r ≠ 1/2) (hg : Gamma r tau) : 0 < x21 r tau := by
  rw [gamma_x21 r tau hg]
  have hb := gamma_beta_neg r tau htau hrhalf hg
  have ht := sq_pos_of_pos htau
  exact mul_pos_of_neg_of_neg (by nlinarith) hb

public theorem gamma_z12 (r tau : ℝ) (hg : Gamma r tau) :
    z12 r tau = 4*r*(beta r)^2*(tau^2-1)^2 := by
  have hid : 4*r*tau*chartN tau+tau^4-6*tau^2+1 = (tau^2-1)^2 := by
    calc
      _ = 4*tau*(r*chartN tau-tau)+(tau^2-1)^2 := by ring
      _ = _ := by rw [show r*chartN tau = tau from hg]; ring
  simp only [z12, hid]

public theorem gamma_z12_pos (r tau : ℝ) (hr : 0 < r) (htau : 0 < tau)
    (hrhalf : r ≠ 1/2) (hg : Gamma r tau) : 0 < z12 r tau := by
  have hb := beta_ne_zero r hr hrhalf
  have ht := gamma_tau_ne_one r tau hrhalf hg
  have hn : tau^2-1 ≠ 0 := by intro hz; apply ht; nlinarith
  rw [gamma_z12 r tau hg]
  exact mul_pos (mul_pos (mul_pos (by norm_num) hr) (sq_pos_of_ne_zero hb))
    (sq_pos_of_ne_zero hn)

/-- The exact open sign condition for the perturbed induced map on Gamma.
The second entry of the Z block may be arbitrary. -/
public theorem eventually_perturbed_H5 (r tau z21 : ℝ) (hr : 0 < r)
    (htau : 0 < tau) (hrhalf : r ≠ 1/2) (hg : Gamma r tau) :
    ∀ᶠ t in 𝓝 (0 : ℝ), 0 < t →
      0 < (x12 r tau + t*z12 r tau)*(x21 r tau + t*z21) := by
  have hc : Continuous (fun t : ℝ => x21 r tau + t*z21) := by fun_prop
  have he : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < x21 r tau + t*z21 :=
    (hc.continuousAt (x := 0)).eventually (isOpen_Ioi.mem_nhds (by
      simpa using gamma_x21_pos r tau htau hrhalf hg))
  filter_upwards [he] with t ht
  intro htpos
  rw [gamma_x12_zero r tau hg, zero_add]
  exact mul_pos (mul_pos htpos (gamma_z12_pos r tau hr htau hrhalf hg)) ht

/-- Audit 77's simplified H6 coefficient at the universal choice y2=2. -/
public theorem gamma_H6_coefficient_ne_zero (r tau : ℝ) (htau : 0 < tau)
    (hrhalf : r ≠ 1/2) (hg : Gamma r tau) :
    beta r * (2 - (2 : ℝ)⁻¹) ≠ 0 := by
  exact mul_ne_zero (gamma_beta_neg r tau htau hrhalf hg).ne (by norm_num)

/-- The symmetric eigenframe form with its off-diagonal parameter independent. -/
public def eigenOmega (sp sm rho1 rho2 R12 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,sp,0; 0,0,0,sm; sp,0,rho1,R12; 0,sm,R12,rho2]

/-- The normal form of X used to compute the Pfaffian quadric. -/
public def eigenX (j11 j12 j21 x12 x21 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![j11,j12,0,0; j21,-j11,0,0; 0,x12,j11,j12; x21,0,j21,-j11]

public theorem eigenOmega_symmetric (sp sm rho1 rho2 R12 : ℝ) :
    (eigenOmega sp sm rho1 rho2 R12).transpose = eigenOmega sp sm rho1 rho2 R12 := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem eigenOmega_det (sp sm rho1 rho2 R12 : ℝ) :
    (eigenOmega sp sm rho1 rho2 R12).det = (sp*sm)^2 := by
  simp [eigenOmega, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- The bilinear quadric identity is stated in the eigenframe throughout.
This is an identity for the actual skew matrix and the repository's Pfaffian. -/
public theorem eigenframe_pfaffian_quadric (sp sm rho1 rho2 R12 : ℝ)
    (j11 j12 j21 x12 x21 : ℝ) :
    Div443.pfaffian
      (Div443.skewForm (eigenOmega sp sm rho1 rho2 R12) (eigenX j11 j12 j21 x12 x21)) =
    (x12*x21)*rho1*rho2 - sm*(j12*x21-j21*x12)*rho1 +
      sp*(j12*x21-j21*x12)*rho2 -
      (2*(sp*x12-sm*x21)*j11*R12 + (x12*x21)*R12^2 + (sp*j12-sm*j21)^2) := by
  simp [Div443.pfaffian, Div443.skewForm, eigenOmega, eigenX,
    Matrix.mul_apply, Fin.sum_univ_four]
  ring

/-- Solving the bilinear quadric uses only one nonzero affine denominator. -/
public theorem bilinear_quadric_rational_solution (a11 a1 a2 a0 y : ℝ)
    (hden : a11*y+a2 ≠ 0) :
    a11*y*(-(a1*y+a0)/(a11*y+a2)) + a1*y +
      a2*(-(a1*y+a0)/(a11*y+a2)) + a0 = 0 := by
  field_simp
  ring

/-- The chart covers every real w; its positive parameter is constructed
from the positive root of `tau^2-k*tau-1=0`. -/
public theorem exists_positive_chart_parameter (r w : ℝ) (hr : 0 < r)
    (hrhalf : r ≠ 1/2) :
    ∃ tau : ℝ, 0 < tau ∧ w = beta r * (tau^2-1) / (8*tau) := by
  have hb := beta_ne_zero r hr hrhalf
  let k := 8*w / beta r
  let s := Real.sqrt (k^2+4)
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s^2 = k^2+4 := Real.sq_sqrt (by positivity)
  have hsk : -k < s := by nlinarith
  let tau := (k+s)/2
  have ht : 0 < tau := by dsimp [tau]; linarith
  have he : tau^2-1 = k*tau := by dsimp [tau]; nlinarith
  refine ⟨tau, ht, ?_⟩
  apply (eq_div_iff (mul_ne_zero (by norm_num) ht.ne')).mpr
  rw [he]
  dsimp [k]
  field_simp

end Maxrank444.Real.ER2
