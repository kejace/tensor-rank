module

public import Maxrank444.Real.ER2BranchIO1NilpotentBoundarySealed

/-! Secular signs and feedback data for the nilpotent O1 boundary. -/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O1.NilpotentBoundary
open Matrix Polynomial Filter
open scoped Topology
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

/-- The secular correction is a negative square at either double root. -/
public theorem uStar_secular_eval (x g t z lam : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) (hlam : lam^2 = d x g t) :
    (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
      (omegaEps x g t 0 *ᵥ uStar x g t z)).eval lam =
        -(R x g t)^2*(T x g t-2*g*(4*x-1)*z-lam*z)^2 := by
  have he := DoubleJordan.secularPolynomial_cyclicChange_eval (shifted x g t)
    (omegaEps x g t 0) (d x g t) lam 1 1 (vector z)
    (omegaEps_symmetrizes x g t 0 hr ht) (shifted_charpoly x g t) hlam
  simp only [map_one, Matrix.mul_one, DoubleJordan.cyclicChange, one_smul] at he
  change (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
    (omegaEps x g t 0 *ᵥ uStar x g t z)).eval lam = _ at he
  rw [he, Div443.eval_secularPolynomial, omegaEps_zero]
  simp [omega0, vector, shifted, B, D, Matrix.mulVec, dotProduct,
    Matrix.adjugate_fin_succ_eq_det_submatrix,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix_apply,
    Fin.succAbove, Matrix.scalar_apply, Matrix.diagonal_apply]
  field_simp [hr, ht]
  dsimp [R, T, H, L]
  ring

/-- Both endpoint secular values are strictly negative on the vector chart. -/
public theorem uStar_secular_neg (x g t z : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0)
    (hd : 0 < d x g t) (hf : F x g t z ≠ 0) :
    (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
      (omegaEps x g t 0 *ᵥ uStar x g t z)).eval (-Real.sqrt (d x g t)) < 0 ∧
    (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
      (omegaEps x g t 0 *ᵥ uStar x g t z)).eval (Real.sqrt (d x g t)) < 0 := by
  obtain ⟨hp, hm⟩ := vector_root_factors_ne_zero x g t z hd ht hf
  constructor
  · rw [uStar_secular_eval x g t z _ hr ht (by simpa using Real.sq_sqrt hd.le)]
    have hn : T x g t-2*g*(4*x-1)*z-(-Real.sqrt (d x g t))*z ≠ 0 := by
      simpa only [neg_mul, sub_neg_eq_add] using hm
    exact mul_neg_of_neg_of_pos (neg_neg_of_pos (sq_pos_of_ne_zero hr))
      (sq_pos_of_ne_zero hn)
  · rw [uStar_secular_eval x g t z _ hr ht (Real.sq_sqrt hd.le)]
    exact mul_neg_of_neg_of_pos (neg_neg_of_pos (sq_pos_of_ne_zero hr))
      (sq_pos_of_ne_zero hp)

/-- The limiting residual has the multiplication order used by absorption. -/
public theorem uStar_residual_zero (x g t z : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) (hf : F x g t z ≠ 0) :
    DoubleJordan.residualPath (shifted x g t) A (omegaEps x g t 0)
      (uStar x g t z) (vector z) 0 =
      (1-DoubleJordan.nilpotentPart (shifted x g t) (d x g t))*A := by
  have hv := vector_cyclic x g t z hr ht hf
  have hI : DoubleJordan.interpolationResidual (shifted x g t) A (vector z) = A := by
    simp [DoubleJordan.interpolationResidual, A_vector, Div443.krylovOperator]
  have he := DoubleJordan.residualPath_zero_cyclicChange
    (shifted x g t) A (omegaEps x g t 0)
    (DoubleJordan.nilpotentPart (shifted x g t) (d x g t))
    (shifted_nilpotent_sq_zero x g t) (DoubleJordan.nilpotentPart_commutes _ _)
    (vector z) hv 1
  simpa [DoubleJordan.cyclicChange, uStar, hI, Matrix.sub_mul] using he

