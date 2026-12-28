module

public import Maxrank444.Real.SingularPlaneTheorem
public import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.Tactic

/-!
# Everywhere repeated extensions: the invariant plane and both alpha charts

The phase parameters are real Cartesian coordinates: `4*a^2+4*b^2=1`
and `c^2+d^2=1`. The remaining parameters `B,R,m` are unrestricted.
The coefficient vectors below are the perpendiculars of the direction
vectors in Audit 66, section 2.8. Directions describe the hyperplane by
membership in a line; perpendiculars describe it by a vanishing dot product.
Their squared Euclidean lengths are expressed as dot products. The default
norm on a function type would instead be the supremum norm.

The requested implication "rho = 1 and signature (3,1) forces alpha" is
false: R42 section 5 and Audit 66 section 2.7 explicitly retain gamma.
The final certificates give a gamma example with zero diagonal D blocks,
nonzero lower-left image of dimension one, and Lorentzian norm form.
No exhaustion claim is made from the normal-form equations alone.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open scoped BigOperators

set_option maxHeartbeats 4000000
set_option maxRecDepth 10000

/-- The fixed defective generator `[[J,I],[0,J]]`. -/
def erDefectiveX : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0]

/-- The common Y generator of alpha and gamma, in Cartesian coordinates. -/
def erAlphaY (a b B R : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a,-b,b+2*B*a+R,2*B*b+B;
    b,a,-2*B*b+B,b+2*B*a-R;
    1,0,-a+4*b*a,b+4*b^2;
    0,-1,-b+4*b^2,-a-4*b*a]

/-- `sin(2 phi + theta)`, written polynomially on the phase circles. -/
def erAlphaSine (a b c d : ℝ) : ℝ :=
  8*a*b*c+(4*a^2-4*b^2)*d

/-- The fourth generator in the full five-parameter alpha family. -/
def erAlphaD (a b c d m : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let s := erAlphaSine a b c d
  let k := 2*a*(2*a*c-2*b*d)
  let mr := 2*a*m-2*b*s
  let mi := -2*b*m-2*a*s
  !![c,d,mr,-mi+m+k; d,-c,mi+m+k,mr;
    0,0,-c,d; 0,0,d,c]

/-- R42/R52 family alpha, including every discriminant stratum. -/
def erAlphaTensor (a b c d B R m : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, erDefectiveX, erAlphaY a b B R, erAlphaD a b c d m]

private def swapBlocks : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,1,0; 0,0,0,1; 1,0,0,0; 0,1,0,0]

/-- A common invariant coordinate two-plane closes unconditionally. -/
public theorem er_rho0_invariantTwoPlane_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → j.val < 2 → T k i j = 0) :
    HasRankLe T 8 := by
  have h := zeroCorner_444_hasRankLe_eight (fun k => T k * swapBlocks) (by
    intro k i j hi hj
    fin_cases i <;> fin_cases j <;>
      simp_all [swapBlocks, Matrix.mul_apply, Fin.sum_univ_four])
  convert hasRankLe_mul_right swapBlocks h using 1
  ext k i j
  fin_cases i <;> fin_cases j <;>
    simp [swapBlocks, Matrix.mul_apply, Fin.sum_univ_four]

/-- The defining functional perpendicular to chart a's direction. -/
def erAlphaChartA (a b : ℝ) : Fin 4 → ℝ := ![0,0,1-2*b,2*a]

/-- The defining functional perpendicular to chart b's direction. -/
def erAlphaChartB (a b : ℝ) : Fin 4 → ℝ := ![0,0,2*a,1+2*b]

/-- Squared Euclidean length, rather than the function space supremum norm. -/
def erChartNormSq (u : Fin 4 → ℝ) : ℝ := u ⬝ᵥ u

/-- Exact global two-chart identity. -/
public theorem er_alpha_two_chart_norm_sq (a b : ℝ)
    (he : 4*a^2+4*b^2=1) :
    erChartNormSq (erAlphaChartA a b) + erChartNormSq (erAlphaChartB a b) = 4 := by
  simp [erChartNormSq, erAlphaChartA, erAlphaChartB, dotProduct,
    Fin.sum_univ_four]
  nlinarith

