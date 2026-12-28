module
public import Maxrank444.Real.ER2BranchesIIAndIIISealedFinal
import Maxrank444.Real.DoubleJordanTheoremT
@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 200000
set_option backward.isDefEq.respectTransparency false
/-- The interpolant written without a matrix inverse. -/
private def explicitInterpolant (l h j k m x y p q z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let a := j+x*q+k*z
  let b := (y*p+m-j*z)/z
  let d := h*(a-b)/(2*l)
  !![a,0,j*p+k*q-a*p-d*z,d; 0,b,d,(m*p-j*q-b*q-d)/z; 0,0,a,0; 0,0,0,b]
private theorem explicitInterpolant_eq (l u h j k m x y p q z : ℝ) (hl : l ≠ 0) (hu : u ≠ 0) (hz : z ≠ 0) : explicitInterpolant l h j k m x y p q z = Div443.krylovOperator (eigenM l u h) (![p,q,1,z]) (eigenX j k m x y *ᵥ ![p,q,1,z]) := by
  apply Div443.krylovOperator_unique
  · rw [eigenM_krylov_det]
    simpa using mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num : (16 : ℝ) ≠ 0) (pow_ne_zero 4 hl)) (pow_ne_zero 2 hu)) (pow_ne_zero 2 hz)
  · ext i j'
    fin_cases i <;> fin_cases j' <;> simp [explicitInterpolant, eigenM, Matrix.mul_apply, Fin.sum_univ_four] <;> field_simp <;> ring
  · ext i
    fin_cases i <;> simp [explicitInterpolant, eigenX, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> field_simp <;> ring
/-- Clearing the two possible powers of the free kernel coordinate. -/
private def slopePolynomial (l h j k m x y p₀ p₁ q₀ q₁ e : ℝ) : ℝ[X] :=
  let p := C p₀+C p₁*X
  let q := C q₀+C q₁*X
  let a := C j+C x*q+C k*X
  let b := C (y*p₀+m)+C (y*p₁-j)*X
  let d := C (h/(2*l))*(X*a-b)
  let c := C j*p+C k*q-a*p-d
  let f := C m*X*p-C j*X*q-b*q-d
  show ℝ[X] from -(X*b+C j*X^2)*C (k*y+m*x)+f*C (x*y)+ C e*((-X^2*a+C j*X^2)*C (k*y+m*x)+X^2*c*C (x*y))
private theorem slopePolynomial_zero_coeff (l h j k m x y p₀ p₁ q₀ q₁ e : ℝ) : (slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ e).coeff 0 = x*y*(m+y*p₀)*(h/(2*l)-q₀) := by
  simp [slopePolynomial]; ring
private theorem slopePolynomial_residual (l u h j k m x y p₀ p₁ q₀ q₁ z e : ℝ) (hl : l ≠ 0) (hu : u ≠ 0) (hz : z ≠ 0) : let B := DoubleJordan.interpolationResidual (eigenM l u h) (eigenX j k m x y) ![p₀+p₁*z,q₀+q₁*z,1,z]; (slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ e).eval z = z^2*(B.adjugate 2 0+e*B.adjugate 3 1) := by
  dsimp only
  unfold DoubleJordan.interpolationResidual
  rw [← explicitInterpolant_eq l u h j k m x y _ _ z hl hu hz]
  simp [slopePolynomial, explicitInterpolant, eigenX, Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  field_simp
  ring
/-- Nonzero cleared slope polynomials supply one vector for both directions. -/
private theorem exists_z_of_slopePolynomials (l u h j k m x y p₀ p₁ q₀ q₁ : ℝ) (hl : l ≠ 0) (hu : u ≠ 0) (hp : slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ 1 ≠ 0) (hm : slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ (-1) ≠ 0) : ∃ z : ℝ, z ≠ 0 ∧ ∀ q : ℝ[X], q = 1 ∨ q = X → let M := eigenM l u h; let B := DoubleJordan.interpolationResidual M (eigenX j k m x y) ![p₀+p₁*z,q₀+q₁*z,1,z]; let L := DoubleJordan.nilpotentPart M (l^2)*aeval M q; ∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0 := by
  obtain ⟨n, hn⟩ := exists_nat_eval_ne_zero (X*slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ 1 * slopePolynomial l h j k m x y p₀ p₁ q₀ q₁ (-1)) (mul_ne_zero (mul_ne_zero X_ne_zero hp) hm)
  simp only [eval_mul, eval_X, mul_ne_zero_iff] at hn
  obtain ⟨⟨hz, hp⟩, hm⟩ := hn
  refine ⟨n, hz, ?_⟩
  intro q hq M B L
  have hplus : B.adjugate 2 0+B.adjugate 3 1 ≠ 0 := by
    have he := slopePolynomial_residual l u h j k m x y p₀ p₁ q₀ q₁ n 1 hl hu hz
    intro hh
    simp only [one_mul] at he
    exact hp (by rw [he, hh, mul_zero])
  have hminus : B.adjugate 2 0-B.adjugate 3 1 ≠ 0 := by
    have he := slopePolynomial_residual l u h j k m x y p₀ p₁ q₀ q₁ n (-1) hl hu hz
    intro hh
    simp only [neg_one_mul, ← sub_eq_add_neg] at he
    exact hm (by rw [he, hh, mul_zero])
  have htr : (B.adjugate*L).trace ≠ 0 := by
    rcases hq with rfl | rfl
    · have he : (B.adjugate*L).trace = 2*l*u*(B.adjugate 2 0+B.adjugate 3 1) := by
        simp [L, M, eigenM_nilpotentPart, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]
        ring
      rw [he]
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu) hplus
    · have he : (B.adjugate*L).trace = 2*l*u*l*(B.adjugate 2 0-B.adjugate 3 1) := by
        dsimp only [L, M]
        rw [eigenM_nilpotentPart]
        simp [eigenM, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four]
        ring
      rw [he]
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hl) hu) hl) hminus
  obtain ⟨s, hs⟩ := DoubleJordan.exists_residual_coeff_one_ne_zero_of_trace B L (DoubleJordan.polynomial_jordanDirection_sq_zero M (l^2) q (eigenM_charpoly l u h)) htr
  refine ⟨s, ?_⟩
  simpa only [DoubleJordan.charpoly_coeff_one_eq_neg_trace_adjugate, neg_ne_zero] using hs