/-- The residual cubic stays split and simple at small feedback, even though
its limiting middle root is zero. -/
public theorem eventually_uStar_residual_roots (x g t z : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) (hf : F x g t z ≠ 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), ∃ r0 r1 r2 : ℝ, r0 < r1 ∧ r1 < r2 ∧
      (DoubleJordan.residualPath (shifted x g t) A (omegaEps x g t 0)
        (uStar x g t z) (vector z) h).charpoly / X =
        (X-C r0)*(X-C r1)*(X-C r2) := by
  let C0 := DoubleJordan.residualPath (shifted x g t) A (omegaEps x g t 0)
    (uStar x g t z) (vector z)
  have hv0 : vector z ≠ 0 := by
    intro he
    have := congrFun he 0
    norm_num [vector] at this
  have hu : (Div443.realKrylov (shifted x g t) (uStar x g t z)).det ≠ 0 := by
    rw [uStar_krylov_det]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr) (pow_ne_zero _ ht))
      (pow_ne_zero _ hf)
  apply eventually_residual_factorization_allow_zero C0
    (fun h => (C0 h).charpoly.coeff 3) (fun h => (C0 h).charpoly.coeff 2)
    (fun h => (C0 h).charpoly.coeff 1)
    (DoubleJordan.residualPath_det_eq_zero _ _ _ _ _ hv0)
    (DoubleJordan.residualPath_charpoly_div_X _ _ _ _ _ hv0)
    (DoubleJordan.continuousAt_residualPath_coeff _ _ _ _ _ hu 3 (by omega))
    (DoubleJordan.continuousAt_residualPath_coeff _ _ _ _ _ hu 2 (by omega))
    (DoubleJordan.continuousAt_residualPath_coeff _ _ _ _ _ hu 1 (by omega))
  have he : C0 0 = (1-DoubleJordan.nilpotentPart (shifted x g t) (d x g t))*A :=
    uStar_residual_zero x g t z hr ht hf
  have hpoly : (C0 0).charpoly = X^4-C (4*(R x g t)^2*(T x g t)^2)*X^2 := by
    rw [he, base_residual_charpoly]
    ring
  rw [hpoly]
  simp only [DoubleJordan.cubicDiscriminant, Polynomial.coeff_sub,
    Polynomial.coeff_X_pow, Polynomial.coeff_C_mul]
  norm_num
  have hp : 0 < 4*(R x g t)^2*(T x g t)^2 := by positivity
  nlinarith [pow_pos hp 3]

/-- A single positive feedback parameter simultaneously opens the four double
roots and preserves the two cyclic generators and the residual roots. -/
public theorem exists_positive_feedback (x g t z : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0)
    (hd : 0 < d x g t) (hf : F x g t z ≠ 0) :
    ∃ h : ℝ, 0 < h ∧
      (Div443.realKrylov (DoubleJordan.feedbackPath (shifted x g t)
        (omegaEps x g t 0) (uStar x g t z) h) (uStar x g t z)).det ≠ 0 ∧
      (Div443.realKrylov (DoubleJordan.feedbackPath (shifted x g t)
        (omegaEps x g t 0) (uStar x g t z) h) (vector z)).det ≠ 0 ∧
      (∃ mu : Fin 4 → ℝ, Function.Injective mu ∧ ∀ i,
        (DoubleJordan.feedbackPath (shifted x g t) (omegaEps x g t 0)
          (uStar x g t z) h).charpoly.eval (mu i) = 0) ∧
      ∃ r0 r1 r2 : ℝ, r0 < r1 ∧ r1 < r2 ∧
        (DoubleJordan.residualPath (shifted x g t) A (omegaEps x g t 0)
          (uStar x g t z) (vector z) h).charpoly / X =
          (X-C r0)*(X-C r1)*(X-C r2) := by
  have hv := vector_cyclic x g t z hr ht hf
  have hu : (Div443.realKrylov (shifted x g t) (uStar x g t z)).det ≠ 0 := by
    rw [uStar_krylov_det]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr) (pow_ne_zero _ ht))
      (pow_ne_zero _ hf)
  obtain ⟨hm, hp⟩ := uStar_secular_neg x g t z hr ht hd hf
  have hroots := DoubleJordan.eventually_injective_feedback_roots (d x g t) hd
    (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
      (omegaEps x g t 0 *ᵥ uStar x g t z)) hm hp
  have hall : ∀ᶠ h in 𝓝[>] (0 : ℝ), 0 < h ∧
      (Div443.realKrylov (DoubleJordan.feedbackPath (shifted x g t)
        (omegaEps x g t 0) (uStar x g t z) h) (uStar x g t z)).det ≠ 0 ∧
      (Div443.realKrylov (DoubleJordan.feedbackPath (shifted x g t)
        (omegaEps x g t 0) (uStar x g t z) h) (vector z)).det ≠ 0 ∧
      (∃ mu : Fin 4 → ℝ, Function.Injective mu ∧ ∀ i,
        (DoubleJordan.feedbackPath (shifted x g t) (omegaEps x g t 0)
          (uStar x g t z) h).charpoly.eval (mu i) = 0) ∧
      ∃ r0 r1 r2 : ℝ, r0 < r1 ∧ r1 < r2 ∧
        (DoubleJordan.residualPath (shifted x g t) A (omegaEps x g t 0)
          (uStar x g t z) (vector z) h).charpoly / X =
          (X-C r0)*(X-C r1)*(X-C r2) := by
    filter_upwards [hroots.filter_mono nhdsWithin_le_nhds,
      (DoubleJordan.eventually_feedbackPath_cyclic _ _ _ _ hu).filter_mono nhdsWithin_le_nhds,
      (DoubleJordan.eventually_feedbackPath_cyclic (shifted x g t)
        (omegaEps x g t 0) (uStar x g t z) (vector z) hv).filter_mono nhdsWithin_le_nhds,
      (eventually_uStar_residual_roots x g t z hr ht hf).filter_mono nhdsWithin_le_nhds,
      self_mem_nhdsWithin] with h hroots hu hv hres hh
    refine ⟨hh, hu, hv, ?_, hres⟩
    obtain ⟨mu, hmu, he⟩ := hroots hh
    refine ⟨mu, hmu, ?_⟩
    intro i
    rw [DoubleJordan.feedbackPath_charpoly _ _ _ _ _ (shifted_charpoly x g t)]
    exact he i
  exact hall.exists

