module

public import Maxrank444.Real.ER2BranchIO3ClosureRank8

/-!
Concrete R56 O3 coordinates and base Pfaffian data.
The polarization, residual slope and matching of the transported initial moments
remain to be established before the unconditional absorption conclusion.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O3
open Matrix Polynomial Filter
open scoped Topology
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


/-- The original ER2 tensor with the O3 value of the real parameter included. -/
public def o3Tensor (t x : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, ER2.er2X, er2M x (g t) (e t) (w t), er2Z x (g t) (e t) (w t)]

public def u12 (t : ℝ) : ℝ := (t^2-1)/(32*t^2*beta t*chartN t)
public def j11 (t : ℝ) : ℝ := -4*t/(t^2-1)
public def j21 (t : ℝ) : ℝ := (t^4+14*t^2+1)/(t^2-1)^2
public def sPlus (t mu : ℝ) : ℝ := mu*s0 t
public def sMinus (t : ℝ) : ℝ := -s0 t
public def r12 (t mu : ℝ) : ℝ := -beta t*(t^2-1)*(mu+1)/2
public def rho2 (t mu : ℝ) : ℝ :=
  2*sMinus t*j11 t*r12 t mu/sPlus t mu -
    (-sPlus t mu-sMinus t*j21 t)^2/(sPlus t mu*x21 t)