private theorem slopePolynomial_gamma_coeff (l h j k m y p₀ p₁ q₀ q₁ e : ℝ) : (slopePolynomial l h j k m 0 y p₀ p₁ q₀ q₁ e).coeff 3 = -e*k^2*y := by
  have hp : slopePolynomial l h j k m 0 y p₀ p₁ q₀ q₁ e = C (-k*y*(y*p₀+m))*X+C (-k*y^2*p₁)*X^2+C (-e*k^2*y)*X^3 := by
    simp only [slopePolynomial, map_mul, map_add, map_neg, map_pow, map_sub, map_zero]
    ring
  rw [hp]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X]
  norm_num
private theorem slopePolynomial_one_coeff (l j k m x y p₀ q₁ e : ℝ) : (slopePolynomial l 0 j k m x y p₀ 0 0 q₁ e).coeff 1 = -y*(k+x*q₁)*(m+y*p₀)-m^2*x := by
  have hp : slopePolynomial l 0 j k m x y p₀ 0 0 q₁ e = C (-y*(k+x*q₁)*(m+y*p₀)-m^2*x)*X+ C (e*((-x*q₁-k)*(k*y+m*x)+(k*q₁-(x*q₁+k)*p₀)*x*y))*X^3 := by
    simp only [slopePolynomial, map_mul, map_add, map_neg, map_pow, map_sub, map_zero, zero_div]
    ring
  rw [hp]
  simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X]
  norm_num
private def kernelCoordinates (sp sm a b R k m x y : ℝ) : Fin 4 → ℝ :=
  let K := sp*x-sm*y
  ![-(sp*k-sm*m+x*a)/K, -x*R/K, y*R/K, (y*b-(sp*k-sm*m))/K]