/-- At least one chart is nonzero at every point of the half-radius circle. -/
public theorem er_alpha_two_chart_nonzero (a b : ℝ)
    (he : 4*a^2+4*b^2=1) :
    erAlphaChartA a b ≠ 0 ∨ erAlphaChartB a b ≠ 0 := by
  by_contra! h
  have hn := er_alpha_two_chart_norm_sq a b he
  simp [h.1,h.2,erChartNormSq] at hn

private def chartVectorA (a b x y z : ℝ) : Fin 4 → ℝ :=
  ![x,y,-2*a*z,(1-2*b)*z]

private def chartVectorB (a b x y z : ℝ) : Fin 4 → ℝ :=
  ![x,y,-(1+2*b)*z,2*a*z]

/-! The following explicit polynomial quotients certify the two plane
restrictions. They require only the half-radius equation; the delta circle
is unnecessary for this determinant vanishing identity. -/

private def quotientA (a b c d B R m x y z : ℝ) : ℝ :=
  (m*x*z^3)
    + (m*x^2*z^2)
    + (m*y^2*z^2)
    + (-B*d*z^4)
    + (-R*m*z^4)
    + (-32*b^5*m*z^4)
    + (-8*b^2*m*z^4)
    + (2*b*m*z^4)
    + (32*b^4*m*z^4)
    + (-256*a^2*b^5*c*z^4)
    + (-256*a^4*b^3*c*z^4)
    + (-128*a*b^5*d*z^4)
    + (-128*a^5*b^2*d*z^4)
    + (-96*B*b^5*d*z^4)
    + (-96*a^2*b^3*c*z^4)
    + (-64*B*a^6*d*z^4)
    + (-64*b^5*d*y*z^3)
    + (-64*a^3*b^2*d*z^4)
    + (-32*R*a^5*d*z^4)
    + (-32*a^4*b*c*z^4)
    + (-32*a^2*b^3*m*z^4)
    + (-16*B*a^4*d*z^4)
    + (-16*a^4*c*x*z^3)
    + (-16*a^3*c*y*z^3)
    + (-16*a^2*b^2*c*z^4)
    + (-12*B*b^2*d*z^4)
    + (-12*R*b^2*m*z^4)
    + (-8*R*a^3*d*z^4)
    + (-8*a*b^2*d*z^4)
    + (-8*a^2*b*m*z^4)
    + (-8*b^2*d*y*z^3)
    + (-8*b^3*m*x*z^3)
    + (-4*B*a*c*z^4)
    + (-4*R*a^2*m*z^4)
    + (-4*a*d*y^2*z^2)
    + (-4*b*c*y^2*z^2)
    + (-4*a^2*c*x*z^3)
    + (-4*a^2*c*x^2*z^2)
    + (-4*a^2*c*y^2*z^2)
    + (-4*a^2*d*y*z^3)
    + (-2*B*d*x*z^3)
    + (-2*a*d*x*z^3)
    + (-2*b*m*x*z^3)
    + (-2*b*m*x^2*z^2)
    + (-2*b*m*y^2*z^2)
    + (2*B*c*y*z^3)
    + (2*b*d*y*z^3)
    + (4*B*a^2*d*z^4)
    + (4*R*a*d*z^4)
    + (6*B*b*d*z^4)
    + (6*R*b*m*z^4)
    + (8*B*a^3*c*z^4)
    + (8*R*b^3*m*z^4)
    + (8*a^2*b*c*z^4)
    + (8*b^2*c*y^2*z^2)
    + (8*a^3*d*x*z^3)
    + (8*b^3*d*y*z^3)
    + (8*a^3*d*x^2*z^2)
    + (8*a^3*d*y^2*z^2)
    + (8*a^3*m*y*z^3)
    + (12*R*a^2*c*z^4)
    + (16*R*a^4*c*z^4)
    + (16*a^3*b*d*z^4)
    + (16*b^4*d*y*z^3)
    + (16*b^4*m*x*z^3)
    + (32*B*a^5*c*z^4)
    + (32*a*b^3*d*z^4)
    + (32*a^5*d*x*z^3)
    + (32*a^2*b^2*m*z^4)
    + (48*B*b^4*d*z^4)
    + (64*B*b^6*d*z^4)
    + (64*a^5*b*d*z^4)
    + (64*b^6*d*y*z^3)
    + (64*a^3*b^3*d*z^4)
    + (128*a*b^6*d*z^4)
    + (192*a^4*b^2*c*z^4)
    + (320*a^2*b^4*c*z^4)
    + (-256*B*a^3*b^3*c*z^4)
    + (-128*B*a*b^5*c*z^4)
    + (-128*B*a^5*b*c*z^4)
    + (-128*a*b^5*c*y*z^3)
    + (-128*a^2*b^4*c*x*z^3)
    + (-128*a^4*b^2*c*x*z^3)
    + (-128*a^3*b^3*c*y*z^3)
    + (-96*B*a*b^3*c*z^4)
    + (-64*B*a^3*b*c*z^4)
    + (-64*B*a^4*b^2*d*z^4)
    + (-64*R*a^4*b*c*z^4)
    + (-64*R*a^2*b^3*c*z^4)
    + (-64*a*b^4*d*x*z^3)
    + (-64*a^5*b*d*x*z^3)
    + (-64*a^2*b^2*c*x*z^3)
    + (-64*a^4*b^2*d*y*z^3)
    + (-48*R*a*b^3*d*z^4)
    + (-48*R*a^2*b*c*z^4)
    + (-40*a*b^2*d*x*z^3)
    + (-32*B*a^2*b^3*d*z^4)
    + (-32*a*b^3*c*y*z^3)
    + (-32*a^3*b^2*d*x*z^3)
    + (-32*a^2*b^2*d*y*z^3)
    + (-20*R*a*b*d*z^4)
    + (-16*a*b^3*m*y*z^3)
    + (-16*a^3*b*m*y*z^3)
    + (-8*B*b*c*y*z^3)
    + (-8*B*a^2*b*d*z^4)
    + (-8*B*b^2*d*x*z^3)
    + (-8*a*b*c*y*z^3)
    + (-8*a*b^2*d*x^2*z^2)
    + (-8*a*b^2*d*y^2*z^2)
    + (-8*a^2*b*m*x*z^3)
    + (-8*b^2*d*x*y*z^2)
    + (-4*B*a*c*x*z^3)
    + (-4*B*a*d*y*z^3)
    + (-4*a*c*x*y*z^2)
    + (4*a*b*d*x^2*z^2)
    + (4*b*d*x*y*z^2)
    + (8*B*b*d*x*z^3)
    + (8*B*b^2*c*y*z^3)
    + (8*R*a^2*b*m*z^4)
    + (8*a*b^2*m*y*z^3)
    + (12*a*b*d*y^2*z^2)
    + (16*B*a*b*c*z^4)
    + (16*R*a^3*b*d*z^4)
    + (16*a*b*d*x*z^3)
    + (16*a*b^2*c*y*z^3)
    + (16*a^3*b*c*y*z^3)
    + (16*a^2*b*c*x^2*z^2)
    + (16*a^2*b*c*y^2*z^2)
    + (16*a^2*b^2*m*x*z^3)
    + (24*a^2*b*d*y*z^3)
    + (32*R*a*b^4*d*z^4)
    + (32*a^2*b*c*x*z^3)
    + (40*R*a*b^2*d*z^4)
    + (48*a*b^3*d*x*z^3)
    + (64*B*a^4*b*d*z^4)
    + (64*B*a^2*b^4*d*z^4)
    + (64*a*b^5*d*x*z^3)
    + (64*a^4*b*d*y*z^3)
    + (80*R*a^2*b^2*c*z^4)
    + (96*a^4*b*c*x*z^3)
    + (96*a^2*b^3*c*x*z^3)
    + (128*a*b^4*c*y*z^3)
    + (128*a^3*b^2*c*y*z^3)
    + (192*B*a*b^4*c*z^4)
    + (224*B*a^3*b^2*c*z^4)
    + (8*B*a*b*c*x*z^3)
    + (8*B*a*b*d*y*z^3)
    + (8*a*b*c*x*y*z^2)

