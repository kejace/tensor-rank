module

public import Maxrank444.Real.ER2BranchesIIAndIIIFinal
import Maxrank444.Real.DoubleJordanTheoremT

/-!
Residual sign identities and absorption interfaces for the two ER2 branches.
The generic adjugate-trace exclusion is still needed for unconditional closure.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial Filter
open scoped Topology

set_option maxHeartbeats 8000000
set_option backward.isDefEq.respectTransparency false

/-- A polynomial interpolant preserves the nilpotent kernel plane. -/
private theorem interpolant_lower_left (lam u h : ℝ) (hl : lam ≠ 0) (hu : u ≠ 0)
    (v y : Fin 4 → ℝ) :
    let P := Div443.krylovOperator (eigenM lam u h) v y
    P 2 0 = 0 ∧ P 2 1 = 0 ∧ P 3 0 = 0 ∧ P 3 1 = 0 := by
  dsimp only
  let M := eigenM lam u h
  let N := DoubleJordan.nilpotentPart M (lam^2)
  have hc := Div443.krylovOperator_commutes M N v y
    (DoubleJordan.nilpotentPart_commutes M (lam^2))
  have hn : N = !![0,0,2*lam*u,0; 0,0,0,2*lam*u; 0,0,0,0; 0,0,0,0] :=
    eigenM_nilpotentPart lam u h
  have hij (i j : Fin 4) := congrFun (congrFun hc i) j
  have h00 := hij 0 0
  have h01 := hij 0 1
  have h10 := hij 1 0
  have h11 := hij 1 1
  rw [hn] at h00 h01 h10 h11
  simp [Matrix.mul_apply, Fin.sum_univ_four, hl, hu] at h00 h01 h10 h11
  exact ⟨h00, h01, h10, h11⟩

/-- H5 only sees the off-diagonal lower-left entries of the residual. -/
public theorem eigen_residual_direction_charpoly (lam u h : ℝ)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (h20 : B 2 0 = 0) (h31 : B 3 1 = 0) :
    let N := DoubleJordan.nilpotentPart (eigenM lam u h) (lam^2)
    (N*B).charpoly = X^4-C ((2*lam*u)^2*B 2 1*B 3 0)*X^2 ∧
    (N*eigenM lam u h*B).charpoly =
      X^4+C ((2*lam*u)^2*lam^2*B 2 1*B 3 0)*X^2 := by
  dsimp only
  rw [eigenM_nilpotentPart]
  constructor <;> apply Polynomial.funext <;> intro x <;>
    rw [Matrix.eval_charpoly] <;>
    simp [eigenM, Matrix.vecMul, dotProduct, h20, h31,
      Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix_apply,
      Fin.succAbove, Matrix.scalar_apply, Matrix.diagonal_apply] <;> ring

/-- The two permitted directions both have trace zero. -/
public theorem eigen_residual_direction_trace (lam u h : ℝ)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (h20 : B 2 0 = 0) (h31 : B 3 1 = 0) :
    let N := DoubleJordan.nilpotentPart (eigenM lam u h) (lam^2)
    (N*B).trace = 0 ∧ (N*eigenM lam u h*B).trace = 0 := by
  dsimp only
  rw [eigenM_nilpotentPart]
  simp [eigenM, Matrix.trace, Matrix.vecMul, dotProduct, Fin.sum_univ_four, h20, h31]

