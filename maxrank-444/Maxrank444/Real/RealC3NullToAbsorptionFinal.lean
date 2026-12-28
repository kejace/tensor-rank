module

public import Maxrank444.Real.RealC3NullToAbsorptionBridge

/-!
Explicit null-cone perturbation and algebraic prerequisites for absorption.
The neighborhood perturbation, secular quadratic and its two real roots,
feedback characteristic identity, and feedback cyclicity are proved here.
The four-root feedback construction, residual asymptotic and boundary
factorization, and simultaneous kernel cyclicity are still required for the
null-witness rank implication. That implication is not declared in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 1200000

public theorem null_feedback_krylov_det (M : Matrix (Fin 4) (Fin 4) ℝ)
    (u h : Fin 4 → ℝ) :
    (Div443.realKrylov (M - vecMulVec u h) u).det =
      (Div443.realKrylov M u).det := by
  let q₀ := h ⬝ᵥ u
  let q₁ := h ⬝ᵥ (M *ᵥ u)
  let q₂ := h ⬝ᵥ (M *ᵥ (M *ᵥ u))
  let Q : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, -q₀, q₀^2-q₁, -q₀^3+2*q₀*q₁-q₂;
       0, 1, -q₀, q₀^2-q₁; 0, 0, 1, -q₀; 0, 0, 0, 1]
  have hf : Div443.realKrylov (M - vecMulVec u h) u =
      Div443.realKrylov M u * Q := by
    ext i j
    fin_cases j <;>
      simp [Div443.realKrylov, Q, Matrix.mul_apply, Fin.sum_univ_four,
        pow_succ', ← Matrix.mulVec_mulVec, Matrix.sub_mulVec,
        Matrix.vecMulVec_mulVec, Matrix.mulVec_sub, Matrix.mulVec_smul,
        q₀, q₁, q₂] <;> ring
  have hQ : Q.det = 1 := by
    norm_num [Q, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove]
  rw [hf, Matrix.det_mul, hQ, mul_one]



/-- Feedback preserves the Krylov determinant, with the exact scale factor. -/
public theorem null_feedback_scaled_krylov_det (M Ω : SliceMatrix)
    (v : SliceVector) (L : ℝ) :
    (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) (L • v)).det =
      L ^ 4 * (Div443.realKrylov M v).det := by
  rw [null_feedback_krylov_det, Div443.realKrylov_smul, Matrix.det_smul]
  rfl


/-- The large-feedback characteristic polynomial identity. -/
public theorem null_feedback_charpoly (M Ω : SliceMatrix)
    (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0) (v : SliceVector) (L : ℝ) :
    (M - vecMulVec (L • v) (Ω *ᵥ (L • v))).charpoly =
      M.charpoly + C (L ^ 2) * Div443.secularPolynomial M v (Ω *ᵥ v) := by
  rw [Div443.charpoly_sub_vecMulVec M hn, Matrix.mulVec_smul,
    Div443.secularPolynomial_smul]


/-- Rationalized quadratic-form correction, regular even when `c = 0`. -/
def nullCorrection (a b c s : ℝ) : ℝ :=
  -a * s ^ 2 / (1 + b * s + Real.sqrt ((1 + b * s)^2 - c * a * s^2))

public theorem nullCorrection_zero (a b c : ℝ) : nullCorrection a b c 0 = 0 := by
  simp [nullCorrection]


public theorem nullCorrection_continuousAt (a b c : ℝ) :
    ContinuousAt (nullCorrection a b c) 0 := by
  unfold nullCorrection
  apply ContinuousAt.div
  · fun_prop
  · fun_prop
  · norm_num