set_option maxHeartbeats 4000000 in
private theorem chartA_det (a b c d B R m x y z : ℝ)
    (he : 4*a^2+4*b^2=1) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erAlphaD a b c d m)
      (chartVectorA a b x y z)).det = 0 := by
  norm_num [mode2Slice, chartVectorA, erDefectiveX, erAlphaY, erAlphaD,
    erAlphaSine, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_three, Matrix.one_apply]
  linear_combination (norm := (simp only [quotientA]; ring_nf))
    quotientA a b c d B R m x y z * he

private def quotientB (a b c d B R m x y z : ℝ) : ℝ :=
  (m*y*z^3)
    + (m*x^2*z^2)
    + (m*y^2*z^2)
    + (-B*d*z^4)
    + (-R*m*z^4)
    + (-8*b^2*m*z^4)
    + (-2*b*m*z^4)
    + (32*b^4*m*z^4)
    + (32*b^5*m*z^4)
    + (-128*a*b^5*d*z^4)
    + (-128*a*b^6*d*z^4)
    + (-64*B*a^6*d*z^4)
    + (-64*b^5*d*x*z^3)
    + (-64*b^6*d*x*z^3)
    + (-32*B*a^5*c*z^4)
    + (-32*a^5*d*y*z^3)
    + (-16*B*a^4*d*z^4)
    + (-16*a^3*c*x*z^3)
    + (-16*a^4*c*y*z^3)
    + (-16*a^2*b^2*c*z^4)
    + (-16*b^4*d*x*z^3)
    + (-12*B*b^2*d*z^4)
    + (-12*R*b^2*m*z^4)
    + (-8*B*a^3*c*z^4)
    + (-8*R*b^3*m*z^4)
    + (-8*a^2*b*c*z^4)
    + (-8*a^3*d*y*z^3)
    + (-8*a^3*d*x^2*z^2)
    + (-8*a^3*d*y^2*z^2)
    + (-6*B*b*d*z^4)
    + (-6*R*b*m*z^4)
    + (-4*R*a*d*z^4)
    + (-4*R*a^2*m*z^4)
    + (-4*a^2*c*y*z^3)
    + (-4*a^2*c*x^2*z^2)
    + (-4*a^2*c*y^2*z^2)
    + (-2*B*c*x*z^3)
    + (-2*B*d*y*z^3)
    + (2*a*d*y*z^3)
    + (2*b*d*x*z^3)
    + (2*b*m*y*z^3)
    + (2*b*m*x^2*z^2)
    + (2*b*m*y^2*z^2)
    + (4*B*a*c*z^4)
    + (4*B*a^2*d*z^4)
    + (4*a*d*x^2*z^2)
    + (4*b*c*x^2*z^2)
    + (4*a^2*d*x*z^3)
    + (8*R*a^3*d*z^4)
    + (8*a*b^2*d*z^4)
    + (8*a^2*b*m*z^4)
    + (8*b^2*c*x^2*z^2)
    + (8*b^2*d*x*z^3)
    + (8*b^3*d*x*z^3)
    + (8*a^3*m*x*z^3)
    + (8*b^3*m*y*z^3)
    + (12*R*a^2*c*z^4)
    + (16*R*a^4*c*z^4)
    + (16*a^3*b*d*z^4)
    + (16*b^4*m*y*z^3)
    + (32*R*a^5*d*z^4)
    + (32*a*b^3*d*z^4)
    + (32*a^4*b*c*z^4)
    + (32*a^2*b^2*m*z^4)
    + (32*a^2*b^3*m*z^4)
    + (48*B*b^4*d*z^4)
    + (64*B*b^6*d*z^4)
    + (64*a^5*b*d*z^4)
    + (64*a^3*b^2*d*z^4)
    + (64*a^3*b^3*d*z^4)
    + (96*B*b^5*d*z^4)
    + (96*a^2*b^3*c*z^4)
    + (128*a^5*b^2*d*z^4)
    + (192*a^4*b^2*c*z^4)
    + (256*a^2*b^5*c*z^4)
    + (256*a^4*b^3*c*z^4)
    + (320*a^2*b^4*c*z^4)
    + (-256*B*a^3*b^3*c*z^4)
    + (-224*B*a^3*b^2*c*z^4)
    + (-192*B*a*b^4*c*z^4)
    + (-128*B*a*b^5*c*z^4)
    + (-128*B*a^5*b*c*z^4)
    + (-128*a^2*b^4*c*y*z^3)
    + (-128*a^4*b^2*c*y*z^3)
    + (-96*B*a*b^3*c*z^4)
    + (-96*a^4*b*c*y*z^3)
    + (-96*a^2*b^3*c*y*z^3)
    + (-64*B*a^3*b*c*z^4)
    + (-64*B*a^4*b*d*z^4)
    + (-64*B*a^4*b^2*d*z^4)
    + (-64*a^5*b*d*y*z^3)
    + (-64*a^2*b^2*c*y*z^3)
    + (-48*R*a*b^3*d*z^4)
    + (-40*R*a*b^2*d*z^4)
    + (-32*R*a*b^4*d*z^4)
    + (-32*a^2*b*c*y*z^3)
    + (-20*R*a*b*d*z^4)
    + (-16*a^3*b*c*x*z^3)
    + (-16*a^2*b*c*x^2*z^2)
    + (-16*a^2*b*c*y^2*z^2)
    + (-8*B*b*c*x*z^3)
    + (-8*B*b*d*y*z^3)
    + (-8*B*b^2*c*x*z^3)
    + (-8*B*b^2*d*y*z^3)
    + (-8*R*a^2*b*m*z^4)
    + (-4*B*a*d*x*z^3)
    + (-4*a*c*x*y*z^2)
    + (4*B*a*c*y*z^3)
    + (4*a*b*d*y^2*z^2)
    + (4*b*d*x*y*z^2)
    + (8*B*a^2*b*d*z^4)
    + (8*a*b*c*x*z^3)
    + (8*a*b^2*d*x^2*z^2)
    + (8*a*b^2*d*y^2*z^2)
    + (8*a*b^2*m*x*z^3)
    + (8*a^2*b*m*y*z^3)
    + (8*b^2*d*x*y*z^2)
    + (12*a*b*d*x^2*z^2)
    + (16*B*a*b*c*z^4)
    + (16*R*a^3*b*d*z^4)
    + (16*a*b*d*y*z^3)
    + (16*a*b^2*c*x*z^3)
    + (16*a*b^3*m*x*z^3)
    + (16*a^3*b*m*x*z^3)
    + (16*a^2*b^2*m*y*z^3)
    + (24*a^2*b*d*x*z^3)
    + (32*B*a^2*b^3*d*z^4)
    + (32*a*b^3*c*x*z^3)
    + (32*a^2*b^2*d*x*z^3)
    + (32*a^3*b^2*d*y*z^3)
    + (40*a*b^2*d*y*z^3)
    + (48*R*a^2*b*c*z^4)
    + (48*a*b^3*d*y*z^3)
    + (64*B*a^2*b^4*d*z^4)
    + (64*R*a^4*b*c*z^4)
    + (64*R*a^2*b^3*c*z^4)
    + (64*a*b^4*d*y*z^3)
    + (64*a*b^5*d*y*z^3)
    + (64*a^4*b*d*x*z^3)
    + (64*a^4*b^2*d*x*z^3)
    + (80*R*a^2*b^2*c*z^4)
    + (128*a*b^4*c*x*z^3)
    + (128*a*b^5*c*x*z^3)
    + (128*a^3*b^2*c*x*z^3)
    + (128*a^3*b^3*c*x*z^3)
    + (-8*B*a*b*d*x*z^3)
    + (-8*a*b*c*x*y*z^2)
    + (8*B*a*b*c*y*z^3)