public def Me (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![lam t,0,u11 t,u12 t; 0,-lam t,u12 t,-u11 t;
    0,0,lam t,0; 0,0,0,-lam t]
public def A (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ER2.eigenX (j11 t) (-1) (j21 t) 0 (x21 t)
public def Omega (t mu : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ER2.eigenOmega (sPlus t mu) (sMinus t) 0 (rho2 t mu) (r12 t mu)
public def OmegaDir : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,1]
public def K (t mu : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Omega t mu*A t-(A t).transpose*Omega t mu
public def v (t mu : ℝ) : Fin 4 → ℝ :=
  DoubleJordan.kernelChart (K t mu 0 1) (K t mu 0 2) (K t mu 0 3)
    (K t mu 1 2) (K t mu 1 3) 1 2

/-- The universal shear from the normalized complex ER2 parameters. -/
public def S (t x : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,-4*x*g t,-2*(x^2-(g t)^2);
     0,1,2*(x^2-(g t)^2),-4*x*g t; 0,0,1,0; 0,0,0,1]
public def Tframe (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![t+2*e t,2*e t*t-1,0,0; 2*e t*t+1,t-2*e t,0,0;
    0,0,t+2*e t,2*e t*t-1; 0,0,2*e t*t+1,t-2*e t]
public def N0 (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (ER2.er2M false (e t) (h t))^2-(lam t)^2 • 1
public def P (t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (Matrix.of fun (i j : Fin 4) => if j = 0 then 64*t^2*N0 t i 0
    else if j = 1 then 64*t^2*N0 t i 1
    else if j = 2 then (1 : Matrix (Fin 4) (Fin 4) ℝ) i 0
    else (1 : Matrix (Fin 4) (Fin 4) ℝ) i 1) * Tframe t
public def D (t x : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (P t)⁻¹*(S t x)⁻¹*er2Z x (g t) (e t) (w t)*S t x*P t
public def shifted (t z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := Me t+z • A t
public def shiftedN (t z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (shifted t z)^2-((lam t)^2-z^2) • 1

public theorem omega_transpose (t mu : ℝ) : (Omega t mu).transpose = Omega t mu :=
  ER2.eigenOmega_symmetric _ _ _ _ _

public theorem omega_det (t mu : ℝ) : (Omega t mu).det = (sPlus t mu*sMinus t)^2 :=
  ER2.eigenOmega_det _ _ _ _ _

public theorem omega_det_ne (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) (hmu : mu ≠ 0) :
    (Omega t mu).det ≠ 0 := by
  rw [omega_det]
  exact pow_ne_zero _ (mul_ne_zero (mul_ne_zero hmu (s0_pos t ht ht1).ne')
    (neg_ne_zero.mpr (s0_pos t ht ht1).ne'))

public theorem omegaDir_transpose : OmegaDir.transpose = OmegaDir := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem omegaDir_symmetrizes (t : ℝ) :
    OmegaDir*Me t=(Me t).transpose*OmegaDir := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [OmegaDir, Me, Matrix.mul_apply, Fin.sum_univ_four]

public theorem omega_symmetrizes (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    Omega t mu*Me t=(Me t).transpose*Omega t mu := by
  have ht0 := ht.ne'
  have hb := (beta_neg t ht ht1).ne
  have hn := (chartN_pos t).ne'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Omega, ER2.eigenOmega, Me, Matrix.mul_apply, Fin.sum_univ_four,
      sPlus, sMinus, s0, u11, u12, r12, lam] <;>
    field_simp [ht0, hb, hn] <;> ring

public theorem skew_pivot (t mu : ℝ) : K t mu 0 1 = -sMinus t*x21 t := by
  simp [K, Omega, A, ER2.eigenOmega, ER2.eigenX, Matrix.mul_apply, Fin.sum_univ_four]
  ring

public theorem skew_pivot_ne (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    K t mu 0 1 ≠ 0 := by
  rw [skew_pivot]
  exact mul_ne_zero (neg_ne_zero.mpr (neg_ne_zero.mpr (s0_pos t ht ht1).ne'))
    (x21_pos t ht ht1).ne'

public theorem base_pfaffian (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu ≠ 0) : Div443.pfaffian (K t mu) = 0 := by
  have hs : sPlus t mu ≠ 0 := mul_ne_zero hmu (s0_pos t ht ht1).ne'
  have hx := (x21_pos t ht ht1).ne'
  change Div443.pfaffian (Div443.skewForm _ _) = 0
  unfold Omega A
  rw [ER2.eigenframe_pfaffian_quadric]
  simp only [mul_zero, zero_mul, sub_zero, zero_sub, mul_neg, mul_one, neg_mul,
    add_zero]
  dsimp [rho2]
  field_simp [hs, hx]
  ring

public theorem pfaffian_direction (t mu r : ℝ) :
    Div443.pfaffian ((Omega t mu+r • OmegaDir)*A t-
      (A t).transpose*(Omega t mu+r • OmegaDir)) =
        Div443.pfaffian (K t mu)-sPlus t mu*x21 t*r := by
  simp [Div443.pfaffian, K, Omega, OmegaDir, A, ER2.eigenOmega, ER2.eigenX,
    Matrix.mul_apply, Fin.sum_univ_four, smul_eq_mul]
  ring

public theorem pfaffian_linear_ne (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu ≠ 0) : -sPlus t mu*x21 t ≠ 0 := by
  exact mul_ne_zero (neg_ne_zero.mpr (mul_ne_zero hmu (s0_pos t ht ht1).ne'))
    (x21_pos t ht ht1).ne'


public theorem shear_det (t x : ℝ) : (S t x).det = 1 := by
  simp [S, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]

public theorem shear_intertwines_X (t x : ℝ) : ER2.er2X*S t x=S t x*ER2.er2X := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S, ER2.er2X, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

public theorem shear_intertwines_M (t x : ℝ) (ht : 0 < t) :
    er2M x (g t) (e t) (w t)*S t x=S t x*ER2.er2M false (e t) (h t) := by
  rw [← w_identity t ht]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S, er2M, ER2.er2M, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

public theorem base_characteristic (t : ℝ) :
    (Me t).charpoly=(X^2-C ((lam t)^2))^2 := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [Me, Matrix.scalar_apply, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

public theorem base_cyclic_det (t a b : ℝ) :
    (Div443.realKrylov (Me t) ![a,b,1,2]).det=64*(lam t)^4*(u11 t)^2 := by
  simp [Div443.realKrylov, Me, pow_succ, Matrix.mul_apply, Matrix.mulVec,
    dotProduct, Matrix.one_apply, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

public theorem kernel_lower_coordinates (t mu : ℝ) : v t mu 2=1 ∧ v t mu 3=2 := by
  constructor <;> rfl

public theorem base_cyclic (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    (Div443.realKrylov (Me t) (v t mu)).det ≠ 0 := by
  have hv : v t mu=![v t mu 0,v t mu 1,1,2] := by
    ext i
    fin_cases i <;> rfl
  rw [hv, base_cyclic_det]
  exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ (lam_ne t ht ht1)))
    (pow_ne_zero _ (one_div_ne_zero (mul_ne_zero
      (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne') (beta_neg t ht ht1).ne)
      (chartN_pos t).ne')))

public theorem base_kernel (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) (hmu : mu ≠ 0) :
    K t mu *ᵥ v t mu=0 := by
  have hsk := Div443.skewForm_transpose (Omega t mu) (A t) (omega_transpose t mu)
  have hchart : K t mu=DoubleJordan.skewCoordinates
      (K t mu 0 1) (K t mu 0 2) (K t mu 0 3)
      (K t mu 1 2) (K t mu 1 3) (K t mu 2 3) := by
    have hh (i j) : K t mu j i = -K t mu i j := congrFun (congrFun hsk i) j
    ext i j
    fin_cases i <;> fin_cases j <;> simp [DoubleJordan.skewCoordinates] <;>
      linarith [hh 0 0,hh 1 1,hh 2 2,hh 3 3,hh 0 1,hh 0 2,hh 0 3,hh 1 2,hh 1 3,hh 2 3]
  have hp := base_pfaffian t mu ht ht1 hmu
  rw [hchart] at hp
  change _ *ᵥ DoubleJordan.kernelChart _ _ _ _ _ 1 2=0
  rw [hchart]
  exact kernel_chart_apply _ _ _ _ _ _ (skew_pivot_ne t mu ht ht1) hp


/-- The shifted pair before changing to the O3 eigenframe. -/
public def canonicalShift (ee hh z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ER2.er2M false ee hh+z • ER2.er2X
public def canonicalD (ee hh : ℝ) : ℝ := ((4*ee^2-1)/4)^2+hh^2
public def canonicalN (ee hh z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (canonicalShift ee hh z)^2-(canonicalD ee hh-z^2) • 1
public def shiftedCoefficient (ee hh z : ℝ) : ℝ :=
  -(64*ee^6-48*ee^4+64*ee^2*hh^2+12*ee^2-64*ee*hh*z+16*z^2-1)/4

public theorem canonicalShift_charpoly (ee hh z : ℝ) :
    (canonicalShift ee hh z).charpoly=(X^2-C (canonicalD ee hh-z^2))^2 := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [canonicalShift, canonicalD, ER2.er2M, ER2.er2X, Matrix.scalar_apply,
    smul_eq_mul, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
    Fin.succAbove]
  ring

public theorem canonicalN_square (ee hh z : ℝ) :
    canonicalN ee hh z*canonicalN ee hh z=0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [canonicalN, canonicalShift, canonicalD, ER2.er2M, ER2.er2X,
      pow_two, Matrix.mul_apply, Fin.sum_univ_four, smul_eq_mul] <;> ring

public theorem canonicalNX_charpoly (ee hh z : ℝ) :
    (canonicalN ee hh z*ER2.er2X).charpoly=X^4+C (shiftedCoefficient ee hh z)*X^2 := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [canonicalN, canonicalShift, canonicalD, shiftedCoefficient, ER2.er2M, ER2.er2X,
    pow_two, Matrix.mul_apply, smul_eq_mul, Matrix.scalar_apply,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

public theorem canonicalNX_e2 (ee hh z : ℝ) :
    (canonicalN ee hh z*ER2.er2X).charpoly.coeff 2=shiftedCoefficient ee hh z := by
  rw [canonicalNX_charpoly]
  simp

public theorem o3_shifted_coefficient (t z : ℝ) (ht : 0 < t) :
    shiftedCoefficient (e t) (h t) z=16*e t*h t*z-4*z^2 := by
  dsimp [shiftedCoefficient, e, h, beta]
  field_simp [ht.ne', (chartN_pos t).ne']
  dsimp [chartN]
  ring

public theorem o3_discriminant (t : ℝ) (ht : 0 < t) :
    canonicalD (e t) (h t)=(lam t)^2 := by
  dsimp [canonicalD, e, h, lam, beta]
  field_simp [ht.ne', (chartN_pos t).ne']
  dsimp [chartN]
  ring


public theorem base_secular_plus (t mu a b : ℝ) :
    (Div443.secularPolynomial (Me t) ![a,b,1,2]
      (Omega t mu *ᵥ ![a,b,1,2])).eval (lam t)=4*(lam t)^2*u11 t*sPlus t mu := by
  simp [Div443.eval_secularPolynomial, Me, Omega, ER2.eigenOmega,
    Matrix.mulVec, dotProduct, Matrix.scalar_apply,
    Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

public theorem base_secular_minus (t mu a b : ℝ) :
    (Div443.secularPolynomial (Me t) ![a,b,1,2]
      (Omega t mu *ᵥ ![a,b,1,2])).eval (-lam t)= -16*(lam t)^2*u11 t*sMinus t := by
  simp [Div443.eval_secularPolynomial, Me, Omega, ER2.eigenOmega,
    Matrix.mulVec, dotProduct, Matrix.scalar_apply,
    Matrix.adjugate_fin_succ_eq_det_submatrix, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  ring

public theorem base_jordan_signs (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : 0 < mu) :
    (Div443.secularPolynomial (Me t) (v t mu) (Omega t mu *ᵥ v t mu)).eval (lam t)<0 ∧
    (Div443.secularPolynomial (Me t) (v t mu) (Omega t mu *ᵥ v t mu)).eval (-lam t)<0 := by
  have hv : v t mu=![v t mu 0,v t mu 1,1,2] := by
    ext i
    fin_cases i <;> rfl
  rw [hv, base_secular_plus, base_secular_minus]
  have hu : u11 t < 0 := by
    exact div_neg_of_pos_of_neg (by norm_num)
      (mul_neg_of_neg_of_pos
        (mul_neg_of_pos_of_neg (mul_pos (by norm_num) ht) (beta_neg t ht ht1))
        (chartN_pos t))
  have hp : 0 < sPlus t mu := mul_pos hmu (s0_pos t ht ht1)
  have hm : sMinus t < 0 := neg_neg_of_pos (s0_pos t ht ht1)
  have hl := sq_pos_of_ne_zero (lam_ne t ht ht1)
  exact ⟨mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by positivity) hu) hp,
    mul_neg_of_pos_of_neg (mul_pos_of_neg_of_neg (by nlinarith) hu) hm⟩

/-- Hankel moments transported from companion coordinates. -/
public def transportedHankel (C : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) (m : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := C⁻¹.transpose*hankel d m*C⁻¹

public theorem transportedHankel_transpose (C : Matrix (Fin 4) (Fin 4) ℝ)
    (d : ℝ) (m : Fin 4 → ℝ) :
    (transportedHankel C d m).transpose=transportedHankel C d m := by
  simp only [transportedHankel, transpose_mul, transpose_transpose, hankel_transpose,
    Matrix.mul_assoc]

public theorem transportedHankel_symmetrizes (C M : Matrix (Fin 4) (Fin 4) ℝ)
    (d : ℝ) (m : Fin 4 → ℝ) (hC : C.det ≠ 0) (hMC : M*C=C*companion d) :
    transportedHankel C d m*M=M.transpose*transportedHankel C d m := by
  have hunit := isUnit_iff_ne_zero.mpr hC
  have hi := Matrix.mul_nonsing_inv C hunit
  have hi' := Matrix.nonsing_inv_mul C hunit
  have hc : C⁻¹*M=companion d*C⁻¹ := by
    calc
      C⁻¹*M=C⁻¹*(M*C)*C⁻¹ := by simp only [Matrix.mul_assoc, hi, Matrix.mul_one]
      _=companion d*C⁻¹ := by rw [hMC]; simp only [← Matrix.mul_assoc, hi', Matrix.one_mul]
  have hct := congrArg Matrix.transpose hc
  simp only [transpose_mul] at hct
  dsimp [transportedHankel]
  calc
    _=C⁻¹.transpose*(hankel d m*companion d)*C⁻¹ := by simp only [Matrix.mul_assoc, hc]
    _=C⁻¹.transpose*(companion d).transpose*hankel d m*C⁻¹ := by
      rw [hankel_symmetrizes]; simp only [Matrix.mul_assoc]
    _=_ := by rw [← hct]; simp only [Matrix.mul_assoc]


public theorem frame_det (t : ℝ) (ht : 0 < t) :
    (P t).det=1024*t^4*(beta t)^4*(chartN t)^2 := by
  simp [P, Matrix.det_mul, Tframe, N0, ER2.er2M, pow_two,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove,
    Matrix.one_apply, Matrix.of_apply, e, h, lam, beta]
  field_simp [ht.ne', (chartN_pos t).ne']
  dsimp [chartN]
  ring


/-- Polynomial corrections commuting with a square-zero direction do not
change the second trace invariant used in H5. -/
public theorem residual_second_trace (N A Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hN : N*N=0) (hQ : N*Q=Q*N) :
    ((N*(A-Q)).trace^2-((N*(A-Q))*(N*(A-Q))).trace)/2 =
      ((N*A).trace^2-((N*A)*(N*A)).trace)/2 := by
  have hnq : N*Q*N=0 := by rw [hQ, Matrix.mul_assoc, hN, Matrix.mul_zero]
  have hsq : (N*Q)*(N*Q)=0 := by rw [← Matrix.mul_assoc, hnq, Matrix.zero_mul]
  have htq : (N*Q).trace=0 :=
    (Matrix.isNilpotent_trace_of_isNilpotent ⟨2, by simpa only [pow_two] using hsq⟩).eq_zero
  have hcross : ((N*A)*(N*Q)).trace=0 := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hnq, Matrix.zero_mul, Matrix.trace_zero]
  have hcross' : ((N*Q)*(N*A)).trace=0 := by
    rw [Matrix.trace_mul_comm]; exact hcross
  simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.trace_sub, htq, sub_zero,
    hcross, hcross', hsq]


public theorem frame_det_ne (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) : (P t).det ≠ 0 := by
  rw [frame_det t ht]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ ht.ne'))
    (pow_ne_zero _ (beta_neg t ht ht1).ne)) (pow_ne_zero _ (chartN_pos t).ne')

public theorem frame_intertwines_Me (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    ER2.er2M false (e t) (h t)*P t=P t*Me t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [P, Tframe, N0, Me, ER2.er2M, Matrix.of_apply, pow_two,
      Matrix.mul_apply, Fin.sum_univ_four, e, h, lam, u11, u12, beta] <;>
    field_simp [ht.ne', (chartN_pos t).ne', sq_sub_one_ne t ht ht1] <;>
    dsimp [chartN] <;> ring

public theorem frame_intertwines_A (t : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    ER2.er2X*P t=P t*A t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [P, Tframe, N0, A, ER2.eigenX, ER2.er2X, ER2.er2M, Matrix.of_apply, pow_two,
      Matrix.mul_apply, Fin.sum_univ_four, e, h, lam, beta, j11, j21, x21] <;>
    field_simp [ht.ne', (chartN_pos t).ne', sq_sub_one_ne t ht ht1] <;>
    dsimp [chartN] <;> ring

end Maxrank444.Real.ER2.O3