/-- The explicit quadratic formula satisfies the null equation exactly. -/
public theorem nullCorrection_equation (a b c s : ℝ)
    (hd : 0 ≤ (1 + b * s)^2 - c * a * s^2)
    (hn : 1 + b * s + Real.sqrt ((1 + b * s)^2 - c * a * s^2) ≠ 0) :
    2 * nullCorrection a b c s + c * nullCorrection a b c s ^ 2 +
      2 * s * nullCorrection a b c s * b + s^2 * a = 0 := by
  have hs := Real.sq_sqrt hd
  have alg (A B c d : ℝ) (he : d^2 = B^2-c*A) (hne : B+d ≠ 0) :
      2*B*(-A/(B+d)) + c*(-A/(B+d))^2 + A = 0 := by
    field_simp [hne]
    nlinarith [congrArg (fun x : ℝ => A*x) he]
  convert alg (a*s^2) (1+b*s) c _ (by nlinarith [hs]) hn using 1
  unfold nullCorrection
  ring


/-- The quadratic formula is valid on a whole neighborhood of zero. -/
public theorem nullCorrection_eventually_equation (a b c : ℝ) :
    ∀ᶠ s in 𝓝 (0 : ℝ),
      2 * nullCorrection a b c s + c * nullCorrection a b c s ^ 2 +
        2 * s * nullCorrection a b c s * b + s^2 * a = 0 := by
  have hd : ContinuousAt (fun s : ℝ => (1 + b*s)^2 - c*a*s^2) 0 := by fun_prop
  have hn : ContinuousAt (fun s : ℝ =>
      1 + b*s + Real.sqrt ((1 + b*s)^2 - c*a*s^2)) 0 := by fun_prop
  filter_upwards [hd.eventually (lt_mem_nhds (show (0 : ℝ) < (1 + b*0)^2 - c*a*0^2 by norm_num)),
    hn.eventually (lt_mem_nhds (show (0 : ℝ) < 1 + b*0 + Real.sqrt ((1 + b*0)^2 - c*a*0^2) by norm_num))] with s hs ht
  exact nullCorrection_equation a b c s hs.le ht.ne'


/-- Independent normals admit the two prescribed perturbation directions. -/
public theorem null_directions_of_independent (n m : SliceVector)
    (hind : ∀ a b : ℝ, a • n + b • m = 0 → a = 0 ∧ b = 0) :
    ∃ d₁ d₂ : SliceVector, n ⬝ᵥ d₁ = 0 ∧ m ⬝ᵥ d₁ = -1 ∧ n ⬝ᵥ d₂ = 1 := by
  have hn : n ≠ 0 := by
    intro hz
    have := hind 1 0 (by simp [hz])
    norm_num at this
  obtain ⟨i, hi⟩ : ∃ i, n i ≠ 0 := by
    by_contra h
    push Not at h
    exact hn (funext h)
  obtain ⟨j, hj⟩ : ∃ j, m j * n i - n j * m i ≠ 0 := by
    by_contra h
    push Not at h
    have he : (-m i) • n + n i • m = 0 := by
      ext j
      have := h j
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
      nlinarith
    exact hi (hind _ _ he).2
  refine ⟨(n j / (m j*n i-n j*m i)) • Pi.single i 1 -
      (n i / (m j*n i-n j*m i)) • Pi.single j 1,
    Pi.single i (n i)⁻¹, ?_, ?_, ?_⟩
  · simp only [dotProduct_sub, dotProduct_smul, dotProduct_single, mul_one,
      smul_eq_mul]
    ring
  · simp only [dotProduct_sub, dotProduct_smul, dotProduct_single, mul_one,
      smul_eq_mul]
    field_simp
    nlinarith
  · simp [dotProduct_single, hi]


private theorem null_pair_symm (Q : SliceMatrix) (hQ : Q.transpose = Q)
    (x y : SliceVector) : x ⬝ᵥ (Q *ᵥ y) = y ⬝ᵥ (Q *ᵥ x) := by
  simpa only [hQ] using (Matrix.dotProduct_transpose_mulVec Q x y)

private theorem null_quadratic_expand (Q : SliceMatrix) (hQ : Q.transpose = Q)
    (v a b : SliceVector) (s t : ℝ) :
    (v + s • a + t • b) ⬝ᵥ (Q *ᵥ (v + s • a + t • b)) =
      v ⬝ᵥ (Q *ᵥ v) + 2*s*(v ⬝ᵥ (Q *ᵥ a)) + 2*t*(v ⬝ᵥ (Q *ᵥ b)) +
      s^2*(a ⬝ᵥ (Q *ᵥ a)) + 2*s*t*(a ⬝ᵥ (Q *ᵥ b)) +
      t^2*(b ⬝ᵥ (Q *ᵥ b)) := by
  simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct,
    smul_dotProduct, dotProduct_add, dotProduct_smul, smul_eq_mul]
  rw [null_pair_symm Q hQ a v, null_pair_symm Q hQ b v,
    null_pair_symm Q hQ b a]
  ring