set_option maxHeartbeats 4000000 in
private theorem chartB_det (a b c d B R m x y z : ℝ)
    (he : 4*a^2+4*b^2=1) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erAlphaD a b c d m)
      (chartVectorB a b x y z)).det = 0 := by
  norm_num [mode2Slice, chartVectorB, erDefectiveX, erAlphaY, erAlphaD,
    erAlphaSine, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_three, Matrix.one_apply]
  linear_combination (norm := (simp only [quotientB]; ring_nf))
    quotientB a b c d B R m x y z * he

private theorem kernel_pair_parameter (u v x y : ℝ)
    (hn : (![0,0,v,-u] : Fin 4 → ℝ) ≠ 0) (h : v*x-u*y=0) :
    ∃ z : ℝ, x=u*z ∧ y=v*z := by
  by_cases hu : u=0
  · have hv : v ≠ 0 := by
      intro hv
      apply hn
      ext i
      fin_cases i <;> simp [hu,hv]
    refine ⟨y/v, ?_, ?_⟩
    · have hx : x=0 := (mul_eq_zero.mp (by simpa [hu] using h)).resolve_left hv
      simp [hu,hx]
    · field_simp
  · refine ⟨x/u, ?_, ?_⟩
    · field_simp
    · calc
        y = (v*x)/u := (eq_div_iff hu).mpr (by linarith)
        _ = v*(x/u) := by ring