/-- H5 holds for one of the two directions whenever the induced map is invertible. -/
public theorem eigen_residual_H5 (lam u h : ℝ) (hl : lam ≠ 0) (hu : u ≠ 0)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (h20 : B 2 0 = 0) (h31 : B 3 1 = 0)
    (hxy : B 2 1*B 3 0 ≠ 0) :
    ∃ q : ℝ[X], (q = 1 ∨ q = X) ∧
      let W := DoubleJordan.nilpotentPart (eigenM lam u h) (lam^2) *
        aeval (eigenM lam u h) q * B
      W.charpoly.coeff 2 ≠ 0 ∧ 0 < W.trace^2-4*W.charpoly.coeff 2 := by
  obtain ⟨hc, hx⟩ := eigen_residual_direction_charpoly lam u h B h20 h31
  obtain ⟨htc, htx⟩ := eigen_residual_direction_trace lam u h B h20 h31
  have hn : 0 < (2*lam*u)^2 := sq_pos_of_ne_zero
    (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu)
  rcases lt_or_gt_of_ne hxy with hs | hs
  · refine ⟨X, Or.inr rfl, ?_⟩
    simp only [aeval_X]
    rw [hx, htx]
    have hz : (2*lam*u)^2*lam^2*(B 2 1*B 3 0) < 0 :=
      mul_neg_of_pos_of_neg (mul_pos hn (sq_pos_of_ne_zero hl)) hs
    simp only [Polynomial.coeff_add, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul,
      show (2 : ℕ) ≠ 4 by decide, ite_false, ite_true, mul_one, zero_add]
    constructor <;> nlinarith
  · refine ⟨1, Or.inl rfl, ?_⟩
    simp only [map_one, Matrix.mul_one]
    rw [hc, htc]
    have hz : 0 < (2*lam*u)^2*(B 2 1*B 3 0) := mul_pos hn hs
    simp only [Polynomial.coeff_sub, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul,
      show (2 : ℕ) ≠ 4 by decide, ite_false, ite_true, mul_one, zero_sub]
    constructor <;> nlinarith

