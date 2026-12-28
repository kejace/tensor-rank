module

public import Maxrank444.Real.DoubleJordanTheoremTRank8
import Mathlib.Tactic

/-!+One-sided assembly for the unnormalized double-Jordan residual.

The results below isolate the singular normalization from the continuous
residual. They do not assert the implication from the six algebraic
hypotheses of R55 to the matrix and frame data used in assembly.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter
open scoped Topology

/-- Scalar multiplication of the matrix scales the argument of its
characteristic polynomial, with the fourth power of the scalar. -/
public theorem eval_charpoly_smul_four
    (B : Matrix (Fin 4) (Fin 4) ℝ) (c x : ℝ) :
    (c • B).charpoly.eval (c * x) = c ^ 4 * B.charpoly.eval x := by
  rw [Matrix.eval_charpoly, Matrix.eval_charpoly]
  have hs : Matrix.scalar (Fin 4) (c * x) - c • B =
      c • (Matrix.scalar (Fin 4) x - B) := by
    ext i j
    by_cases hij : i = j <;> simp [Matrix.scalar_apply, hij, mul_sub]
  rw [hs, Matrix.det_smul]
  rfl

/-- Exact scaling of a residual factorization. The scalar may be negative.
No continuity of the scaled matrix is required. -/
public theorem charpoly_smul_root_factorization
    (B : Matrix (Fin 4) (Fin 4) ℝ) (c r₀ r₁ r₂ : ℝ)
    (hc : c ≠ 0) (hdet : B.det = 0)
    (hf : B.charpoly / X = (X-C r₀)*(X-C r₁)*(X-C r₂)) :
    (c • B).charpoly =
      X * ((X-C (c*r₀))*(X-C (c*r₁))*(X-C (c*r₂))) := by
  have hzero : B.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hs : Matrix.scalar (Fin 4) (0 : ℝ) - B = -B := by
      simp [Matrix.scalar]
    rw [hs, Matrix.det_neg, hdet, mul_zero]
  have hB : B.charpoly = X * ((X-C r₀)*(X-C r₁)*(X-C r₂)) := by
    rw [← hf]
    exact (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero
      (Polynomial.X_dvd_iff.mpr hzero)).symm
  apply Polynomial.funext
  intro x
  have hs := eval_charpoly_smul_four B c (x / c)
  rw [mul_div_cancel₀ x hc, hB] at hs
  simp only [eval_mul, eval_X, eval_sub, eval_C] at hs ⊢
  rw [hs]
  field_simp

/-- The ordered residual roots reverse order for a negative scalar. -/
public theorem residual_factorization_smul
    (B : Matrix (Fin 4) (Fin 4) ℝ) (c : ℝ) (hc : c ≠ 0)
    (hdet : B.det = 0)
    (hf : ∃ x y z : ℝ, x < y ∧ y < z ∧
      B.charpoly / X = (X-C x)*(X-C y)*(X-C z)) :
    ∃ x y z : ℝ, x < y ∧ y < z ∧
      (c • B).charpoly / X = (X-C x)*(X-C y)*(X-C z) := by
  obtain ⟨x, y, z, hxy, hyz, hp⟩ := hf
  have hs := charpoly_smul_root_factorization B c x y z hc hdet hp
  have he : (c • B).charpoly / X =
      (X-C (c*x))*(X-C (c*y))*(X-C (c*z)) := by
    rw [hs, mul_div_cancel_left₀ _ Polynomial.X_ne_zero]
  rcases lt_or_gt_of_ne hc with hn | hn
  · refine ⟨c*z, c*y, c*x, mul_lt_mul_of_neg_left hyz hn,
      mul_lt_mul_of_neg_left hxy hn, ?_⟩
    rw [he]
    ring
  · exact ⟨c*x, c*y, c*z, mul_lt_mul_of_pos_left hxy hn,
      mul_lt_mul_of_pos_left hyz hn, he⟩

/-- Cyclicity survives multiplication of its generator by a nonzero scalar. -/
public theorem realKrylov_scale_columns
    (F : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) (a : ℝ) :
    Div443.realKrylov F (a • u) = a • Div443.realKrylov F u := by
  ext i j
  simp [Div443.realKrylov, Matrix.mulVec_smul]

/-- A nonzero scaling preserves the determinant condition. -/
public theorem realKrylov_smul_det_ne_zero
    (F : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) (a : ℝ)
    (ha : a ≠ 0) (hu : (Div443.realKrylov F u).det ≠ 0) :
    (Div443.realKrylov F (a • u)).det ≠ 0 := by
  rw [realKrylov_scale_columns, Matrix.det_smul]
  exact mul_ne_zero (pow_ne_zero _ ha) hu