private theorem contraction_eq (a b c d B R m : ℝ) (v : Fin 4 → ℝ) :
    (∑ i, v i • mode2 (erAlphaTensor a b c d B R m) i) =
      mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erAlphaD a b c d m) v := by
  ext i j
  fin_cases j <;>
    simp [mode2Slice, erAlphaTensor, mode2, modeB, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Matrix.one_apply] <;> ring

/-- Chart a defines a singular hyperplane whenever its functional is nonzero. -/
public theorem er_alpha_chartA_mode2_linearFactor (a b c d B R m : ℝ)
    (he : 4*a^2+4*b^2=1) (hn : erAlphaChartA a b ≠ 0)
    (v : Fin 4 → ℝ) (hv : erAlphaChartA a b ⬝ᵥ v = 0) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erAlphaD a b c d m) v).det = 0 := by
  have hn' : (![0,0,1-2*b,-(-2*a)] : Fin 4 → ℝ) ≠ 0 := by
    simpa [erAlphaChartA] using hn
  have hv' : (1-2*b)*v 2-(-2*a)*v 3=0 := by
    simpa [erAlphaChartA, dotProduct, Fin.sum_univ_four] using hv
  obtain ⟨z,hz2,hz3⟩ := kernel_pair_parameter (-2*a) (1-2*b) (v 2) (v 3) hn' hv'
  have heq : v=chartVectorA a b (v 0) (v 1) z := by
    ext i
    fin_cases i <;> simp [chartVectorA,hz2,hz3,mul_assoc]
  rw [heq]
  exact chartA_det a b c d B R m _ _ _ he