/-- Explicit null-cone curve, with no implicit-function theorem. -/
def nullCurve (Ω : SliceMatrix) (v a b : SliceVector) (s : ℝ) : SliceVector :=
  v + s • a + nullCorrection (a ⬝ᵥ (Ω *ᵥ a)) (a ⬝ᵥ (Ω *ᵥ b))
    (b ⬝ᵥ (Ω *ᵥ b)) s • b

public theorem nullCurve_continuousAt (Ω : SliceMatrix) (v a b : SliceVector) :
    ContinuousAt (nullCurve Ω v a b) 0 := by
  unfold nullCurve
  exact (continuousAt_const.add (continuousAt_id.smul continuousAt_const)).add
    ((nullCorrection_continuousAt _ _ _).smul continuousAt_const)


public theorem nullCurve_zero (Ω : SliceMatrix) (v a b : SliceVector) :
    nullCurve Ω v a b 0 = v := by
  simp [nullCurve, nullCorrection_zero]


public theorem nullCurve_eventually_null (Ω : SliceMatrix) (hΩ : Ω.transpose = Ω)
    (v a b : SliceVector) (hv : v ⬝ᵥ (Ω *ᵥ v) = 0)
    (ha : v ⬝ᵥ (Ω *ᵥ a) = 0) (hb : v ⬝ᵥ (Ω *ᵥ b) = 1) :
    ∀ᶠ s in 𝓝 (0 : ℝ),
      nullCurve Ω v a b s ⬝ᵥ (Ω *ᵥ nullCurve Ω v a b s) = 0 := by
  filter_upwards [nullCorrection_eventually_equation
    (a ⬝ᵥ (Ω *ᵥ a)) (a ⬝ᵥ (Ω *ᵥ b)) (b ⬝ᵥ (Ω *ᵥ b))] with s hs
  unfold nullCurve
  rw [null_quadratic_expand Ω hΩ, hv, ha, hb]
  nlinarith [hs]


/-- Along the explicit curve, a transverse first moment is negative to first order. -/
public theorem nullCurve_eventually_negative (Ω Q : SliceMatrix)
    (hQ : Q.transpose = Q) (v a b : SliceVector)
    (hv : v ⬝ᵥ (Q *ᵥ v) = 0) (ha : v ⬝ᵥ (Q *ᵥ a) = -1) :
    ∀ᶠ s in 𝓝 (0 : ℝ), 0 < s →
      nullCurve Ω v a b s ⬝ᵥ (Q *ᵥ nullCurve Ω v a b s) < 0 := by
  let α := a ⬝ᵥ (Ω *ᵥ a)
  let β := a ⬝ᵥ (Ω *ᵥ b)
  let γ := b ⬝ᵥ (Ω *ᵥ b)
  let f : ℝ → ℝ := fun s =>
    -α / (1 + β*s + Real.sqrt ((1+β*s)^2 - γ*α*s^2))
  have hf : ContinuousAt f 0 := by
    apply ContinuousAt.div continuousAt_const
    · fun_prop
    · norm_num
  have he (s : ℝ) : nullCorrection α β γ s = s^2 * f s := by
    unfold nullCorrection f
    ring
  let g : ℝ → ℝ := fun s => -2 + s *
    (2 * f s * (v ⬝ᵥ (Q *ᵥ b)) + a ⬝ᵥ (Q *ᵥ a) +
      2*s*f s*(a ⬝ᵥ (Q *ᵥ b)) + s^2*(f s)^2*(b ⬝ᵥ (Q *ᵥ b)))
  have hg : ContinuousAt g 0 := by
    unfold g
    fun_prop
  have hg0 : g 0 < 0 := by simp [g]
  filter_upwards [hg.eventually (gt_mem_nhds hg0)] with s hs hpos
  have heq : nullCurve Ω v a b s ⬝ᵥ (Q *ᵥ nullCurve Ω v a b s) = s * g s := by
    unfold nullCurve
    rw [null_quadratic_expand Q hQ, hv, ha]
    rw [show nullCorrection (a ⬝ᵥ (Ω *ᵥ a)) (a ⬝ᵥ (Ω *ᵥ b))
      (b ⬝ᵥ (Ω *ᵥ b)) s = s^2 * f s from he s]
    dsimp [g]
    ring
  rw [heq]
  exact mul_neg_of_pos_of_neg hpos hs