private theorem skewKernel_coordinates (sp sm a b R j k m x y z : ℝ) : let c := kernelCoordinates sp sm a b R k m x y; skewKernel (Div443.skewForm (eigenOmega sp sm a b R) (eigenX j k m x y)) z = ![c 0+c 1*z,c 2+c 3*z,1,z] := by
  dsimp only
  ext i
  fin_cases i <;> simp [skewKernel, DoubleJordan.kernelChart, kernelCoordinates, Div443.skewForm, eigenOmega, eigenX, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
private def kernelSlope (l h j k m x y sp sm a b R e : ℝ) : ℝ[X] :=
  let c := kernelCoordinates sp sm a b R k m x y
  slopePolynomial l h j k m x y (c 0) (c 1) (c 2) (c 3) e
private theorem kernelSlope_zero_coeff (l h j k m x y sp sm a b R e : ℝ) (hl : l ≠ 0) (hK : sp*x-sm*y ≠ 0) : (kernelSlope l h j k m x y sp sm a b R e).coeff 0 = -x*y*(x*y*a+sp*(k*y-m*x))*(h*(sp*x-sm*y)-2*l*y*R) / (2*l*(sp*x-sm*y)^2) := by
  dsimp only [kernelSlope]
  rw [slopePolynomial_zero_coeff]
  simp only [kernelCoordinates, Matrix.cons_val_zero, Matrix.cons_val]
  generalize hk : sp*x-sm*y = K at *
  field_simp [hK, hl]
  linear_combination -x*y*m*(h*K-2*l*y*R)*hk
private theorem kernelSlope_one_quadric (l j k m x y sp a b e : ℝ) (hsp : sp ≠ 0) (hxy : x+y ≠ 0) (hQ : quadricValue (eigenX j k m x y) sp (-sp) 0 a b = 0) : (kernelSlope l 0 j k m x y sp (-sp) a b 0 e).coeff 1 = (k*y-m*x)*(k*y+m*x)/(x+y) := by
  unfold quadricValue at hQ
  rw [eigenframe_pfaffian_quadric] at hQ
  simp only [kernelSlope, kernelCoordinates, mul_zero, zero_div, Matrix.cons_val_zero, Matrix.cons_val]
  rw [slopePolynomial_one_coeff]
  rw [show sp*x- -sp*y = sp*(x+y) by ring]
  linear_combination (norm := (field_simp [hsp, hxy]; ring)) (x*y^2/(sp^2*(x+y)^2))*hQ
private theorem chart_kappa (r t : ℝ) : jordanWeightPlus r t*x12 r t-jordanWeightMinus r t*x21 r t = 256*r*t^2*(beta r)^4*(chartN t)^3 := by
  simp only [jordanWeightPlus, jordanWeightMinus, x12, x21]
  ring
private theorem chartSlope_ne_zero_off (r t a b e : ℝ) (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (ht1 : t ≠ 1) (hg : ¬ Gamma r t) (hd : x12 r t*x21 r t*a+jordanWeightPlus r t* (chartJ12 r t*x21 r t-chartJ21 r t*x12 r t) ≠ 0) : kernelSlope (chartLambda r t) (chartU12 r t) (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t) (jordanWeightPlus r t) (jordanWeightMinus r t) a b (jordanR12 r t) e ≠ 0 := by
  have hb := beta_ne_zero r hr hh; have hN := (chartN_pos t).ne'
  have hl := (chart_jordan_parameters_ne_zero r t ht.ne' hb).1
  have hK : jordanWeightPlus r t*x12 r t-jordanWeightMinus r t*x21 r t ≠ 0 := by
    rw [chart_kappa]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hr.ne') (pow_ne_zero _ ht.ne')) (pow_ne_zero _ hb)) (pow_ne_zero _ hN)
  have hx : x12 r t ≠ 0 := by
    have hn : r*chartN t-t ≠ 0 := fun h => hg (sub_eq_zero.mp h)
    simp [x12, ht.ne', hb, hn]
  have hy : x21 r t ≠ 0 := by
    have hn := (add_pos (mul_pos hr (chartN_pos t)) ht).ne'
    simp [x21, ht.ne', hb, hn]
  have hn : t^2-1 ≠ 0 := by intro h; apply ht1; nlinarith
  have hf : chartU12 r t*(jordanWeightPlus r t*x12 r t-jordanWeightMinus r t*x21 r t)- 2*chartLambda r t*x21 r t*jordanR12 r t ≠ 0 := by
    have he : chartU12 r t*(jordanWeightPlus r t*x12 r t-jordanWeightMinus r t*x21 r t)- 2*chartLambda r t*x21 r t*jordanR12 r t = -8*t*(beta r)^3*chartN t*(t^2-1) := by
      rw [chart_kappa]
      simp only [chartU12, chartLambda, x21, jordanR12]
      field_simp
      ring
    rw [he]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (pow_ne_zero _ hb)) hN) hn
  intro hz
  have he := congrArg (fun p : ℝ[X] => p.coeff 0) hz
  rw [kernelSlope_zero_coeff _ _ _ _ _ _ _ _ _ _ _ _ _ hl hK] at he
  have hne := div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hx) hy) hd) hf) (mul_ne_zero (mul_ne_zero (by norm_num : (2 : ℝ) ≠ 0) hl) (pow_ne_zero 2 hK))
  exact hne (by simpa using he)