/-- Chart b covers, in particular, the endpoint `e=i/2`. -/
public theorem er_alpha_chartB_mode2_linearFactor (a b c d B R m : ℝ)
    (he : 4*a^2+4*b^2=1) (hn : erAlphaChartB a b ≠ 0)
    (v : Fin 4 → ℝ) (hv : erAlphaChartB a b ⬝ᵥ v = 0) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erAlphaD a b c d m) v).det = 0 := by
  have hn' : (![0,0,2*a,-(-(1+2*b))] : Fin 4 → ℝ) ≠ 0 := by
    simpa [erAlphaChartB] using hn
  have hv' : (2*a)*v 2-(-(1+2*b))*v 3=0 := by
    have hh : (2*a)*v 2+(1+2*b)*v 3=0 := by
      simpa [erAlphaChartB, dotProduct, Fin.sum_univ_four] using hv
    linarith
  obtain ⟨z,hz2,hz3⟩ := kernel_pair_parameter (-(1+2*b)) (2*a) (v 2) (v 3) hn' hv'
  have heq : v=chartVectorB a b (v 0) (v 1) z := by
    ext i
    fin_cases i <;> simp [chartVectorB,hz2,hz3,mul_assoc]
  rw [heq]
  exact chartB_det a b c d B R m _ _ _ he

/-- Both exact charts are valid simultaneously, and one is always nonzero. -/
public theorem er_alpha_two_chart_mode2_linearFactor (a b c d B R m : ℝ)
    (he : 4*a^2+4*b^2=1) :
    erChartNormSq (erAlphaChartA a b) + erChartNormSq (erAlphaChartB a b) = 4 ∧
    (erAlphaChartA a b ≠ 0 ∨ erAlphaChartB a b ≠ 0) ∧
    ∀ u, (u = erAlphaChartA a b ∨ u = erAlphaChartB a b) →
      u ≠ 0 → ∀ v, u ⬝ᵥ v = 0 →
      (∑ i, v i • mode2 (erAlphaTensor a b c d B R m) i).det = 0 := by
  classical
  refine ⟨er_alpha_two_chart_norm_sq a b he, er_alpha_two_chart_nonzero a b he, ?_⟩
  intro u hu hn v hv
  rw [contraction_eq]
  rcases hu with rfl | rfl
  · exact er_alpha_chartA_mode2_linearFactor a b c d B R m he hn v hv
  · exact er_alpha_chartB_mode2_linearFactor a b c d B R m he hn v hv

