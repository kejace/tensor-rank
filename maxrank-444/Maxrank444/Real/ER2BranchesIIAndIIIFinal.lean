module

public import Maxrank444.Real.ER2BranchesIIAndIIISealed
import Maxrank444.Real.DoubleJordanTheoremT

/-!
Actual eigenframe polarization for the two ER2 branches.
The parameter range is r > 0 and r ≠ 1/2.
The residual H5–H6 exclusions and unconditional rank bounds remain open.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2
open Matrix Polynomial Filter
open scoped Topology

set_option maxHeartbeats 8000000
set_option backward.isDefEq.respectTransparency false

/-- The common upper-right block of the actual conjugated fourth slice. -/
public def chartZUpper (r t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![(4*r^2+1)*(t^2-1)/(32*t^2*(beta r)^2*chartN t),
      -(2*r-t)*(2*r*t-1)/(16*t^2*(beta r)^2*chartN t);
      -(2*r+t)*(2*r*t+1)/(16*t^2*(beta r)^2*chartN t),
      -(4*r^2+1)*(t^2-1)/(32*t^2*(beta r)^2*chartN t)]

/-- The two diagonal blocks, in their Branch II order. -/
public def chartZLeft (r t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-r*(t^2-1)*(8*r*t-chartN t)/(2*t*chartN t),
      -((4*r^2+1)*(chartN t)^2-64*r^2*t^2+8*r*t*chartN t)/(8*t*chartN t);
      -((4*r^2+1)*(chartN t)^2-64*r^2*t^2-8*r*t*chartN t)/(8*t*chartN t),
      r*(t^2-1)*(8*r*t+chartN t)/(2*t*chartN t)]

public def chartZRight (r t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-r*(t^2-1)/(2*t), -((4*r^2+1)*chartN t-8*r*t)/(8*t);
      -((4*r^2+1)*chartN t+8*r*t)/(8*t), -r*(t^2-1)/(2*t)]

public def chartZ21 (r t : ℝ) : ℝ :=
  4*r*(beta r)^2*(4*r*t*chartN t-(t^4-6*t^2+1))

/-- Expanded fourth slice, including both diagonal blocks. -/
public def chartZ (b : Bool) (r t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let V := chartZLeft r t
  let W := chartZRight r t
  let L := if b then !![-W 0 0,W 0 1; W 1 0,-W 1 1] else V
  let R := if b then !![-V 1 1,V 0 1; V 1 0,-V 0 0] else W
  let U := chartZUpper r t
  !![L 0 0,L 0 1,U 0 0,U 0 1;
     L 1 0,L 1 1,U 1 0,U 1 1;
     0,z12 r t,R 0 0,R 0 1;
     chartZ21 r t,0,R 1 0,R 1 1]

/-- The fourth slice intertwines with the polynomial frame. -/
public theorem er2Frame_intertwines_Z (b : Bool) (r t : ℝ)
    (ht : t ≠ 0) (hb : beta r ≠ 0) :
    er2Z b r (beta r*(t^2-1)/(8*t))*er2Frame b r t =
      er2Frame b r t*chartZ b r t := by
  have hN := (chartN_pos t).ne'
  cases b <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [er2Frame, DoubleJordan.nilpotentPart, er2M, er2Z, chartZ,
      chartZLeft, chartZRight, chartZUpper, chartZ21, z12, chartLambda,
      Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply, pow_two] <;>
    field_simp <;> simp only [beta, chartN] <;> ring

/-- Identification with the inverse-based definition of the actual slice. -/
public theorem er2EigenZ_eq_chartZ (b : Bool) (r t : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) :
    er2EigenZ b r t = chartZ b r t := by
  have hi := Matrix.nonsing_inv_mul (er2Frame b r t)
    (isUnit_iff_ne_zero.mpr (er2Frame_det_ne_zero b r t hr ht hh))
  unfold er2EigenZ
  rw [Matrix.mul_assoc, er2Frame_intertwines_Z b r t ht.ne' (beta_ne_zero r hr hh),
    ← Matrix.mul_assoc, hi, Matrix.one_mul]

/-- Mixed coefficients in the polarization convention of Theorem T. -/
public def mixedA11 (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  quadricA11 (A+D) sp sm R-quadricA11 A sp sm R-quadricA11 D sp sm R
public def mixedA1 (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  quadricA1 (A+D) sp sm R-quadricA1 A sp sm R-quadricA1 D sp sm R
public def mixedA2 (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  quadricA2 (A+D) sp sm R-quadricA2 A sp sm R-quadricA2 D sp sm R
public def mixedA0 (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  quadricA0 (A+D) sp sm R-quadricA0 A sp sm R-quadricA0 D sp sm R

public def polarLeading (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  mixedA1 A D sp sm R*quadricA11 A sp sm R-
    mixedA11 A D sp sm R*quadricA1 A sp sm R
public def polarMiddle (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  mixedA1 A D sp sm R*quadricA2 A sp sm R+
    mixedA0 A D sp sm R*quadricA11 A sp sm R-
    mixedA11 A D sp sm R*quadricA0 A sp sm R-
    mixedA2 A D sp sm R*quadricA1 A sp sm R
public def polarConstant (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ) : ℝ :=
  mixedA0 A D sp sm R*quadricA2 A sp sm R-
    mixedA2 A D sp sm R*quadricA0 A sp sm R

/-- Polarization on the rational quadric, with its exact denominator. -/
public theorem actual_polarization_numerator (A D : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R y : ℝ) (hd : quadricA11 A sp sm R*y+quadricA2 A sp sm R ≠ 0) :
    polarizationValue A D sp sm R y (rationalRho A sp sm R y)*
      (quadricA11 A sp sm R*y+quadricA2 A sp sm R) =
      polarLeading A D sp sm R*y^2+polarMiddle A D sp sm R*y+
        polarConstant A D sp sm R := by
  rw [polarizationValue_bilinear]
  exact polarization_rational_numerator _ _ _ _ _ _ _ _ y hd

/-- Only four entries of the fourth slice enter the leading coefficient. -/
public theorem polarLeading_eigenX (j k l x y sp sm R : ℝ)
    (D : Matrix (Fin 4) (Fin 4) ℝ) :
    polarLeading (eigenX j k l x y) D sp sm R =
      sm*(D 1 0*x^2*y+D 2 1*k*y^2-D 2 3*x*y^2-D 3 0*l*x^2) := by
  simp [polarLeading, mixedA1, mixedA11, quadricA11_eq,
    quadricA1, quadricA0, quadricValue, Div443.pfaffian, Div443.skewForm,
    eigenOmega, eigenX, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  ring

/-- The actual leading coefficient is the sealed sum of two squares. -/
public theorem chart_polarLeading (b : Bool) (r t : ℝ)
    (ht : t ≠ 0) (hb : beta r ≠ 0) :
    polarLeading (eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t)
      (x12 r t) (x21 r t)) (chartZ b r t)
      (jordanWeightPlus r t) (jordanWeightMinus r t) (jordanR12 r t) =
        eigenFramePfaffianLeading b r t := by
  have hN := (chartN_pos t).ne'
  rw [polarLeading_eigenX]
  cases b <;>
    simp [chartZ, chartZLeft, chartZRight, chartZ21, chartJ12, chartJ21,
      x12, x21, z12, jordanWeightMinus, eigenFramePfaffianLeading,
      transversalityS] <;> field_simp <;> simp only [chartN] <;> ring


/-- A nonzero leading coefficient produces a genuine polarized chart point. -/
public theorem exists_actual_polarized_parameter
    (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R : ℝ)
    (ha : quadricA11 A sp sm R ≠ 0 ∨ quadricA2 A sp sm R ≠ 0)
    (hp : polarLeading A D sp sm R ≠ 0) :
    ∃ n : ℕ, quadricA11 A sp sm R*(n : ℝ)+quadricA2 A sp sm R ≠ 0 ∧
      polarizationValue A D sp sm R n (rationalRho A sp sm R n) ≠ 0 := by
  obtain ⟨n, hd, hn⟩ := exists_nat_quadric_parameter _ _ _ _ _ ha hp
  refine ⟨n, hd, ?_⟩
  intro hz
  have he := actual_polarization_numerator A D sp sm R n hd
  rw [hz, zero_mul] at he
  exact hn he.symm

/-- Actual nonzero polarization for both branches, including Gamma. -/
public theorem exists_er2_polarized_parameter (b : Bool) (r t : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) :
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    let D := er2EigenZ b r t
    let sp := jordanWeightPlus r t
    let sm := jordanWeightMinus r t
    let R := jordanR12 r t
    ∃ n : ℕ, quadricA11 A sp sm R*(n : ℝ)+quadricA2 A sp sm R ≠ 0 ∧
      quadricValue A sp sm R n (rationalRho A sp sm R n) = 0 ∧
      polarizationValue A D sp sm R n (rationalRho A sp sm R n) ≠ 0 := by
  dsimp only
  have hb := beta_ne_zero r hr hh
  have ha := branch_quadric_denominator_nontrivial r t hr ht hh
  rw [← chart_quadricA11 r t, ← chart_quadricA2 r t ht.ne' hb] at ha
  have hp := (eigenFramePfaffianLeading_pos b r t hr hh ht).ne'
  rw [← chart_polarLeading b r t ht.ne' hb, ← er2EigenZ_eq_chartZ b r t hr ht hh] at hp
  obtain ⟨n, hd, hn⟩ := exists_actual_polarized_parameter _ _ _ _ _ ha hp
  exact ⟨n, hd, rationalRho_solves _ _ _ _ _ hd, hn⟩

/-- Polarization is continuous in the slice and both free form entries. -/
public theorem polarizationValue_continuous (D : Matrix (Fin 4) (Fin 4) ℝ)
    (sp sm R y : ℝ) :
    Continuous (fun p : Matrix (Fin 4) (Fin 4) ℝ × ℝ =>
      polarizationValue p.1 D sp sm R y p.2) := by
  simp only [polarizationValue, quadricValue, Div443.pfaffian,
    Div443.skewForm, eigenOmega, Matrix.sub_apply, Matrix.add_apply,
    Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four]
  fun_prop

/-- Nonzero polarization persists on the rational pencil path. -/
public theorem eventually_rational_polarization_ne_zero
    (A D : Matrix (Fin 4) (Fin 4) ℝ) (sp sm R y : ℝ)
    (hd : quadricA11 A sp sm R*y+quadricA2 A sp sm R ≠ 0)
    (hp : polarizationValue A D sp sm R y (rationalRho A sp sm R y) ≠ 0) :
    ∀ᶠ s in 𝓝 (0 : ℝ),
      polarizationValue (A+s • D) D sp sm R y
        (rationalRho (A+s • D) sp sm R y) ≠ 0 := by
  have hA : ContinuousAt (fun s : ℝ => A+s • D) 0 := by fun_prop
  have hd' : quadricA11 (A+(0 : ℝ) • D) sp sm R*y+
      quadricA2 (A+(0 : ℝ) • D) sp sm R ≠ 0 := by simpa using hd
  have hc := rationalRho_continuousAt _ hA sp sm R y hd'
  have hf := (polarizationValue_continuous D sp sm R y).continuousAt.comp
    (hA.prodMk hc)
  apply hf.eventually_ne
  simpa using hp

/-- On Gamma the actual Pfaffian, polarization, and H5 sign hold together. -/
public theorem gamma_actual_polarized_path (b : Bool) (r t : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) (hg : Gamma r t) :
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    let D := er2EigenZ b r t
    let sp := jordanWeightPlus r t
    let sm := jordanWeightMinus r t
    let R := jordanR12 r t
    ∃ n : ℕ, ∀ᶠ s in 𝓝 (0 : ℝ),
      quadricValue (A+s • D) sp sm R n (rationalRho (A+s • D) sp sm R n) = 0 ∧
      polarizationValue (A+s • D) D sp sm R n
        (rationalRho (A+s • D) sp sm R n) ≠ 0 ∧
      (0 < s → 0 < (x12 r t+s*z12 r t)*(x21 r t+s*chartZ21 r t)) := by
  dsimp only
  obtain ⟨n, hd, _, hp⟩ := exists_er2_polarized_parameter b r t hr ht hh
  refine ⟨n, ?_⟩
  filter_upwards [gamma_rational_path_and_H5 _ (er2EigenZ b r t) r t
    (jordanWeightPlus r t) (jordanWeightMinus r t) (jordanR12 r t) n
    (chartZ21 r t) hr ht hh hg hd,
    eventually_rational_polarization_ne_zero _ _ _ _ _ _ hd hp] with s hs hn
  exact ⟨hs.1, hn, hs.2⟩

/-- The pivot controlling the rank-two skew form. -/
public theorem chart_skew_pivot (r t u v : ℝ) :
    let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) u v
      (jordanR12 r t)
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    (Div443.skewForm Om A) 0 1 = 256*r*t^2*(beta r)^4*(chartN t)^3 := by
  simp [Div443.skewForm, eigenOmega, eigenX, Matrix.mul_apply, Fin.sum_univ_four,
    jordanWeightPlus, jordanWeightMinus, x12, x21]
  ring

public theorem chart_skew_pivot_pos (r t u v : ℝ)
    (hr : 0 < r) (ht : 0 < t) (hh : r ≠ 1/2) :
    let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) u v
      (jordanR12 r t)
    let A := eigenX (chartJ11 r t) (chartJ12 r t) (chartJ21 r t) (x12 r t) (x21 r t)
    0 < (Div443.skewForm Om A) 0 1 := by
  dsimp only
  rw [chart_skew_pivot]
  have hb := beta_ne_zero r hr hh
  have hb4 : 0 < (beta r)^4 := by
    simpa only [← pow_mul] using sq_pos_of_ne_zero (pow_ne_zero 2 hb)
  exact mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hr) (sq_pos_of_pos ht))
    hb4)
      (pow_pos (chartN_pos t) _)

/-- Kernel vector with prescribed last two coordinates, for any skew form. -/
public def skewKernel (K : Matrix (Fin 4) (Fin 4) ℝ) (z : ℝ) : Fin 4 → ℝ :=
  DoubleJordan.kernelChart (K 0 1) (K 0 2) (K 0 3) (K 1 2) (K 1 3) 1 z

public theorem skewKernel_apply (K : Matrix (Fin 4) (Fin 4) ℝ) (z : ℝ)
    (hs : K.transpose = -K) (hp : K 0 1 ≠ 0) (hz : Div443.pfaffian K = 0) :
    K *ᵥ skewKernel K z = 0 := by
  have h (i j) : K j i = -K i j := congrFun (congrFun hs i) j
  have he : K = DoubleJordan.skewCoordinates (K 0 1) (K 0 2) (K 0 3)
      (K 1 2) (K 1 3) (K 2 3) := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [DoubleJordan.skewCoordinates] <;>
      linarith [h 0 0, h 1 1, h 2 2, h 3 3, h 0 1, h 0 2, h 0 3, h 1 2, h 1 3, h 2 3]
  have hk := DoubleJordan.kernelChart_apply (K 0 1) (K 0 2) (K 0 3)
    (K 1 2) (K 1 3) (K 2 3) 1 z hp (by simpa [Div443.pfaffian] using hz)
  change K *ᵥ DoubleJordan.kernelChart _ _ _ _ _ 1 z = 0
  conv_lhs => lhs; rw [he]
  exact hk

/-- Every nonzero last coordinate gives a cyclic kernel vector. -/
public theorem chart_skewKernel_cyclic (K : Matrix (Fin 4) (Fin 4) ℝ)
    (r t z : ℝ) (ht : t ≠ 0) (hb : beta r ≠ 0) (hz : z ≠ 0) :
    (Div443.realKrylov (eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t))
      (skewKernel K z)).det ≠ 0 := by
  rw [eigenM_krylov_det]
  have hN := (chartN_pos t).ne'
  have hl : chartLambda r t ≠ 0 := by
    exact div_ne_zero (mul_ne_zero hb hN) (mul_ne_zero (by norm_num) ht)
  have hu : chartU11 r t ≠ 0 := by
    exact one_div_ne_zero (mul_ne_zero (mul_ne_zero
      (mul_ne_zero (by norm_num) ht) hb) hN)
  simpa [skewKernel, DoubleJordan.kernelChart] using
    mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero
      (by norm_num : (16 : ℝ) ≠ 0) (pow_ne_zero 4 hl)) (pow_ne_zero 2 hu))
        (by norm_num : (1 : ℝ)^2 ≠ 0)) (pow_ne_zero 2 hz)

/-- Exact secular values at the two double eigenvalues. -/
private theorem eigenM_secular_endpoints (lam u11 u12 sp sm a b R : ℝ)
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
private theorem chart_secular_endpoints_neg (r t a b : ℝ) (v : Fin 4 → ℝ)
    (ht : t ≠ 0) (hb : beta r ≠ 0) (hv2 : v 2 ≠ 0) (hv3 : v 3 ≠ 0) :
    let M := eigenM (chartLambda r t) (chartU11 r t) (chartU12 r t)
    let Om := eigenOmega (jordanWeightPlus r t) (jordanWeightMinus r t) a b
      (jordanR12 r t)
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt ((chartLambda r t)^2)) < 0 ∧
    (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt ((chartLambda r t)^2)) < 0 := by
  dsimp only
  obtain ⟨hp, hm⟩ := eigenM_secular_endpoints (chartLambda r t) (chartU11 r t)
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

end Maxrank444.Real.ER2