/-- H5 for the actual interpolated residual, independently of its cyclic vector. -/
public theorem interpolationResidual_H5 (lam u h : ℝ) (hl : lam ≠ 0) (hu : u ≠ 0)
    (A : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (h20 : A 2 0 = 0) (h31 : A 3 1 = 0) (hxy : A 2 1*A 3 0 ≠ 0) :
    let M := eigenM lam u h
    let B := DoubleJordan.interpolationResidual M A v
    ∃ q : ℝ[X], (q = 1 ∨ q = X) ∧
      let W := DoubleJordan.nilpotentPart M (lam^2)*aeval M q*B
      W.charpoly.coeff 2 ≠ 0 ∧ 0 < W.trace^2-4*W.charpoly.coeff 2 := by
  dsimp only
  obtain ⟨hp20, hp21, hp30, hp31⟩ := interpolant_lower_left lam u h hl hu v (A *ᵥ v)
  apply eigen_residual_H5 lam u h hl hu
  · simpa [DoubleJordan.interpolationResidual, hp20] using h20
  · simpa [DoubleJordan.interpolationResidual, hp31] using h31
  · simpa [DoubleJordan.interpolationResidual, hp21, hp30] using hxy

/-- Both nonzero Jordan parameters are available on the chart. -/
public theorem chart_jordan_parameters_ne_zero (r t : ℝ) (ht : t ≠ 0)
    (hb : beta r ≠ 0) : chartLambda r t ≠ 0 ∧ chartU11 r t ≠ 0 := by
  have hN := (chartN_pos t).ne'
  exact ⟨div_ne_zero (mul_ne_zero hb hN) (mul_ne_zero (by norm_num) ht),
    one_div_ne_zero (mul_ne_zero (mul_ne_zero
      (mul_ne_zero (by norm_num) ht) hb) hN)⟩

/-- Off Gamma, H5 holds for every interpolation vector and both branches. -/
public theorem chart_interpolationResidual_H5 (r t : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : ¬ Gamma r t)
    (v : Fin 4 → ℝ) :
    let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    let B := DoubleJordan.interpolationResidual M A v
    ∃ q : ℝ[X], (q = 1 ∨ q = X) ∧
      let W := DoubleJordan.nilpotentPart M ((chartLambda r t)^2)*aeval M q*B
      W.charpoly.coeff 2 ≠ 0 ∧ 0 < W.trace^2-4*W.charpoly.coeff 2 := by
  dsimp only
  have hb := beta_ne_zero r hr hh
  obtain ⟨hl, hu⟩ := chart_jordan_parameters_ne_zero r t ht.ne' hb
  apply interpolationResidual_H5 _ _ _ hl hu _ v rfl rfl
  change x12 r t*x21 r t ≠ 0
  have hn : r*chartN t-t ≠ 0 := by
    intro hz
    exact hg (sub_eq_zero.mp hz)
  have hp : r*chartN t+t ≠ 0 := (add_pos (mul_pos hr (chartN_pos t)) ht).ne'
  simp [x12, x21, ht.ne', hb, hn, hp]

/-- H5 on the actual Gamma pencil, uniformly for all interpolation vectors. -/
public theorem gamma_interpolationResidual_H5 (b : Bool) (r t : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : Gamma r t) :
    let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    ∀ᶠ s in 𝓝 (0 : ℝ), 0 < s → ∀ v : Fin 4 → ℝ,
      let B := DoubleJordan.interpolationResidual M (A+s • er2EigenZ b r t) v
      let W := DoubleJordan.nilpotentPart M ((chartLambda r t)^2)*B
      W.charpoly.coeff 2 ≠ 0 ∧ 0 < W.trace^2-4*W.charpoly.coeff 2 := by
  dsimp only
  have hb := beta_ne_zero r hr hh
  obtain ⟨hl, hu⟩ := chart_jordan_parameters_ne_zero r t ht.ne' hb
  filter_upwards [eventually_perturbed_H5 r t (chartZ21 r t) hr ht hh hg] with s hs
  intro hspos v
  let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
  let E := A+s • er2EigenZ b r t
  let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
  let B := DoubleJordan.interpolationResidual M E v
  have h20 : E 2 0 = 0 := by
    simp [E, A, er2EigenZ_eq_chartZ b r t hr ht hh, chartZ, eigenX]
  have h31 : E 3 1 = 0 := by
    simp [E, A, er2EigenZ_eq_chartZ b r t hr ht hh, chartZ, eigenX]
  have hxy : 0 < E 2 1*E 3 0 := by
    simpa [E, A, er2EigenZ_eq_chartZ b r t hr ht hh, chartZ, eigenX] using hs hspos
  obtain ⟨hp20, hp21, hp30, hp31⟩ := interpolant_lower_left (chartLambda r t) (chartU11 r t) (chartU12 r t) hl hu v (E *ᵥ v)
  have hb20 : B 2 0 = 0 := by simp [B, M, DoubleJordan.interpolationResidual, h20, hp20]
  have hb31 : B 3 1 = 0 := by simp [B, M, DoubleJordan.interpolationResidual, h31, hp31]
  have hbxy : 0 < B 2 1*B 3 0 := by
    simpa [B, M, DoubleJordan.interpolationResidual, hp21, hp30] using hxy
  have hc := (eigen_residual_direction_charpoly (chartLambda r t) (chartU11 r t) (chartU12 r t) B hb20 hb31).1
  have htr := (eigen_residual_direction_trace (chartLambda r t) (chartU11 r t) (chartU12 r t) B hb20 hb31).1
  change (DoubleJordan.nilpotentPart M ((chartLambda r t)^2)*B).charpoly.coeff 2 ≠ 0 ∧ _
  rw [hc, htr]
  have hz : 0 < (2*chartLambda r t*chartU11 r t)^2*(B 2 1*B 3 0) :=
    mul_pos (sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu)) hbxy
  simp only [Polynomial.coeff_sub, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul,
    show (2 : ℕ) ≠ 4 by decide, ite_false, ite_true, mul_one, zero_sub]
  constructor <;> nlinarith

/-- Exact secular values at the two double eigenvalues. -/
private theorem sealed_eigenM_secular_endpoints (lam u11 u12 sp sm a b R : ℝ)
    (v : Fin 4 → ℝ) :
    let M := eigenM lam u11 u12
    let Om := eigenOmega sp sm a b R
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval lam =
      4*lam^2*u11*sp*(v 2)^2 ∧
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-lam) =
      -4*lam^2*u11*sm*(v 3)^2 := by
  constructor <;>
    simp [Div443.eval_secularPolynomial, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.adjugate_fin_succ_eq_det_submatrix,
      Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
      Matrix.scalar_apply, Matrix.diagonal_apply, eigenM, eigenOmega] <;> ring

