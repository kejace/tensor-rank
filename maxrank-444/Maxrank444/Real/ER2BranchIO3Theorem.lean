module

public import Maxrank444.Real.ER2BranchIO3Sealed

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O3
open Matrix Polynomial Filter
open scoped Topology
set_option maxRecDepth 4000
set_option maxHeartbeats 4000000

/-- A symmetric companion symmetrizer is fixed by its first row. -/
public theorem hankel_of_companion_symmetrizer
    (H : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ)
    (hs : H.transpose = H) (hc : H * companion d = (companion d).transpose * H) :
    H = hankel d (H 0) := by
  have sym (i j : Fin 4) : H j i = H i j := congrFun (congrFun hs i) j
  have eqn (i j : Fin 4) := congrFun (congrFun hc i) j
  simp only [companion, Matrix.mul_apply, Fin.sum_univ_four,
    Matrix.transpose_apply] at eqn
  have h11 : H 1 1 = H 0 2 := by simpa using (eqn 0 1).symm
  have h12 : H 1 2 = H 0 3 := by simpa using (eqn 0 2).symm
  have h13 : H 1 3 = 2*d*H 0 2-d^2*H 0 0 := by
    have hh := eqn 0 3
    norm_num at hh
    linarith
  have h22 : H 2 2 = 2*d*H 0 2-d^2*H 0 0 := by
    have hh := eqn 1 2
    norm_num at hh
    linarith
  have h23 : H 2 3 = 2*d*H 0 3-d^2*H 0 1 := by
    have hh := eqn 1 3
    norm_num at hh
    rw [h12, sym 0 1] at hh
    linarith
  have h33 : H 3 3 = 2*d*(2*d*H 0 2-d^2*H 0 0)-d^2*H 0 2 := by
    have hh := eqn 2 3
    norm_num at hh
    rw [h22, sym 0 2] at hh
    linarith
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hankel, moments, h11, h12, h13, h22, h23, h33, sym 0 1,
      sym 0 2, sym 0 3, sym 1 2, sym 1 3, sym 2 3]

/-- Recover an original form from the first four Krylov moments. -/
public theorem transportedHankel_moment_matching
    (C M Om : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ)
    (hC : C.det ≠ 0) (hs : Om.transpose = Om)
    (hOm : Om*M = M.transpose*Om) (hMC : M*C = C*companion d) :
    transportedHankel C d ((C.transpose*Om*C) 0) = Om := by
  have hh : C.transpose*Om*C = hankel d ((C.transpose*Om*C) 0) := by
    apply hankel_of_companion_symmetrizer
    · simp only [transpose_mul, transpose_transpose, hs, Matrix.mul_assoc]
    · calc
        _ = C.transpose*Om*(C*companion d) := by simp only [Matrix.mul_assoc]
        _ = C.transpose*Om*(M*C) := by rw [hMC]
        _ = (M*C).transpose*Om*C := by
          simp only [transpose_mul, ← Matrix.mul_assoc]
          rw [Matrix.mul_assoc C.transpose Om M, hOm]
          simp only [Matrix.mul_assoc]
        _ = _ := by rw [hMC]; simp only [transpose_mul, Matrix.mul_assoc]
  rw [transportedHankel, ← hh]
  calc
    _ = (C⁻¹.transpose*C.transpose)*Om*(C*C⁻¹) := by
      simp only [Matrix.mul_assoc]
    _ = Om := by
      rw [← transpose_mul, Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.mpr hC)]
      simp

/-- The base Krylov frame intertwines the prescribed companion matrix. -/
public theorem base_krylov_companion (t : ℝ) (u : Fin 4 → ℝ) :
    Me t * Div443.realKrylov (Me t) u =
      Div443.realKrylov (Me t) u * companion ((lam t)^2) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Div443.realKrylov, Me, companion, pow_succ,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Matrix.one_apply] <;> ring