private def erChartLinear (u : Fin 4 → ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
  ∑ i, u i • LinearMap.proj i

/-- The entire alpha family has rank at most eight modulo the plane bound.
The unit delta equation is retained to specify exactly the ER parameter space. -/
public theorem er_alpha_hasRankLe_eight_of_planeBound
    (hPlane : SingularPlaneBound) (a b c d B R m : ℝ)
    (he : 4*a^2+4*b^2=1) (_hδ : c^2+d^2=1) :
    HasRankLe (erAlphaTensor a b c d B R m) 8 := by
  classical
  obtain ⟨_,hn,hs⟩ := er_alpha_two_chart_mode2_linearFactor a b c d B R m he
  obtain ⟨u,hu,hu0⟩ : ∃ u,
      (u = erAlphaChartA a b ∨ u = erAlphaChartB a b) ∧ u ≠ 0 := by
    rcases hn with ha | hb
    · exact ⟨_,Or.inl rfl,ha⟩
    · exact ⟨_,Or.inr rfl,hb⟩
  apply singularPlane_mode2_linearFactor_hasRankLe_eight_of_plane_bound
    hPlane _ (erChartLinear u)
  intro v hv
  apply hs u hu hu0 v
  simpa [erChartLinear,dotProduct] using hv

/-- A literal member of gamma: the delta diagonal blocks are both zero. -/
def erGammaWitnessD : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,1,0; 0,0,0,-1; 0,0,0,0; 0,0,0,0]

/-- Exact determinant-square certificate for the rho-one gamma counterexample.
The norm is Lorentzian: the mixed binary part has negative Gram determinant. -/
public theorem er31_gamma_witness_det (t s p q : ℝ) :
    (t • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX +
      p • erAlphaY (1/2) 0 0 (-1) + q • erGammaWitnessD).det =
      (t^2+s^2+(3/4)*p^2-p*q)^2 := by
  norm_num [erDefectiveX,erAlphaY,erGammaWitnessD,Matrix.det_succ_row_zero,
    Matrix.det_fin_three,Matrix.submatrix,Fin.succAbove,
    Fin.sum_univ_four,Fin.sum_univ_three,Matrix.one_apply]
  ring

/-- Explicit invertible completion of squares exhibiting signature (3,1). -/
public theorem er31_gamma_witness_lorentz (t s p q : ℝ) :
    t^2+s^2+(3/4)*p^2-p*q =
      t^2+s^2+(7*p/8-q/2)^2-(p/8+q/2)^2 := by
  ring

/-- The lower-left image is exactly the line generated by K. -/
public theorem er31_gamma_witness_lower_left (t s p q : ℝ) :
    (t • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX +
      p • erAlphaY (1/2) 0 0 (-1) + q • erGammaWitnessD).submatrix
        (Fin.natAdd 2) (Fin.castAdd 2) = p • (!![1,0;0,-1] :
          Matrix (Fin 2) (Fin 2) ℝ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [erDefectiveX,erAlphaY,erGammaWitnessD,Matrix.submatrix,Matrix.one_apply]

/-- The four witness generators are linearly independent. -/
public theorem er31_gamma_witness_independent (t s p q : ℝ)
    (h : t • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • erDefectiveX +
      p • erAlphaY (1/2) 0 0 (-1) + q • erGammaWitnessD = 0) :
    t=0 ∧ s=0 ∧ p=0 ∧ q=0 := by
  have hp := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 2 0) h
  have hs := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 1 0) h
  have ht := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 0) h
  have hq := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 2) h
  norm_num [erDefectiveX,erAlphaY,erGammaWitnessD,Matrix.one_apply] at hp hs ht hq
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- The witness contains the required defective complex Jordan generator. -/
public theorem er31_gamma_witness_defective :
    erDefectiveX * erDefectiveX + 1 ≠ 0 := by
  intro h
  have hh := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 3) h
  norm_num [erDefectiveX,Matrix.mul_apply,Fin.sum_univ_four,Matrix.one_apply] at hh

/-- In the fixed normalized coordinates the gamma witness is never alpha. -/
public theorem er31_gamma_witness_not_alpha (a b c d m : ℝ)
    (hδ : c^2+d^2=1) : erGammaWitnessD ≠ erAlphaD a b c d m := by
  intro h
  have hc := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 0) h
  have hd := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 1) h
  norm_num [erGammaWitnessD,erAlphaD] at hc hd
  nlinarith


end Maxrank444.Real
