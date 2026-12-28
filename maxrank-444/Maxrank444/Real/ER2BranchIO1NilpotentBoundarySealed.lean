module

public import Maxrank444.Real.ER2BranchIO1NilpotentBoundaryRank8
public import Maxrank444.Real.ER2BranchIO2ClosureRank8

/-! Rational symmetrizer perturbation for the nilpotent O1 boundary. -/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O1.NilpotentBoundary
open Matrix Polynomial Filter
open scoped Topology
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

public def blockV (x g t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-(U x g t-4*x+2)/R x g t,0;
    16*g*x*(U x g t-4*x+2)/(T x g t*R x g t),
    -(U x g t)^2/(T x g t*R x g t)]

public def blockG (x g t : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  let M := shifted x g t
  let M11 := M.submatrix (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)) (fun i : Fin 2 => (i.castLE (by decide) : Fin 4))
  let M12 := M.submatrix (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)) (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)+2)
  let M22 := M.submatrix (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)+2) (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)+2)
  !![1,0;0,0]*M12 + blockV x g t*M22 - M11.transpose*blockV x g t

public def w00 (x g t : ℝ) : ℝ := -(blockG x g t) 1 0/R x g t
public def w01 (x g t : ℝ) : ℝ := -(blockG x g t) 1 1/R x g t
public def w11 (x g t : ℝ) : ℝ :=
  let M := shifted x g t
  let V := blockV x g t
  let M12 := M.submatrix (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)) (fun i : Fin 2 => (i.castLE (by decide) : Fin 4)+2)
  let C1 := V.transpose*M12-M12.transpose*V
  (-w00 x g t*M 2 3-w01 x g t*(M 3 3-M 2 2)-C1 0 1)/T x g t