/-- The base moments recover the chosen invertible symmetrizer. -/
public theorem base_moment_matching (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    let C := Div443.realKrylov (Me t) (v t mu)
    transportedHankel C ((lam t)^2) ((C.transpose*Omega t mu*C) 0) = Omega t mu := by
  exact transportedHankel_moment_matching _ _ _ _
    (base_cyclic t mu ht ht1) (omega_transpose t mu)
    (omega_symmetrizes t mu ht ht1) (base_krylov_companion t _)

/-- The direction moments recover the fixed Pfaffian direction. -/
public theorem direction_moment_matching (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    let C := Div443.realKrylov (Me t) (v t mu)
    transportedHankel C ((lam t)^2) ((C.transpose*OmegaDir*C) 0) = OmegaDir := by
  exact transportedHankel_moment_matching _ _ _ _
    (base_cyclic t mu ht ht1) omegaDir_transpose
    (omegaDir_symmetrizes t) (base_krylov_companion t _)


/-- Only the even interpolation coefficients enter the adjugate-trace slope. -/
public theorem polynomial_residual_slope (t : ℝ) (c : Fin 4 → ℝ) :
    let Q := c 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + c 1 • Me t +
      c 2 • (Me t)^2 + c 3 • (Me t)^3
    (((A t-Q).adjugate)*((Me t)^2-(lam t)^2 • 1)).trace =
      4*lam t*u11 t*x21 t*((lam t)^2*c 2+c 0) := by
  simp [Me, A, ER2.eigenX, Matrix.trace, Matrix.diag,
    Matrix.adjugate_fin_succ_eq_det_submatrix, pow_succ,
    Matrix.mul_apply, Matrix.one_apply, smul_eq_mul,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
    Fin.succAbove]
  ring

/-- Kernel interpolation eliminates the even coefficients in the base slope. -/
public theorem base_residual_slope_chart (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    let B := DoubleJordan.interpolationResidual (Me t) (A t) (v t mu)
    (B.adjugate*((Me t)^2-(lam t)^2 • 1)).trace =
      lam t*u11 t*x21 t*(j21 t+x21 t*v t mu 0-4) := by
  dsimp only
  let c := (Div443.realKrylov (Me t) (v t mu))⁻¹ *ᵥ (A t *ᵥ v t mu)
  let Q := c 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + c 1 • Me t +
      c 2 • (Me t)^2 + c 3 • (Me t)^3
  have hB : DoubleJordan.interpolationResidual (Me t) (A t) (v t mu) = A t-Q := by
    simp [DoubleJordan.interpolationResidual, Div443.krylovOperator, Q, c,
      Fin.sum_univ_four]
  have hb := DoubleJordan.interpolationResidual_apply (Me t) (A t) (v t mu)
    (base_cyclic t mu ht ht1)
  rw [hB] at hb
  have h2 := congrFun hb 2
  have h3 := congrFun hb 3
  simp [Q, A, ER2.eigenX, Me, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    pow_succ, Matrix.one_apply,
    show v t mu 2 = 1 from rfl, show v t mu 3 = 2 from rfl] at h2 h3
  rw [hB]
  change (((A t-(c 0 • 1+c 1 • Me t+c 2 • (Me t)^2+c 3 • (Me t)^3)).adjugate)*
    ((Me t)^2-(lam t)^2 • 1)).trace = _
  rw [polynomial_residual_slope]
  linear_combination -(2*lam t*u11 t*x21 t)*h2 - (lam t*u11 t*x21 t)*h3

/-- The base H6 slope in the two transverse weight charts. -/
public theorem base_residual_slope (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    :
    let B := DoubleJordan.interpolationResidual (Me t) (A t) (v t mu)
    (B.adjugate*((Me t)^2-(lam t)^2 • 1)).trace = beta t*(2-mu/2) := by
  dsimp only
  rw [base_residual_slope_chart t mu ht ht1]
  rw [show v t mu 0 = (K t mu 1 2+K t mu 1 3*2)/K t mu 0 1 from
    by simp [v, DoubleJordan.kernelChart]]
  rw [skew_pivot]
  simp [K, Omega, A, ER2.eigenOmega, ER2.eigenX, Matrix.mul_apply,
    Fin.sum_univ_four, sPlus, sMinus, r12, rho2, lam, u11, x21,
    j11, j21, s0, beta]
  field_simp [ht.ne', (chartN_pos t).ne', sq_sub_one_ne t ht ht1]
  ring


/-- Explicit entries of the fourth slice after the shear and eigenframe. -/
public def fourthSlice (t x : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let n := chartN t
  let a := (t^4+6*t^2+1)*(4*n*x-n-2*t)*(4*n*x+n-2*t)/(4*(t^2-1)*n^3)
  let b := (-t^4+8*t*n*x-6*t^2-1)*(t^4+8*t*n*x-2*t^2+1)/(8*t*n^3)
  let c := n*(t^4+6*t^2+1)/(32*t^2*(t^2-1)^3)
  let d := n/(16*t*(t^2-1)^2)
  let f := -(t^4+8*t*n*x-2*t^2+1)*
    (t^8+24*t^7*x-28*t^6+104*t^5*x-74*t^4+104*t^3*x-28*t^2+24*t*x+1)/
    (8*t*(t^2-1)^2*n^3)
  let k := -n*(t^2+3)*(3*t^2+1)/(16*t*(t^2-1)^4)
  let l := -8*t*(t^2-1)^2*(-t^4+8*t*n*x-6*t^2-1)*
    (t^4+8*t*n*x-2*t^2+1)/n^5
  let m := -(-t^4+8*t*n*x-6*t^2-1)*
    (-t^8+24*t^7*x+4*t^6+104*t^5*x-6*t^4+104*t^3*x+4*t^2+24*t*x-1)/
    (8*t*(t^2-1)^2*n^3)
  !![a,b,c,d; f,-a,k,-c; 0,0,a,b; l,0,m,-a]

/-- The fourth slice intertwines with the same combined frame as the first pair. -/
public theorem fourthSlice_intertwines (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    er2Z x (g t) (e t) (w t)*S t x*P t = S t x*P t*fourthSlice t x := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [fourthSlice, S, P, Tframe, N0, er2Z, ER2.er2M, Matrix.of_apply,
      pow_two, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_four, Matrix.one_apply,
      e, h, w, g, lam, beta] <;>
    field_simp [ht.ne', (chartN_pos t).ne', sq_sub_one_ne t ht ht1] <;>
    dsimp [chartN] <;> ring

/-- Remove the inverse matrices from the fourth slice. -/
public theorem D_eq_fourthSlice (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    D t x = fourthSlice t x := by
  have hiS := Matrix.nonsing_inv_mul (S t x) (by simp [shear_det])
  have hiP := Matrix.nonsing_inv_mul (P t) (isUnit_iff_ne_zero.mpr (frame_det_ne t ht ht1))
  calc
    D t x = (P t)⁻¹*(S t x)⁻¹*(er2Z x (g t) (e t) (w t)*S t x*P t) := by
      simp only [D, Matrix.mul_assoc]
    _ = (P t)⁻¹*(S t x)⁻¹*(S t x*P t*fourthSlice t x) := by
      rw [fourthSlice_intertwines t x ht ht1]
    _ = fourthSlice t x := by
      simp only [← Matrix.mul_assoc, Matrix.mul_assoc (P t)⁻¹ (S t x)⁻¹ (S t x),
        hiS, Matrix.mul_one, hiP, Matrix.one_mul]

/-- The base polarization identity in the O3 chart. -/
public theorem base_polarization (t x mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu ≠ 0) :
    Div443.pfaffian (K t mu+(Omega t mu*D t x-(D t x).transpose*Omega t mu))-
      Div443.pfaffian (K t mu)-
      Div443.pfaffian (Omega t mu*D t x-(D t x).transpose*Omega t mu) =
      -8*t*(t^2-1)^10*(mu*positiveCoefficient t x+constantCoefficient t x)/(chartN t)^11 := by
  rw [D_eq_fourthSlice t x ht ht1]
  simp [Div443.pfaffian, K, Omega, A, ER2.eigenOmega, ER2.eigenX,
    fourthSlice, Matrix.mul_apply, Fin.sum_univ_four, sPlus, sMinus, s0,
    r12, rho2, beta, j11, j21, x21, positiveCoefficient, constantCoefficient]
  field_simp [ht.ne', (chartN_pos t).ne', sq_sub_one_ne t ht ht1, hmu]
  dsimp [chartN]
  ring


/-- H6 is nonzero for each of the two admissible weights. -/
public theorem base_residual_slope_ne (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu = 1 ∨ mu = 2) :
    let B := DoubleJordan.interpolationResidual (Me t) (A t) (v t mu)
    (B.adjugate*((Me t)^2-(lam t)^2 • 1)).trace ≠ 0 := by
  dsimp only
  rw [base_residual_slope t mu ht ht1]
  exact slope_ne t mu ht ht1 hmu

/-- The base residual admits a nonvanishing adjugate trace after a unipotent change. -/
public theorem base_exists_adjugate_trace (t mu : ℝ) (ht : 0 < t) (ht1 : t ≠ 1)
    (hmu : mu = 1 ∨ mu = 2) :
    let B := DoubleJordan.interpolationResidual (Me t) (A t) (v t mu)
    let N := (Me t)^2-(lam t)^2 • 1
    ∃ s : ℝ, (B-s • (N*B)).adjugate.trace ≠ 0 := by
  exact DoubleJordan.exists_e3_ne_zero_q1 _ _ _ (base_characteristic t)
    (base_residual_slope_ne t mu ht ht1 hmu)

/-- The Pfaffian root and a kernel generator can be continued together. -/
public theorem local_skew_kernel_continuation
    {F G : ℝ → Matrix (Fin 4) (Fin 4) ℝ}
    (hF : ContinuousAt F 0) (hG : ContinuousAt G 0)
    (hsk : ∀ z r : ℝ, (F z+r • G z).transpose = -(F z+r • G z))
    (hz : Div443.pfaffian (F 0) = 0)
    (hl : Div443.pfaffian (F 0+G 0)-Div443.pfaffian (F 0)-
      Div443.pfaffian (G 0) ≠ 0) (hp : F 0 0 1 ≠ 0) :
    ∃ (rho : ℝ → ℝ) (u : ℝ → Fin 4 → ℝ),
      ContinuousAt rho 0 ∧ rho 0 = 0 ∧ ContinuousAt u 0 ∧
      u 0 = DoubleJordan.kernelChart (F 0 0 1) (F 0 0 2) (F 0 0 3)
        (F 0 1 2) (F 0 1 3) 1 2 ∧
      ∀ᶠ z in 𝓝 (0 : ℝ),
        (F z+rho z • G z) 0 1 ≠ 0 ∧
        Div443.pfaffian (F z+rho z • G z) = 0 ∧
        (F z+rho z • G z) *ᵥ u z = 0 := by
  obtain ⟨rho, hr, hr0, he⟩ := pfaffian_continuation hF hG hz hl
  let H := fun z => F z+rho z • G z
  have hH : ContinuousAt H 0 := hF.add (hr.smul hG)
  have hH0 : H 0 = F 0 := by simp [H, hr0]
  have entry (i j : Fin 4) : ContinuousAt (fun z => H z i j) 0 :=
    (continuous_apply j).continuousAt.comp ((continuous_apply i).continuousAt.comp hH)
  have hp0 : H 0 0 1 ≠ 0 := by rwa [hH0]
  let u := fun z => DoubleJordan.kernelChart (H z 0 1) (H z 0 2) (H z 0 3)
    (H z 1 2) (H z 1 3) 1 2
  have hu : ContinuousAt u 0 := continuousAt_kernel_chart
    (entry 0 1) (entry 0 2) (entry 0 3) (entry 1 2) (entry 1 3) hp0
  refine ⟨rho, u, hr, hr0, hu, ?_, ?_⟩
  · simp only [u, hH0]
  · filter_upwards [he, (entry 0 1).eventually_ne hp0] with z hpf hpz
    refine ⟨hpz, hpf, ?_⟩
    have hchart : H z = DoubleJordan.skewCoordinates
        (H z 0 1) (H z 0 2) (H z 0 3) (H z 1 2) (H z 1 3) (H z 2 3) := by
      have hs := hsk z (rho z)
      have hs' (i j : Fin 4) : H z j i = -H z i j := congrFun (congrFun hs i) j
      ext i j
      fin_cases i <;> fin_cases j <;> simp [DoubleJordan.skewCoordinates] <;>
        linarith [hs' 0 0, hs' 1 1, hs' 2 2, hs' 3 3, hs' 0 1, hs' 0 2,
          hs' 0 3, hs' 1 2, hs' 1 3, hs' 2 3]
    change H z *ᵥ DoubleJordan.kernelChart _ _ _ _ _ 1 2 = 0
    rw [hchart]
    apply kernel_chart_apply _ _ _ _ _ _ hpz
    rwa [← hchart]


/-- One of the two weights satisfies both base transversality and H6. -/
public theorem exists_base_transverse_weight (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    ∃ mu : ℝ, (mu = 1 ∨ mu = 2) ∧
      Div443.pfaffian (K t mu+(Omega t mu*D t x-(D t x).transpose*Omega t mu))-
        Div443.pfaffian (K t mu)-
        Div443.pfaffian (Omega t mu*D t x-(D t x).transpose*Omega t mu) ≠ 0 ∧
      let B := DoubleJordan.interpolationResidual (Me t) (A t) (v t mu)
      (B.adjugate*((Me t)^2-(lam t)^2 • 1)).trace ≠ 0 := by
  obtain ⟨mu, hmu, hc⟩ := exists_transverse_weight t x ht ht1
  have hm0 : mu ≠ 0 := by rcases hmu with rfl | rfl <;> norm_num
  refine ⟨mu, hmu, ?_, base_residual_slope_ne t mu ht ht1 hmu⟩
  rw [base_polarization t x mu ht ht1 hm0]
  exact div_ne_zero (mul_ne_zero
    (mul_ne_zero (mul_ne_zero (by norm_num) ht.ne')
      (pow_ne_zero _ (sq_sub_one_ne t ht ht1))) hc)
    (pow_ne_zero _ (chartN_pos t).ne')

end Maxrank444.Real.ER2.O3