/-- H4 holds for every cyclic vector in the free-diagonal chart. -/
private theorem sealed_chart_secular_endpoints_neg (r t a b : ℝ) (v : Fin 4 → ℝ)
    (ht : t ≠ 0) (hb : beta r ≠ 0) (hv2 : v 2 ≠ 0) (hv3 : v 3 ≠ 0) :
    let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
    let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) a b
      (jordanR12 r t)
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt ((chartLambda r t)^2)) < 0 ∧
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt ((chartLambda r t)^2)) < 0 := by
  dsimp only
  obtain ⟨hp, hm⟩ := sealed_eigenM_secular_endpoints (chartLambda r t) (chartU11 r t)
    (chartU12 r t) (jordanWeightPlus r t) (jordanWeightMinus r t) a b (jordanR12 r t) v
  have hl : chartLambda r t ≠ 0 :=
    div_ne_zero (mul_ne_zero hb (chartN_pos t).ne') (mul_ne_zero (by norm_num) ht)
  obtain ⟨hsp, hsm⟩ := chart_jordan_sign_neg r t ht hb
  have hplus : 4*(chartLambda r t)^2*chartU11 r t*jordanWeightPlus r t*(v 2)^2 < 0 := by
    have hh := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0 : ℝ) < 4)
      (sq_pos_of_ne_zero hl)) hsp
    convert mul_neg_of_neg_of_pos hh (sq_pos_of_ne_zero hv2) using 1; ring
  have hminus : -4*(chartLambda r t)^2*chartU11 r t*jordanWeightMinus r t*(v 3)^2 < 0 := by
    have hh := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0 : ℝ) < 4)
      (sq_pos_of_ne_zero hl)) hsm
    convert mul_neg_of_neg_of_pos hh (sq_pos_of_ne_zero hv3) using 1; ring
  rw [Real.sqrt_sq_eq_abs]
  rcases le_total 0 (chartLambda r t) with h | h
  · rw [abs_of_nonneg h, hp, hm]
    exact ⟨hminus, hplus⟩
  · rw [abs_of_nonpos h, neg_neg, hp, hm]
    exact ⟨hplus, hminus⟩