/-- The two prescribed directions at a nonzero null witness exist. -/
public theorem null_moment_directions (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (hself : M.transpose * Ω = Ω * M)
    (v : SliceVector) (hv : v ≠ 0) :
    ∃ a b : SliceVector, v ⬝ᵥ (Ω *ᵥ a) = 0 ∧
      v ⬝ᵥ ((Ω*M) *ᵥ a) = -1 ∧ v ⬝ᵥ (Ω *ᵥ b) = 1 := by
  obtain ⟨a, b, ha, ham, hb⟩ := null_directions_of_independent
    (Ω *ᵥ v) (Ω *ᵥ (M *ᵥ v))
    (null_moment_normals_independent Ω M hΩ0 hM v hv)
  refine ⟨a, b, ?_, ?_, ?_⟩
  · rw [null_pair_symm Ω hΩ, dotProduct_comm]
    exact ha
  · have hQ : (Ω*M).transpose = Ω*M := by
      rw [Matrix.transpose_mul, hΩ, hself]
    rw [null_pair_symm (Ω*M) hQ, ← Matrix.mulVec_mulVec, dotProduct_comm]
    exact ham
  · rw [null_pair_symm Ω hΩ, dotProduct_comm]
    exact hb


/-- Discriminant of the quadratic secular correction on the null cone. -/
def nullSecularDiscriminant (Ω M : SliceMatrix) (v : SliceVector) : ℝ :=
  (nullMoment Ω M v 2 + M.charpoly.coeff 3 * nullMoment Ω M v 1)^2 -
    4 * nullMoment Ω M v 1 * (nullMoment Ω M v 3 +
      M.charpoly.coeff 3 * nullMoment Ω M v 2 +
      M.charpoly.coeff 2 * nullMoment Ω M v 1)

public theorem nullMoment_continuous (Ω M : SliceMatrix) (j : ℕ) :
    Continuous (fun v => nullMoment Ω M v j) := by
  unfold nullMoment
  fun_prop


public theorem nullSecularDiscriminant_continuous (Ω M : SliceMatrix) :
    Continuous (nullSecularDiscriminant Ω M) := by
  unfold nullSecularDiscriminant nullMoment
  fun_prop


/-- The explicit null-cone perturbation retains negativity of the general
recurrence coefficient and gives a strictly positive secular discriminant. -/
public theorem exists_mu0_zero_mu1_neg_near (Ω M A B : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hself : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (v₀ : SliceVector) (h₀ : nullMoment Ω M v₀ 0 = 0)
    (h₁ : nullMoment Ω M v₀ 1 = 0) (h₂ : nullMoment Ω M v₀ 2 ≠ 0)
    (hη : realC3Eta M Ω A v₀ (B *ᵥ v₀) < 0)
    (U : Set SliceVector) (hU : U ∈ 𝓝 v₀) :
    ∃ v ∈ U, nullMoment Ω M v 0 = 0 ∧ nullMoment Ω M v 1 < 0 ∧
      nullSecularDiscriminant Ω M v > 0 ∧ realC3Eta M Ω A v (B *ᵥ v) < 0 := by
  have hv₀ := null_eta_neg_vector_ne_zero M Ω A v₀ (B *ᵥ v₀) hη
  obtain ⟨a, b, ha, ham, hb⟩ := null_moment_directions Ω M hΩ hΩ0 hM hself v₀ hv₀
  have hc : Tendsto (nullCurve Ω v₀ a b) (𝓝 0) (𝓝 v₀) := by
    simpa only [nullCurve_zero] using (nullCurve_continuousAt Ω v₀ a b).tendsto
  have he₀ : ∀ᶠ s in 𝓝 (0 : ℝ), nullMoment Ω M (nullCurve Ω v₀ a b s) 0 = 0 := by
    simpa only [nullMoment, pow_zero, Matrix.one_mulVec] using
      nullCurve_eventually_null Ω hΩ v₀ a b (by simpa [nullMoment] using h₀) ha hb
  have he₁ : ∀ᶠ s in 𝓝 (0 : ℝ), 0 < s →
      nullMoment Ω M (nullCurve Ω v₀ a b s) 1 < 0 := by
    have hQ : (Ω*M).transpose = Ω*M := by rw [Matrix.transpose_mul, hΩ, hself]
    simpa only [nullMoment, pow_one, Matrix.mulVec_mulVec] using
      nullCurve_eventually_negative Ω (Ω*M) hQ v₀ a b
        (by simpa [nullMoment, Matrix.mulVec_mulVec] using h₁) ham
  have hd₀ : 0 < nullSecularDiscriminant Ω M v₀ := by
    simpa [nullSecularDiscriminant, h₁] using sq_pos_of_ne_zero h₂
  have hd := ((nullSecularDiscriminant_continuous Ω M).continuousAt).eventually
    (lt_mem_nhds hd₀)
  have hgood : ∀ᶠ s in 𝓝 (0 : ℝ), 0 < s →
      ∃ v ∈ U, nullMoment Ω M v 0 = 0 ∧ nullMoment Ω M v 1 < 0 ∧
        nullSecularDiscriminant Ω M v > 0 ∧ realC3Eta M Ω A v (B *ᵥ v) < 0 := by
    filter_upwards [he₀, he₁, hc.eventually hU, hc.eventually hd,
      hc.eventually (null_eta_neg_eventually M Ω A B v₀ hη)] with s hs₀ hs₁ hsU hsd hsη hs
    exact ⟨_, hsU, hs₀, hs₁ hs, hsd, hsη⟩
  obtain ⟨ε, hε, he⟩ := Metric.eventually_nhds_iff.mp hgood
  apply he (y := ε/2) _ (half_pos hε)
  rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
  exact half_lt_self hε


/-- Exact secular quadratic on the null cone, with all Horner shifts. -/
public theorem null_secularPolynomial_eq (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0)
    (v : SliceVector) (h₀ : nullMoment Ω M v 0 = 0) :
    Div443.secularPolynomial M v (Ω *ᵥ v) =
      C (nullMoment Ω M v 1) * X^2 +
      C (nullMoment Ω M v 2 + M.charpoly.coeff 3 * nullMoment Ω M v 1) * X +
      C (nullMoment Ω M v 3 + M.charpoly.coeff 3 * nullMoment Ω M v 2 +
        M.charpoly.coeff 2 * nullMoment Ω M v 1) := by
  have he (k : ℕ) : Div443.secularMoment M v (Ω *ᵥ v) k = nullMoment Ω M v k := by
    unfold Div443.secularMoment nullMoment
    rw [← hΩ, Matrix.dotProduct_transpose_mulVec, dotProduct_comm, hΩ]
  rw [Div443.secularPolynomial_eq_moments M hn]
  simp only [he, h₀, mul_zero, add_zero, map_zero, zero_mul]
  ring


/-- Nonzero scale and the negative witness give feedback cyclicity. -/
public theorem null_feedback_cyclic (Ω M A : SliceMatrix) (v x : SliceVector)
    (hη : realC3Eta M Ω A v x < 0) (L : ℝ) (hL : L ≠ 0) :
    (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) (L • v)).det ≠ 0 := by
  rw [null_feedback_scaled_krylov_det]
  exact mul_ne_zero (pow_ne_zero 4 hL) (null_eta_neg_cyclic M Ω A v x hη)


/-- Ordered real roots for a negative-leading quadratic. -/
public theorem null_quadratic_real_factorization (a b c : ℝ)
    (ha : a < 0) (hd : 0 < b^2 - 4*a*c) :
    ∃ r₁ r₂ : ℝ, r₁ < r₂ ∧
      ∀ z : ℝ, a*z^2 + b*z + c = a*(z-r₁)*(z-r₂) := by
  let d := Real.sqrt (b^2-4*a*c)
  have hdpos : 0 < d := Real.sqrt_pos.mpr hd
  have hs : d^2 = b^2-4*a*c := Real.sq_sqrt hd.le
  refine ⟨(-b+d)/(2*a), (-b-d)/(2*a), ?_, ?_⟩
  · apply (div_lt_div_right_of_neg (show 2*a < 0 by linarith)).mpr
    linarith
  · intro z
    field_simp [ha.ne]
    nlinarith [hs, congrArg (fun x : ℝ => a*x) hs]


/-- Positive secular discriminant supplies two distinct actual secular roots. -/
public theorem null_secular_real_roots (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0)
    (v : SliceVector) (h₀ : nullMoment Ω M v 0 = 0)
    (h₁ : nullMoment Ω M v 1 < 0) (hd : 0 < nullSecularDiscriminant Ω M v) :
    ∃ r₁ r₂ : ℝ, r₁ < r₂ ∧ ∀ z : ℝ,
      (Div443.secularPolynomial M v (Ω *ᵥ v)).eval z =
        nullMoment Ω M v 1 * (z-r₁)*(z-r₂) := by
  obtain ⟨r₁, r₂, hlt, he⟩ := null_quadratic_real_factorization
    (nullMoment Ω M v 1)
    (nullMoment Ω M v 2 + M.charpoly.coeff 3 * nullMoment Ω M v 1)
    (nullMoment Ω M v 3 + M.charpoly.coeff 3 * nullMoment Ω M v 2 +
      M.charpoly.coeff 2 * nullMoment Ω M v 1) h₁ hd
  refine ⟨r₁, r₂, hlt, ?_⟩
  intro z
  rw [null_secularPolynomial_eq Ω M hΩ hn v h₀]
  simpa only [eval_add, eval_mul, eval_pow, eval_C, eval_X] using he z


/-- Normalization preserves both kernel membership and cyclicity. -/
public theorem null_kernel_normalization (F Q : SliceMatrix) (h x : SliceVector)
    (hx : Q *ᵥ x = 0) (hc : (Div443.realKrylov F x).det ≠ 0)
    (hs : h ⬝ᵥ x ≠ 0) :
    let w := (h ⬝ᵥ x)⁻¹ • x
    h ⬝ᵥ w = 1 ∧ Q *ᵥ w = 0 ∧ (Div443.realKrylov F w).det ≠ 0 := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · simp [dotProduct_smul, hs]
  · rw [Matrix.mulVec_smul, hx, smul_zero]
  · rw [Div443.realKrylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ (inv_ne_zero hs)) hc


/-- Projection along a normalized radical vector preserves the skew pairing. -/
public theorem null_project_complement (Q : SliceMatrix)
    (hQ : Q.transpose = -Q) (h w a b : SliceVector)
    (hw : Q *ᵥ w = 0) (hn : h ⬝ᵥ w = 1) :
    h ⬝ᵥ (a - (h ⬝ᵥ a) • w) = 0 ∧
    h ⬝ᵥ (b - (h ⬝ᵥ b) • w) = 0 ∧
    (a - (h ⬝ᵥ a) • w) ⬝ᵥ (Q *ᵥ (b - (h ⬝ᵥ b) • w)) =
      a ⬝ᵥ (Q *ᵥ b) := by
  have hr : w ᵥ* Q = 0 := by
    rw [← Matrix.mulVec_transpose, hQ, Matrix.neg_mulVec, hw, neg_zero]
  refine ⟨Div443.hyperplane_component w h a hn,
    Div443.hyperplane_component w h b hn, ?_⟩
  simp only [Matrix.mulVec_sub, Matrix.mulVec_smul, hw, smul_zero, sub_zero,
    Matrix.dotProduct_mulVec, Matrix.sub_vecMul, Matrix.smul_vecMul, hr]


end Maxrank444.Real.FourSlice