/-- The polynomial definition of the Krylov interpolant has degree minus
one in its cyclic generator and degree one in its image. -/
public theorem krylovOperator_scale_generator_image
    (F : Matrix (Fin 4) (Fin 4) ℝ) (u w : Fin 4 → ℝ)
    (a b : ℝ) (ha : a ≠ 0) (hu : (Div443.realKrylov F u).det ≠ 0) :
    Div443.krylovOperator F (a • u) (b • w) =
      (b / a) • Div443.krylovOperator F u w := by
  symm
  apply Div443.krylovOperator_unique F _ (a • u) (b • w)
    (realKrylov_smul_det_ne_zero F u a ha hu)
  · rw [Matrix.smul_mul, Matrix.mul_smul,
      Div443.krylovOperator_commutes F F u w rfl]
  · rw [Matrix.mulVec_smul, Matrix.smul_mulVec,
      Div443.krylovOperator_apply F u w hu, smul_smul]
    congr 1
    field_simp

/-- Homogeneity of the actual residual, including its second interpolant. -/
public theorem krylov_residual_scale
    (F A : Matrix (Fin 4) (Fin 4) ℝ) (u w : Fin 4 → ℝ)
    (a b : ℝ) (ha : a ≠ 0) (hu : (Div443.realKrylov F u).det ≠ 0) :
    Div443.krylovOperator F (a • u) (b • w) * A -
      Div443.krylovOperator F (a • u) (A *ᵥ (b • w)) =
    (b / a) • (Div443.krylovOperator F u w * A -
      Div443.krylovOperator F u (A *ᵥ w)) := by
  rw [Matrix.mulVec_smul,
    krylovOperator_scale_generator_image F u w a b ha hu,
    krylovOperator_scale_generator_image F u (A *ᵥ w) a b ha hu,
    Matrix.smul_mul, smul_sub]

/-- Positive feedback has the prescribed unnormalized rank-one expression. -/
public theorem sqrt_feedback_identity
    (M Om : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ)
    (h : ℝ) (hh : 0 < h) :
    M - vecMulVec (Real.sqrt h • u) (Om *ᵥ (Real.sqrt h • u)) =
      M - h • vecMulVec u (Om *ᵥ u) := by
  rw [Matrix.mulVec_smul, Matrix.vecMulVec_smul, Matrix.smul_vecMulVec,
    smul_smul, ← pow_two, Real.sq_sqrt hh.le]