/-- The square-zero change applied to the continuing kernel vector. -/
public def uStarEps (x g t z eps : ℝ) : Fin 4 → ℝ :=
  (1+DoubleJordan.nilpotentPart (shifted x g t) (d x g t)) *ᵥ
    vectorEps x g t z eps

/-- The normalization pairing before feedback scaling. -/
public def sigmaEps (x g t z eps : ℝ) : ℝ :=
  (omegaEps x g t eps *ᵥ uStarEps x g t z eps) ⬝ᵥ vectorEps x g t z eps

public theorem uStarEps_zero (x g t z : ℝ) :
    uStarEps x g t z 0 = uStar x g t z := by
  rw [uStarEps, vectorEps_zero]
  rfl

public theorem continuousAt_vectorEps (x g t z : ℝ) (hr : R x g t ≠ 0) :
    ContinuousAt (vectorEps x g t z) 0 := by
  have hk : kappa x g t 0 ≠ 0 := by
    rw [kappa_zero]
    exact mul_ne_zero (by norm_num) hr
  have hc : Continuous (kappa x g t) := by
    unfold kappa skew omegaEps
    fun_prop
  unfold vectorEps
  fun_prop

public theorem continuousAt_uStarEps (x g t z : ℝ) (hr : R x g t ≠ 0) :
    ContinuousAt (uStarEps x g t z) 0 := by
  unfold uStarEps
  have hv := continuousAt_vectorEps x g t z hr
  fun_prop

public theorem sigmaEps_zero (x g t z : ℝ) :
    sigmaEps x g t z 0 =
      uStar x g t z ⬝ᵥ ((R x g t • omega0 x g t) *ᵥ vector z) := by
  rw [sigmaEps, uStarEps_zero, vectorEps_zero, omegaEps_zero]
  rw [dotProduct_comm, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
  simp only [Matrix.transpose_smul, omega0_symmetric]
  exact dotProduct_comm _ _

/-- The normalization denominator stays nonzero in a full neighborhood. -/
public theorem eventually_sigmaEps_ne_zero (x g t z : ℝ)
    (hr : R x g t ≠ 0) (hz : z ≠ 0)
    (hs : T x g t-2*g*(4*x-1)*z ≠ 0) :
    ∀ᶠ eps in 𝓝 (0 : ℝ), sigmaEps x g t z eps ≠ 0 := by
  have ho : Continuous (omegaEps x g t) := by unfold omegaEps; fun_prop
  have hu := continuousAt_uStarEps x g t z hr
  have hv := continuousAt_vectorEps x g t z hr
  have hc : ContinuousAt (sigmaEps x g t z) 0 := by
    unfold sigmaEps
    fun_prop
  exact hc.eventually_ne (by
    rw [sigmaEps_zero]
    exact sigma_ne_zero x g t z hr hz hs)

end Maxrank444.Real.ER2.O1.NilpotentBoundary