/-- The second rational symmetrizer of R58 (4.2). -/
public def omega1 (x g t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let V := blockV x g t
  !![1,0,V 0 0,V 0 1; 0,0,V 1 0,V 1 1;
    V 0 0,V 1 0,w00 x g t,w01 x g t;
    V 0 1,V 1 1,w01 x g t,w11 x g t]

/-- The scaled affine perturbation. -/
public def omegaEps (x g t eps : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  R x g t • (omega0 x g t+eps • omega1 x g t)

/-- Skew form associated to a slice and a symmetric bilinear form. -/
public def skew (E Om : Matrix (Fin 4) (Fin 4) ℝ) := Om*E-E.transpose*Om

/-- Mixed Pfaffian coefficient for the two absorption slices. -/
public def polarization (Om : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  Div443.pfaffian (skew A Om+skew D Om)-
    Div443.pfaffian (skew A Om)-Div443.pfaffian (skew D Om)

public theorem omega1_symmetric (x g t : ℝ) :
    (omega1 x g t).transpose = omega1 x g t := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem omega1_symmetrizes (x g t : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    omega1 x g t * shifted x g t = (shifted x g t).transpose * omega1 x g t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega1, blockV, w00, w01, w11, blockG, shifted, B, D,
      Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
      Fin.sum_univ_two, Matrix.submatrix_apply] <;>
    field_simp [hr, ht] <;> dsimp [R, T, U, H, L] <;> ring

public theorem omegaEps_symmetric (x g t eps : ℝ) :
    (omegaEps x g t eps).transpose = omegaEps x g t eps := by
  simp [omegaEps, Matrix.transpose_smul, Matrix.transpose_add,
    omega0_symmetric, omega1_symmetric]

public theorem omegaEps_symmetrizes (x g t eps : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    omegaEps x g t eps * shifted x g t =
      (shifted x g t).transpose * omegaEps x g t eps := by
  simp only [omegaEps, Matrix.smul_mul, Matrix.add_mul, Matrix.mul_smul,
    Matrix.mul_add, omega0_symmetrizes x g t hr ht,
    omega1_symmetrizes x g t hr ht]

public theorem omegaEps_zero (x g t : ℝ) :
    omegaEps x g t 0 = R x g t • omega0 x g t := by
  simp [omegaEps]

public theorem omegaEps_zero_det (x g t : ℝ) :
    (omegaEps x g t 0).det = (R x g t)^4 := by
  simp [omegaEps_zero, omega0_det]

public theorem omegaEps_pfaffian (x g t eps : ℝ) :
    Div443.pfaffian (skew A (omegaEps x g t eps)) = 0 := by
  simp [Div443.pfaffian, skew, omegaEps, omega0, omega1, blockV, A,
    Matrix.mul_apply, Fin.sum_univ_four]

public theorem omegaEps_pivot (x g t : ℝ) :
    skew A (omegaEps x g t 0) 2 3 = -4*R x g t := by
  rw [omegaEps_zero]
  exact omega0_skew_pivot x g t

public theorem omegaEps_polarization (x g t eps : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    polarization (omegaEps x g t eps) =
      eps*(2*R x g t*((4*x-1)^2+1)+
        eps*polarization (R x g t • omega1 x g t)) := by
  simp [polarization, Div443.pfaffian, skew, omegaEps, omega0, omega1,
    blockV, w00, w01, w11, blockG, A, D, shifted, B,
    Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
    Fin.sum_univ_two, Matrix.submatrix_apply]
  field_simp [hr, ht]
  dsimp [R, T, U, H, L]
  ring

public theorem eventually_omegaEps_det_ne_zero (x g t : ℝ)
    (hr : R x g t ≠ 0) :
    ∀ᶠ eps in 𝓝 (0 : ℝ), (omegaEps x g t eps).det ≠ 0 := by
  have hc : Continuous (omegaEps x g t) := by
    unfold omegaEps
    fun_prop
  exact hc.matrix_det.continuousAt.eventually_ne
    (by rw [omegaEps_zero_det]; exact pow_ne_zero _ hr)

public theorem eventually_polarization_ne_zero (x g t : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    ∀ᶠ eps in 𝓝[>] (0 : ℝ), polarization (omegaEps x g t eps) ≠ 0 := by
  let a := 2*R x g t*((4*x-1)^2+1)
  let c2 := polarization (R x g t • omega1 x g t)
  have ha : a ≠ 0 := mul_ne_zero (mul_ne_zero (by norm_num) hr)
    (by nlinarith [sq_nonneg (4*x-1)])
  have hc : ContinuousAt (fun eps : ℝ => a+eps*c2) 0 := by fun_prop
  have he : ∀ᶠ eps in 𝓝 (0 : ℝ), a+eps*c2 ≠ 0 :=
    hc.eventually_ne (by simpa using ha)
  filter_upwards [he.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin]
    with eps he hp
  rw [omegaEps_polarization x g t eps hr ht]
  exact mul_ne_zero (ne_of_gt hp) he

public def kappa (x g t eps : ℝ) : ℝ := skew A (omegaEps x g t eps) 2 3

public def vectorEps (x g t z eps : ℝ) : Fin 4 → ℝ :=
  ![1,z,0,2*R x g t*eps/kappa x g t eps]

public theorem kappa_zero (x g t : ℝ) : kappa x g t 0 = -4*R x g t :=
  omegaEps_pivot x g t

public theorem vectorEps_zero (x g t z : ℝ) :
    vectorEps x g t z 0 = vector z := by
  simp [vectorEps, vector]

public theorem omegaEps_skew_shape (x g t eps : ℝ) :
    skew A (omegaEps x g t eps) =
      !![0,0,2*R x g t*eps,0; 0,0,0,0;
        -2*R x g t*eps,0,0,kappa x g t eps;
        0,0,-kappa x g t eps,0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [kappa, skew, omegaEps, omega0, omega1, blockV, A,
      Matrix.mul_apply, Fin.sum_univ_four] <;> ring

public theorem vectorEps_kernel (x g t z eps : ℝ)
    (hk : kappa x g t eps ≠ 0) :
    skew A (omegaEps x g t eps) *ᵥ vectorEps x g t z eps = 0 := by
  rw [omegaEps_skew_shape]
  ext i
  fin_cases i <;> simp [vectorEps, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  field_simp
  ring

public theorem eventually_kappa_ne_zero (x g t : ℝ) (hr : R x g t ≠ 0) :
    ∀ᶠ eps in 𝓝 (0 : ℝ), kappa x g t eps ≠ 0 := by
  have hc : Continuous (kappa x g t) := by
    unfold kappa skew omegaEps
    fun_prop
  exact hc.continuousAt.eventually_ne
    (by rw [kappa_zero]; exact mul_ne_zero (by norm_num) hr)

public def uStar (x g t z : ℝ) : Fin 4 → ℝ :=
  (1+DoubleJordan.nilpotentPart (shifted x g t) (d x g t)) *ᵥ vector z

public theorem sigma_identity (x g t z : ℝ)
    (hr : R x g t ≠ 0) :
    uStar x g t z ⬝ᵥ ((R x g t • omega0 x g t) *ᵥ vector z) =
      2*(R x g t)^2*z*(T x g t-2*g*(4*x-1)*z) := by
  simp [uStar, DoubleJordan.nilpotentPart, omega0, vector, shifted, B, D,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four, pow_two]
  field_simp [hr]
  dsimp [R, T, H, L, d, discriminant]
  ring

public theorem sigma_ne_zero (x g t z : ℝ)
    (hr : R x g t ≠ 0) (hz : z ≠ 0)
    (hs : T x g t-2*g*(4*x-1)*z ≠ 0) :
    uStar x g t z ⬝ᵥ ((R x g t • omega0 x g t) *ᵥ vector z) ≠ 0 := by
  rw [sigma_identity x g t z hr]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num)
    (pow_ne_zero _ hr)) hz) hs

public theorem vector_krylov_det (x g t z : ℝ) :
    (Div443.realKrylov (shifted x g t) (vector z)).det =
      (R x g t)^2*(T x g t)^2*(F x g t z)^2 := by
  let K : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,4*g^2*z - 8*g*x + 2*g - t*z - 4*x^2*z + 6*x*z - 2*z,16*g^4 - 16*g^3*z + 32*g^2*x^2 - 4*g^2 + 4*g*t*z + 16*g*x^2*z - 24*g*x*z + 8*g*z - t^2 + 4*t*x - 2*t + 16*x^4 - 32*x^3 + 20*x^2 - 4*x,64*g^6*z - 128*g^5*x - 32*g^5 - 16*g^4*t*z + 64*g^4*x^2*z - 32*g^4*x*z - 16*g^4*z - 256*g^3*x^3 + 192*g^3*x^2 - 96*g^3*x + 24*g^3 - 4*g^2*t^2*z - 32*g^2*t*x^2*z + 48*g^2*t*x*z - 12*g^2*t*z - 64*g^2*x^4*z + 192*g^2*x^3*z - 256*g^2*x^2*z + 136*g^2*x*z - 24*g^2*z + 8*g*t^2*x + 2*g*t^2 - 32*g*t*x^2 + 8*g*t*x + 4*g*t - 128*g*x^5 + 224*g*x^4 - 96*g*x^3 - 8*g*x^2 + 8*g*x + t^3*z + 4*t^2*x^2*z - 10*t^2*x*z + 4*t^2*z - 16*t*x^4*z + 16*t*x^3*z - 4*t*x^2*z - 64*x^6*z + 224*x^5*z - 240*x^4*z + 104*x^3*z - 16*x^2*z;
      z,4*g^2 + 8*g*x*z - 6*g*z + t - 4*x^2 + 2*x,16*g^4*z - 16*g^3 + 32*g^2*x^2*z - 64*g^2*x*z + 20*g^2*z - 4*g*t + 16*g*x^2 - 8*g*x - t^2*z + 4*t*x*z + 16*x^4*z - 32*x^3*z + 12*x^2*z,64*g^6 + 128*g^5*x*z - 160*g^5*z + 16*g^4*t + 64*g^4*x^2 - 96*g^4*x + 48*g^4 + 256*g^3*x^3*z - 576*g^3*x^2*z + 288*g^3*x*z - 56*g^3*z - 4*g^2*t^2 + 32*g^2*t*x^2 - 16*g^2*t*x + 12*g^2*t - 64*g^2*x^4 + 64*g^2*x^3 - 64*g^2*x^2 + 24*g^2*x - 8*g*t^2*x*z + 10*g*t^2*z + 32*g*t*x^2*z - 8*g*t*x*z + 128*g*x^5*z - 416*g*x^4*z + 288*g*x^3*z - 56*g*x^2*z - t^3 + 4*t^2*x^2 + 2*t^2*x + 16*t*x^4 - 48*t*x^3 + 20*t*x^2 - 64*x^6 + 160*x^5 - 112*x^4 + 24*x^3;
      0,-4*g^2*z + t*z - 4*x^2*z + 2*x*z,-16*g^4 - 64*g^3*x*z + 16*g^3*z + 16*g*t*x*z - 4*g*t*z - 64*g*x^3*z + 48*g*x^2*z - 8*g*x*z + t^2 - 8*t*x^2 + 4*t*x + 16*x^4 - 16*x^3 + 4*x^2,-128*g^6*z - 128*g^5*x + 32*g^5 + 32*g^4*t*z - 640*g^4*x^2*z + 320*g^4*x*z - 48*g^4*z + 8*g^2*t^2*z + 128*g^2*t*x^2*z - 64*g^2*t*x*z + 12*g^2*t*z - 640*g^2*x^4*z + 640*g^2*x^3*z - 208*g^2*x^2*z + 24*g^2*x*z + 8*g*t^2*x - 2*g*t^2 - 64*g*t*x^3 + 48*g*t*x^2 - 8*g*t*x + 128*g*x^5 - 160*g*x^4 + 64*g*x^3 - 8*g*x^2 - 2*t^3*z + 8*t^2*x^2*z - 4*t^2*x*z + 32*t*x^4*z - 32*t*x^3*z + 8*t*x^2*z - 128*x^6*z + 192*x^5*z - 96*x^4*z + 16*x^3*z;
      0,0,-16*g^4*z + t^2*z - 8*t*x^2*z + 4*t*x*z + 16*x^4*z - 16*x^3*z + 4*x^2*z,-64*g^6 - 128*g^5*x*z + 32*g^5*z - 16*g^4*t + 64*g^4*x^2 - 32*g^4*x + 4*g^2*t^2 - 32*g^2*t*x^2 + 16*g^2*t*x + 64*g^2*x^4 - 64*g^2*x^3 + 16*g^2*x^2 + 8*g*t^2*x*z - 2*g*t^2*z - 64*g*t*x^3*z + 48*g*t*x^2*z - 8*g*t*x*z + 128*g*x^5*z - 160*g*x^4*z + 64*g*x^3*z - 8*g*x^2*z + t^3 - 12*t^2*x^2 + 6*t^2*x + 48*t*x^4 - 48*t*x^3 + 12*t*x^2 - 64*x^6 + 96*x^5 - 48*x^4 + 8*x^3]
  have hK : Div443.realKrylov (shifted x g t) (vector z) = K := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [K, Div443.realKrylov, vector, shifted, B, D, pow_succ,
        Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.one_apply] <;> ring
  rw [hK]
  norm_num [K, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix_apply, Fin.succAbove]
  dsimp [R, T, F, U, L, H]
  ring

public theorem vector_cyclic (x g t z : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) (hf : F x g t z ≠ 0) :
    (Div443.realKrylov (shifted x g t) (vector z)).det ≠ 0 := by
  rw [vector_krylov_det]
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr) (pow_ne_zero _ ht))
    (pow_ne_zero _ hf)

public theorem uStar_krylov_det (x g t z : ℝ) :
    (Div443.realKrylov (shifted x g t) (uStar x g t z)).det =
      (R x g t)^2*(T x g t)^2*(F x g t z)^2 := by
  have he := DoubleJordan.cyclicChange_krylov_det (shifted x g t)
    (DoubleJordan.nilpotentPart (shifted x g t) (d x g t))
    (shifted_nilpotent_sq_zero x g t)
    (DoubleJordan.nilpotentPart_commutes _ _) (vector z) 1
  simpa [DoubleJordan.cyclicChange, uStar, vector_krylov_det] using he

/-- Both unsquared factors are nonzero at the double eigenvalues. -/
public theorem vector_root_factors_ne_zero (x g t z : ℝ)
    (hd : 0 < d x g t) (ht : T x g t ≠ 0) (hf : F x g t z ≠ 0) :
    T x g t-2*g*(4*x-1)*z-Real.sqrt (d x g t)*z ≠ 0 ∧
    T x g t-2*g*(4*x-1)*z+Real.sqrt (d x g t)*z ≠ 0 := by
  have he :
      (T x g t-2*g*(4*x-1)*z-Real.sqrt (d x g t)*z)*
      (T x g t-2*g*(4*x-1)*z+Real.sqrt (d x g t)*z) =
      -T x g t*F x g t z := by
    calc
      _ = (T x g t-2*g*(4*x-1)*z)^2-(Real.sqrt (d x g t))^2*z^2 := by ring
      _ = -T x g t*F x g t z := by
        rw [Real.sq_sqrt hd.le, vector_factor_product]
  exact mul_ne_zero_iff.mp (he ▸ mul_ne_zero (neg_ne_zero.mpr ht) hf)

end Maxrank444.Real.ER2.O1.NilpotentBoundary