/-- The normalization is imposed only at positive feedback. -/
public theorem sqrt_feedback_normalization
    (Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (h : ℝ) (hh : 0 < h) (hs : (Om *ᵥ u) ⬝ᵥ v ≠ 0) :
    (Om *ᵥ (Real.sqrt h • u)) ⬝ᵥ
      ((1 / (Real.sqrt h * ((Om *ᵥ u) ⬝ᵥ v))) • v) = 1 := by
  rw [Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul]
  simp only [smul_eq_mul]
  field_simp [ne_of_gt (Real.sqrt_pos.mpr hh), hs]

/-- The normalization of the residual has the singular scalar 1/(h sigma).
Only the unnormalized residual should be used in continuity arguments. -/
public theorem sqrt_feedback_residual_scale
    (F A Om : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (h : ℝ) (hh : 0 < h) (hs : (Om *ᵥ u) ⬝ᵥ v ≠ 0)
    (hu : (Div443.realKrylov F u).det ≠ 0) :
    Div443.krylovOperator F (Real.sqrt h • u)
        ((1 / (Real.sqrt h * ((Om *ᵥ u) ⬝ᵥ v))) • v) * A -
      Div443.krylovOperator F (Real.sqrt h • u)
        (A *ᵥ ((1 / (Real.sqrt h * ((Om *ᵥ u) ⬝ᵥ v))) • v)) =
    (1 / (h * ((Om *ᵥ u) ⬝ᵥ v))) •
      (Div443.krylovOperator F u v * A -
        Div443.krylovOperator F u (A *ᵥ v)) := by
  rw [krylov_residual_scale F A u v _ _ (ne_of_gt (Real.sqrt_pos.mpr hh)) hu]
  congr 1
  have hr := Real.sq_sqrt hh.le
  field_simp
  nlinarith

/-- A one-sided assembly lemma with continuous coefficients of the
unnormalized residual. All normalization and frame conditions are required
only in the right-hand punctured neighborhood. -/
public theorem hasRankLe_eight_of_one_sided_residual_data
    (M A D Om : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) (hd : 0 < d)
    (q : ℝ[X]) (hm : q.eval (-Real.sqrt d) < 0)
    (hp : q.eval (Real.sqrt d) < 0)
    (u w k : ℝ → (Fin 4 → ℝ))
    (R : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (scale b c e : ℝ → ℝ)
    (hOm : Om.transpose = Om) (hOm0 : Om.det ≠ 0)
    (hM : M.transpose * Om = Om * M)
    (hb : ContinuousAt b 0) (hc : ContinuousAt c 0) (he : ContinuousAt e 0)
    (hdisc : 0 < cubicDiscriminant (b 0) (c 0) (e 0)) (he0 : e 0 ≠ 0)
    (hdet : ∀ h, (R h).det = 0)
    (hpoly : ∀ h, (R h).charpoly / X =
      X^3 + C (b h)*X^2 + C (c h)*X + C (e h))
    (hF : ∀ᶠ h in 𝓝[>] (0 : ℝ),
      (M-vecMulVec (u h) (Om *ᵥ u h)).charpoly = feedbackPolynomial d h q)
    (hscale : ∀ᶠ h in 𝓝[>] (0 : ℝ), scale h ≠ 0 ∧
      Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (w h)*A -
        Div443.krylovOperator (M-vecMulVec (u h) (Om *ᵥ u h)) (u h) (A *ᵥ w h) =
        scale h • R h)
    (hdata : ∀ᶠ h in 𝓝[>] (0 : ℝ),
      (Div443.realKrylov (M-vecMulVec (u h) (Om *ᵥ u h)) (u h)).det ≠ 0 ∧
      (Div443.realKrylov (M-vecMulVec (u h) (Om *ᵥ u h)) (w h)).det ≠ 0 ∧
      (Om *ᵥ u h) ⬝ᵥ w h = 1 ∧
      (Om*A-A.transpose*Om) *ᵥ w h = 0 ∧
      (Om*A-A.transpose*Om) *ᵥ k h = 0 ∧
      k h ⬝ᵥ ((Om*D-D.transpose*Om) *ᵥ w h) ≠ 0 ∧
      ∃ a b0 : Fin 4 → ℝ, (Om *ᵥ u h) ⬝ᵥ a = 0 ∧
        (Om *ᵥ u h) ⬝ᵥ b0 = 0 ∧
        Matrix.det (![w h,k h,a,b0] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
        a ⬝ᵥ ((Om*A-A.transpose*Om) *ᵥ b0) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
  have hroots := (eventually_injective_feedback_roots d hd q hm hp).filter_mono
    (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))
  have hres := (eventually_residual_factorization R b c e hdet hpoly
    hb hc he hdisc he0).filter_mono (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))
  have hall : ∀ᶠ h in 𝓝[>] (0 : ℝ),
      HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
    filter_upwards [hroots, hres, hF, hscale, hdata, self_mem_nhdsWithin] with
      h hr hs hf hsc ht hpos
    obtain ⟨mu, hmu, hmuRoots⟩ := hr hpos
    obtain ⟨hu, hw, hn, hker, hk, htrans, hcomp⟩ := ht
    apply hasRankLe_eight_of_root_and_frame_data Om M A D (u h) (w h) (k h) mu
      hOm hOm0 hM hmu (by rw [hf]; exact hmuRoots) hu hw hn hker hk htrans hcomp
    rw [hsc.2]
    exact residual_factorization_smul (R h) (scale h) hsc.1 (hdet h) hs
  obtain ⟨_, hh⟩ := hall.exists
  exact hh

/-- The square-zero change is available for every real polynomial direction,
including the constant direction used by the branch applications. -/
public theorem polynomial_jordanDirection_sq_zero
    (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) (q : ℝ[X])
    (hchi : M.charpoly = (X^2-C d)^2) :
    (nilpotentPart M d * aeval M q) *
      (nilpotentPart M d * aeval M q) = 0 := by
  have hn : nilpotentPart M d = aeval M (X^2-C d) := by
    simp [nilpotentPart, Algebra.algebraMap_eq_smul_one]
  calc
    _ = aeval M (((X^2-C d)*q)*((X^2-C d)*q)) := by
      simp only [map_mul, hn]
    _ = aeval M ((X^2-C d)^2*q^2) := by congr 1; ring
    _ = 0 := by
      rw [map_mul, ← hchi, Matrix.aeval_self_charpoly, zero_mul]

/-- The affine trace formula used in the nonvanishing condition of R55. -/
public theorem adjugate_trace_cyclicChange
    (B L : Matrix (Fin 4) (Fin 4) ℝ) (s : ℝ) :
    (B.adjugate * cyclicChange L s).trace =
      B.adjugate.trace + s * (B.adjugate * L).trace := by
  simp [cyclicChange, Matrix.mul_add, Matrix.trace_add,
    Matrix.trace_smul]

/-- A nonzero slope suffices for the affine trace nonvanishing condition.
This argument uses either zero or one as its parameter. -/
public theorem exists_adjugate_trace_cyclicChange_ne_zero
    (B L : Matrix (Fin 4) (Fin 4) ℝ)
    (hslope : (B.adjugate * L).trace ≠ 0) :
    ∃ s : ℝ, (B.adjugate * cyclicChange L s).trace ≠ 0 := by
  by_cases hzero : B.adjugate.trace = 0
  · refine ⟨1, ?_⟩
    simpa [adjugate_trace_cyclicChange, hzero] using hslope
  · refine ⟨0, ?_⟩
    simpa [adjugate_trace_cyclicChange] using hzero

end Maxrank444.Real.DoubleJordan