private theorem chartSlope_ne_zero_gamma (r t a b e : ℝ) (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : Gamma r t) (he : e ≠ 0) : kernelSlope (chartLambda r t) (chartU12 r t) (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t) (jordanWeightPlus r t) (jordanWeightMinus r t) a b (jordanR12 r t) e ≠ 0 := by
  have hb := beta_ne_zero r hr hh
  have hk : chartJ12 r t = -1 := by
    unfold chartJ12
    apply (div_eq_iff (mul_ne_zero hb (chartN_pos t).ne')).mpr
    dsimp only [beta]
    change r*chartN t = t at hg
    linear_combination 8*r*hg
  intro hz
  have hc := congrArg (fun p : ℝ[X] => p.coeff 3) hz
  dsimp only [kernelSlope] at hc
  rw [gamma_x12_zero r t hg, slopePolynomial_gamma_coeff, hk] at hc
  have hy := (gamma_x21_pos r t ht hh hg).ne'
  norm_num at hc
  exact hc.elim he hy
private theorem chartSlope_ne_zero_one (r a b e : ℝ) (hr : 0 < r) (hh : r ≠ 1/2) (hQ : quadricValue (eigenX (chartJ11 r 1) (chartJ12 r 1) (chartJ21 r 1) (x12 r 1) (x21 r 1)) (jordanWeightPlus r 1) (jordanWeightMinus r 1) (jordanR12 r 1) a b = 0) : kernelSlope (chartLambda r 1) (chartU12 r 1) (chartJ11 r 1) (chartJ12 r 1) (chartJ21 r 1) (x12 r 1) (x21 r 1) (jordanWeightPlus r 1) (jordanWeightMinus r 1) a b (jordanR12 r 1) e ≠ 0 := by
  have hb := beta_ne_zero r hr hh
  have hsp : jordanWeightPlus r 1 ≠ 0 := by simp [jordanWeightPlus, chartN, hb]
  have hsm : jordanWeightMinus r 1 = -jordanWeightPlus r 1 := by
    simp only [jordanWeightPlus, jordanWeightMinus]; ring
  have hR : jordanR12 r 1 = 0 := by norm_num [jordanR12]
  have hu : chartU12 r 1 = 0 := by norm_num [chartU12]
  have hsum : x12 r 1+x21 r 1 = -128*r*beta r := by
    simp only [x12, x21, chartN]; ring
  have hs : x12 r 1+x21 r 1 ≠ 0 := by
    rw [hsum]; exact mul_ne_zero (mul_ne_zero (by norm_num) hr.ne') hb
  have hv : (chartJ12 r 1*x21 r 1-chartJ21 r 1*x12 r 1)* (chartJ12 r 1*x21 r 1+chartJ21 r 1*x12 r 1)/(x12 r 1+x21 r 1) = 64*beta r := by
    rw [hsum]
    simp only [chartJ12, chartJ21, x12, x21, chartN]
    field_simp [hb, hr.ne']
    unfold beta
    ring
  rw [hsm, hR] at hQ
  rw [hu, hsm, hR]
  intro hz
  have hc := congrArg (fun p : ℝ[X] => p.coeff 1) hz
  rw [kernelSlope_one_quadric _ _ _ _ _ _ _ _ _ _ hsp hs hQ, hv] at hc
  exact (mul_ne_zero (by norm_num : (64 : ℝ) ≠ 0) hb) (by simpa using hc)
set_option maxHeartbeats 800000 in
/-- One nonzero kernel coordinate simultaneously supplies both H6 directions. -/
public theorem exists_z_H6 (r t a b : ℝ) (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) : let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t); let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t); let sp := jordanWeightPlus r t; let sm := jordanWeightMinus r t; let R := jordanR12 r t; quadricValue A sp sm R a b = 0 → quadricA11 A sp sm R*a+quadricA2 A sp sm R ≠ 0 → ∃ z : ℝ, z ≠ 0 ∧ ∀ q : ℝ[X], q = 1 ∨ q = X → let v := skewKernel (Div443.skewForm (eigenOmega sp sm a b R) A) z; let B := DoubleJordan.interpolationResidual M A v; let L := DoubleJordan.nilpotentPart M ((chartLambda r t)^2)*aeval M q; ∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0 := by
  intro M A sp sm R hQ hd
  have hne (e : ℝ) (he : e ≠ 0) : kernelSlope (chartLambda r t) (chartU12 r t) (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t) sp sm a b R e ≠ 0 := by
    by_cases hg : Gamma r t
    · exact chartSlope_ne_zero_gamma r t a b e hr ht hh hg he
    by_cases ht1 : t = 1
    · subst t; exact chartSlope_ne_zero_one r a b e hr hh hQ
    apply chartSlope_ne_zero_off r t a b e hr ht hh ht1 hg
    rw [quadricA11_eq, quadricA2_eigenX] at hd
    simpa [A, eigenX] using hd
  obtain ⟨hl, hu⟩ := chart_jordan_parameters_ne_zero r t ht.ne' (beta_ne_zero r hr hh)
  let c := kernelCoordinates sp sm a b R (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
  obtain ⟨z, hz, h6⟩ := exists_z_of_slopePolynomials (chartLambda r t) (chartU11 r t) (chartU12 r t) (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t) (c 0) (c 1) (c 2) (c 3) hl hu (hne 1 (by norm_num)) (hne (-1) (by norm_num))
  refine ⟨z, hz, ?_⟩
  intro q hq
  dsimp only
  rw [skewKernel_coordinates]
  exact h6 q hq
/-- The original chart closes away from Gamma. -/
public theorem er2_chart_hasRankLe_eight_off_gamma (branch : Bool) (r t : ℝ) (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : ¬ Gamma r t) : HasRankLe (er2Tensor branch r (beta r*(t^2-1)/(8*t))) 8 := by
  obtain ⟨n, hd, hQ, hp⟩ := exists_er2_polarized_parameter branch r t hr ht hh
  obtain ⟨z, hz, h6⟩ := exists_z_H6 r t n _ hr ht hh hQ hd
  exact er2_chart_hasRankLe_eight_of_H6 branch r t n _ z hr ht hh hg hz hQ hp h6
/-- Exact secular values at the two double eigenvalues. -/
private theorem theorem_eigenM_secular_endpoints (lam u11 u12 sp sm a b R : ℝ) (v : Fin 4 → ℝ) : let M := eigenM lam u11 u12; let Om := eigenOmega sp sm a b R; (Div443.secularPolynomial M v (Om *ᵥ v)).eval lam = 4*lam^2*u11*sp*(v 2)^2 ∧ (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-lam) = -4*lam^2*u11*sm*(v 3)^2 := by
  constructor <;> simp [Div443.eval_secularPolynomial, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove, Matrix.scalar_apply, Matrix.diagonal_apply, eigenM, eigenOmega] <;> ring
/-- H4 holds for every cyclic vector in the free-diagonal chart. -/
private theorem theorem_chart_secular_endpoints_neg (r t a b : ℝ) (v : Fin 4 → ℝ) (ht : t ≠ 0) (hb : beta r ≠ 0) (hv2 : v 2 ≠ 0) (hv3 : v 3 ≠ 0) : let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t); let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) a b (jordanR12 r t); (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt ((chartLambda r t)^2)) < 0 ∧ (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt ((chartLambda r t)^2)) < 0 := by
  dsimp only
  obtain ⟨hp, hm⟩ := theorem_eigenM_secular_endpoints (chartLambda r t) (chartU11 r t) (chartU12 r t) (jordanWeightPlus r t) (jordanWeightMinus r t) a b (jordanR12 r t) v
  have hl : chartLambda r t ≠ 0 :=
    div_ne_zero (mul_ne_zero hb (chartN_pos t).ne') (mul_ne_zero (by norm_num) ht)
  obtain ⟨hsp, hsm⟩ := chart_jordan_sign_neg r t ht hb
  have hplus : 4*(chartLambda r t)^2*chartU11 r t*jordanWeightPlus r t*(v 2)^2 < 0 := by
    have hh := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0 : ℝ) < 4) (sq_pos_of_ne_zero hl)) hsp
    convert mul_neg_of_neg_of_pos hh (sq_pos_of_ne_zero hv2) using 1; ring
  have hminus : -4*(chartLambda r t)^2*chartU11 r t*jordanWeightMinus r t*(v 3)^2 < 0 := by
    have hh := mul_neg_of_pos_of_neg (mul_pos (by norm_num : (0 : ℝ) < 4) (sq_pos_of_ne_zero hl)) hsm
    convert mul_neg_of_neg_of_pos hh (sq_pos_of_ne_zero hv3) using 1; ring
  rw [Real.sqrt_sq_eq_abs]
  rcases le_total 0 (chartLambda r t) with h | h
  · rw [abs_of_nonneg h, hp, hm]
    exact ⟨hminus, hplus⟩
  · rw [abs_of_nonpos h, neg_neg, hp, hm]
    exact ⟨hplus, hminus⟩