/-- The residual is continuous along any continuous cyclic-vector path. -/
public theorem interpolationResidual_continuousAt
    (M : Matrix (Fin 4) (Fin 4) ℝ)
    (A : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (v : ℝ → Fin 4 → ℝ)
    (hA : ContinuousAt A 0) (hv : ContinuousAt v 0)
    (hc : (Div443.realKrylov M (v 0)).det ≠ 0) :
    ContinuousAt (fun s => DoubleJordan.interpolationResidual M (A s) (v s)) 0 := by
  have hK : ContinuousAt (fun s => Div443.realKrylov M (v s)) 0 := by
    unfold Div443.realKrylov
    fun_prop
  have hi : ContinuousAt (fun s => (Div443.realKrylov M (v s))⁻¹) 0 :=
    (continuousAt_matrix_inv _ (by
      rw [show (Ring.inverse : ℝ → ℝ) = Inv.inv from funext Ring.inverse_eq_inv]
      exact continuousAt_inv₀ hc)).comp hK
  unfold DoubleJordan.interpolationResidual Div443.krylovOperator
  fun_prop

/-- A nonzero residual adjugate trace persists with the same scale parameter. -/
public theorem eventually_interpolationResidual_H6
    (M L : Matrix (Fin 4) (Fin 4) ℝ)
    (A : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (v : ℝ → Fin 4 → ℝ)
    (hA : ContinuousAt A 0) (hv : ContinuousAt v 0)
    (hc : (Div443.realKrylov M (v 0)).det ≠ 0)
    (he : ∃ a : ℝ,
      (DoubleJordan.interpolationResidual M (A 0) (v 0) -
        a • (L*DoubleJordan.interpolationResidual M (A 0) (v 0))).adjugate.trace ≠ 0) :
    ∀ᶠ s in 𝓝 (0 : ℝ), ∃ a : ℝ,
      (DoubleJordan.interpolationResidual M (A s) (v s) -
        a • (L*DoubleJordan.interpolationResidual M (A s) (v s))).adjugate.trace ≠ 0 := by
  obtain ⟨a, ha⟩ := he
  have hB := interpolationResidual_continuousAt M A v hA hv hc
  have hC : ContinuousAt (fun s => DoubleJordan.interpolationResidual M (A s) (v s) -
      a • (L*DoubleJordan.interpolationResidual M (A s) (v s))) 0 := by fun_prop
  have hadj := continuous_id.matrix_adjugate.continuousAt.comp hC
  have htr : ContinuousAt (fun s =>
      (DoubleJordan.interpolationResidual M (A s) (v s) -
        a • (L*DoubleJordan.interpolationResidual M (A s) (v s))).adjugate.trace) 0 := by
    unfold Matrix.trace
    fun_prop
  filter_upwards [htr.eventually_ne ha] with s hs
  exact ⟨a, hs⟩

/-- Absorption and original-coordinate transport with the residual exclusion explicit. -/
public theorem er2_chart_hasRankLe_eight_of_H6 (b : Bool) (r t a c z : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : ¬ Gamma r t) (hz : z ≠ 0) :
    let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    let D := er2EigenZ b r t
    let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) a c (jordanR12 r t)
    let v := skewKernel (Div443.skewForm Om A) z
    let B := DoubleJordan.interpolationResidual M A v
    quadricValue A (jordanWeightPlus r t) (jordanWeightMinus r t) (jordanR12 r t) a c = 0 →
    polarizationValue A D (jordanWeightPlus r t) (jordanWeightMinus r t)
      (jordanR12 r t) a c ≠ 0 →
    (∀ q : ℝ[X], q = 1 ∨ q = X →
      let L := DoubleJordan.nilpotentPart M ((chartLambda r t)^2)*aeval M q
      ∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0) →
    HasRankLe (er2Tensor b r (beta r*(t^2-1)/(8*t))) 8 := by
  intro M A D Om v B hpf hpol he
  have hb := beta_ne_zero r hr hh
  have hpivot := chart_skew_pivot_pos r t a c hr ht hh
  have hpf' : Div443.pfaffian (Om*A-A.transpose*Om) = 0 := hpf
  have hskew := Div443.skewForm_transpose Om A (eigenOmega_symmetric _ _ _ _ _)
  have hker : (Om*A-A.transpose*Om) *ᵥ v = 0 :=
    skewKernel_apply _ z hskew hpivot.ne' hpf'
  have hv := chart_skewKernel_cyclic (Div443.skewForm Om A) r t z ht.ne' hb hz
  have hv2 : v 2 ≠ 0 := by simp [v, skewKernel, DoubleJordan.kernelChart]
  have hv3 : v 3 ≠ 0 := by simpa [v, skewKernel, DoubleJordan.kernelChart] using hz
  obtain ⟨hm, hp⟩ := sealed_chart_secular_endpoints_neg r t a c v ht.ne' hb hv2 hv3
  obtain ⟨q, hq, hc, hgap⟩ := chart_interpolationResidual_H5 r t hr ht hh hg v
  have hsum : Om*(A+D)-(A+D).transpose*Om =
      (Om*A-A.transpose*Om)+(Om*D-D.transpose*Om) := by
    simp only [Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]
    abel
  have hpol' : Div443.pfaffian ((Om*A-A.transpose*Om)+(Om*D-D.transpose*Om))-
      Div443.pfaffian (Om*A-A.transpose*Om)-Div443.pfaffian (Om*D-D.transpose*Om) ≠ 0 := by
    change Div443.pfaffian (Om*(A+D)-(A+D).transpose*Om)-
      Div443.pfaffian (Om*A-A.transpose*Om)-Div443.pfaffian (Om*D-D.transpose*Om) ≠ 0 at hpol
    rwa [hsum] at hpol
  have hRank := DoubleJordan.doubleJordan_absorption_hasRankLe_eight M A D Om v
    ((chartLambda r t)^2) q (eigenOmega_symmetric _ _ _ _ _)
    (chart_omega_det_ne_zero r t a c ht.ne' hb)
    (chart_omega_symmetrizes r t a c ht.ne' hb)
    (sq_pos_of_ne_zero (chart_jordan_parameters_ne_zero r t ht.ne' hb).1)
    (eigenM_charpoly _ _ _)
    ⟨0, 1, by decide, hpivot.ne'⟩ hpf' hker hpol' hv hm hp hc hgap (he q hq)
  apply (er2Tensor_hasRankLe_iff_eigenframe b r t hr ht hh 8).mpr
  obtain ⟨u, v', w, hw⟩ := hRank
  refine ⟨u, v', fun l i => w l (Equiv.swap 1 2 i), ?_⟩
  intro i j k
  have hi := hw (Equiv.swap 1 2 i) j k
  fin_cases i <;> simpa [M, A, D, Equiv.swap_apply_def] using hi

end Maxrank444.Real.ER2