/-- Moving the third slice inside its pencil closes Gamma. -/
public theorem er2_chart_hasRankLe_eight_on_gamma (br : Bool) (r t : ℝ) (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : Gamma r t) : HasRankLe (er2Tensor br r (beta r*(t^2-1)/(8*t))) 8 := by
  let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
  let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
  let D := er2EigenZ br r t
  let sp := jordanWeightPlus r t
  let sm := jordanWeightMinus r t
  let R := jordanR12 r t
  let N := DoubleJordan.nilpotentPart M ((chartLambda r t)^2)
  have hb := beta_ne_zero r hr hh
  obtain ⟨n, hpath⟩ := gamma_actual_polarized_path br r t hr ht hh hg
  let rho := fun s : ℝ => rationalRho (A+s • D) sp sm R n
  have hd := gamma_actual_denominator r t n hr ht hh hg
  have hQ := rationalRho_solves A sp sm R n hd
  obtain ⟨z, hz, h6⟩ := exists_z_H6 r t n _ hr ht hh hQ hd
  let Om := fun s : ℝ => eigenOmega sp sm n (rho s) R
  let K := fun s : ℝ => Div443.skewForm (Om s) (A+s • D)
  let v := fun s : ℝ => skewKernel (K s) z
  have hA : ContinuousAt (fun s : ℝ => A+s • D) 0 := by fun_prop
  have hrho : ContinuousAt rho 0 := rationalRho_continuousAt _ hA sp sm R n (by simpa using hd)
  have hOm : ContinuousAt Om 0 := by dsimp [Om]; unfold eigenOmega; fun_prop
  have hK : ContinuousAt K 0 := by dsimp [K, Div443.skewForm]; fun_prop
  have hpivot : K 0 0 1 ≠ 0 := by
    simpa [K, Om, rho] using (chart_skew_pivot_pos r t n (rho 0) hr ht hh).ne'
  have hentry (i j : Fin 4) : ContinuousAt (fun s => K s i j) 0 :=
    (continuous_apply j).continuousAt.comp ((continuous_apply i).continuousAt.comp hK)
  have hv : ContinuousAt v 0 := by
    have h12 := hentry 1 2; have h13 := hentry 1 3; have h02 := hentry 0 2; have h03 := hentry 0 3; have h01 := hentry 0 1
    unfold v skewKernel DoubleJordan.kernelChart
    fun_prop (disch := exact hpivot)
  have hc : (Div443.realKrylov M (v 0)).det ≠ 0 :=
    chart_skewKernel_cyclic (K 0) r t z ht.ne' hb hz
  have he0 : ∃ a : ℝ, (DoubleJordan.interpolationResidual M (A+(0 : ℝ) • D) (v 0)- a • (N*DoubleJordan.interpolationResidual M (A+(0 : ℝ) • D) (v 0))).adjugate.trace ≠ 0 := by
    simpa [v, K, Om, rho, N] using h6 1 (Or.inl rfl)
  have hH6 := eventually_interpolationResidual_H6 M N _ v hA hv hc he0
  have hH5 := gamma_interpolationResidual_H5 br r t hr ht hh hg
  have hpcont := hentry 0 1
  have hdata := (hpath.and (hH5.and (hH6.and (hpcont.eventually_ne hpivot)))).filter_mono (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
  obtain ⟨eps, ⟨hpath, h5, he, hpiv⟩, heps⟩ := (hdata.and self_mem_nhdsWithin).exists
  have hpf : Div443.pfaffian (K eps) = 0 := hpath.1
  have hker : K eps *ᵥ v eps = 0 := skewKernel_apply (K eps) z (Div443.skewForm_transpose _ _ (eigenOmega_symmetric _ _ _ _ _)) hpiv hpf
  have hpol : Div443.pfaffian (K eps+(Om eps*D-D.transpose*Om eps))- Div443.pfaffian (K eps)-Div443.pfaffian (Om eps*D-D.transpose*Om eps) ≠ 0 := by
    have hp := hpath.2.1
    have hsum : Om eps*((A+eps • D)+D)-((A+eps • D)+D).transpose*Om eps = K eps+(Om eps*D-D.transpose*Om eps) := by
      simp only [K, Div443.skewForm, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]
      abel
    change Div443.pfaffian (Om eps*((A+eps • D)+D)-((A+eps • D)+D).transpose*Om eps)- Div443.pfaffian (K eps)-Div443.pfaffian (Om eps*D-D.transpose*Om eps) ≠ 0 at hp
    rwa [hsum] at hp
  obtain ⟨hm, hp⟩ := theorem_chart_secular_endpoints_neg r t n (rho eps) (v eps) ht.ne' hb (by simp [v, skewKernel, DoubleJordan.kernelChart]) (by simpa [v, skewKernel, DoubleJordan.kernelChart] using hz)
  obtain ⟨hcoeff, hgap⟩ := h5 heps (v eps)
  have hRank := DoubleJordan.doubleJordan_absorption_hasRankLe_eight M (A+eps • D) D (Om eps) (v eps) ((chartLambda r t)^2) 1 (eigenOmega_symmetric _ _ _ _ _) (chart_omega_det_ne_zero r t n (rho eps) ht.ne' hb) (chart_omega_symmetrizes r t n (rho eps) ht.ne' hb) (sq_pos_of_ne_zero (chart_jordan_parameters_ne_zero r t ht.ne' hb).1) (eigenM_charpoly _ _ _) ⟨0, 1, by decide, hpiv⟩ hpf hker hpol (chart_skewKernel_cyclic (K eps) r t z ht.ne' hb hz) hm hp (by simpa only [map_one, Matrix.mul_one] using hcoeff) (by simpa only [map_one, Matrix.mul_one] using hgap) (by simpa only [map_one, Matrix.mul_one] using he)
  apply (er2Tensor_hasRankLe_iff_eigenframe br r t hr ht hh 8).mpr
  let T : Matrix (Fin 4) (Fin 4) ℝ := !![1,0,0,0; 0,0,1,-eps; 0,1,0,0; 0,0,0,1]
  convert hasRankLe_slice_map T hRank using 1
  ext i j k
  fin_cases i <;> simp [T, Fin.sum_univ_four] <;> ring
/-- Branch II has real rank at most eight throughout the stated parameter range. -/
public theorem er2_branchII_all_hasRankLe_eight (r w : ℝ) (hr : 0 < r) (hrhalf : r ≠ 1 / 2) : HasRankLe (er2Tensor false r w) 8 := by
  obtain ⟨t, ht, hw⟩ := exists_positive_chart_parameter r w hr hrhalf
  rw [hw]
  by_cases hg : Gamma r t
  · exact er2_chart_hasRankLe_eight_on_gamma false r t hr ht hrhalf hg
  · exact er2_chart_hasRankLe_eight_off_gamma false r t hr ht hrhalf hg
/-- Branch III has real rank at most eight throughout the stated parameter range. -/
public theorem er2_branchIII_all_hasRankLe_eight (r w : ℝ) (hr : 0 < r) (hrhalf : r ≠ 1 / 2) : HasRankLe (er2Tensor true r w) 8 := by
  obtain ⟨t, ht, hw⟩ := exists_positive_chart_parameter r w hr hrhalf
  rw [hw]
  by_cases hg : Gamma r t
  · exact er2_chart_hasRankLe_eight_on_gamma true r t hr ht hrhalf hg
  · exact er2_chart_hasRankLe_eight_off_gamma true r t hr ht hrhalf hg
end Maxrank444.Real.ER2
