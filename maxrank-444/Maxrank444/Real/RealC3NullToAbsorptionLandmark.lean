module

public import Maxrank444.Real.RealC3NullToAbsorptionFinal

/-!
Large null feedback: spectral extraction, exact residual expansion and negativity,
and local kernel perturbation with an explicit cyclic direction.

The boundary characteristic factorization and unconditional existence of a
cyclic kernel direction are not established here. Consequently the final
null-witness rank implication is not declared in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 1200000

private theorem eventually_square_positive (a b : ℝ) (hb : 0 < b) :
    ∀ᶠ L : ℝ in atTop, 0 < a + L^2*b := by
  filter_upwards [eventually_ge_atTop (max 1 (|a| / b + 1))] with L hL
  have h1 : 1 ≤ L := le_trans (le_max_left ..) hL
  have h2 : |a| / b + 1 ≤ L := le_trans (le_max_right ..) hL
  have hs : |a| / b < L^2 := by nlinarith [mul_nonneg (by linarith : 0 ≤ L) (by linarith : 0 ≤ L-1)]
  have hm := (div_lt_iff₀ hb).mp hs
  nlinarith [neg_abs_le a]

private theorem eventually_square_negative (a b : ℝ) (hb : b < 0) :
    ∀ᶠ L : ℝ in atTop, a + L^2*b < 0 := by
  filter_upwards [eventually_square_positive (-a) (-b) (neg_pos.mpr hb)] with L hL
  linarith

/-- Three alternating interior signs of a real characteristic quartic suffice:
its monicity supplies positive outer endpoints. -/
public theorem feedback_spectral_data_of_three_signs (F : SliceMatrix)
    (a m b : ℝ) (ham : a < m) (hmb : m < b)
    (ha : F.charpoly.eval a < 0) (hm : 0 < F.charpoly.eval m)
    (hb : F.charpoly.eval b < 0) :
    ∃ (μ : SliceVector) (v : Fin 4 → SliceVector),
      StrictMono μ ∧ (∀ i, F *ᵥ v i = μ i • v i) ∧ ∀ i, v i ≠ 0 := by
  have hd : F.charpoly.natDegree = 4 := by simp
  have hdeg : 0 < F.charpoly.degree := by
    rw [degree_eq_natDegree (Matrix.charpoly_monic F).ne_zero, hd]
    norm_num
  have ht := F.charpoly.tendsto_atTop_of_leadingCoeff_nonneg hdeg
    (by rw [(Matrix.charpoly_monic F).leadingCoeff]; norm_num)
  have hqdeg : (F.charpoly.comp (-X)).natDegree = 4 := by
    simp [natDegree_comp, hd]
  have hqlc : (F.charpoly.comp (-X)).leadingCoeff = 1 := by
    rw [leadingCoeff_comp (by simp)]
    norm_num [hd, (Matrix.charpoly_monic F).leadingCoeff]
  have hqne : F.charpoly.comp (-X) ≠ 0 := by
    intro h
    simp [h] at hqlc
  have hqt := (F.charpoly.comp (-X)).tendsto_atTop_of_leadingCoeff_nonneg
    (by rw [degree_eq_natDegree hqne, hqdeg]; norm_num)
    (by rw [hqlc]; norm_num)
  obtain ⟨r, hr, hrb⟩ := ((ht.eventually_gt_atTop 0).and (eventually_gt_atTop b)).exists
  obtain ⟨l, hl, hla⟩ := ((hqt.eventually_gt_atTop 0).and (eventually_gt_atTop (-a))).exists
  have hl' : 0 < F.charpoly.eval (-l) := by simpa using hl
  let c : Fin 5 → ℝ := ![-l, a, m, b, r]
  apply null_feedback_spectral_data_of_five_signs F c
  · intro i j hij
    fin_cases i <;> fin_cases j <;> norm_num [c] at * <;> linarith
  · intro i
    fin_cases i
    · exact Or.inr ⟨ha, hl'⟩
    · exact Or.inl ⟨ha, hm⟩
    · exact Or.inr ⟨hb, hm⟩
    · exact Or.inl ⟨hb, hr⟩


/-- Large null feedback has four distinct real eigenvalues and actual
nonzero real eigenvectors. The secular discriminant is strictly positive. -/
public theorem eventually_feedback_spectral_data (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0)
    (v : SliceVector) (h₀ : nullMoment Ω M v 0 = 0)
    (h₁ : nullMoment Ω M v 1 < 0) (hd : 0 < nullSecularDiscriminant Ω M v) :
    ∀ᶠ L : ℝ in atTop,
      ∃ (μ : SliceVector) (e : Fin 4 → SliceVector), StrictMono μ ∧
        (∀ i, (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) *ᵥ e i = μ i • e i) ∧
        ∀ i, e i ≠ 0 := by
  obtain ⟨r₁, r₂, hlt, he⟩ := null_secular_real_roots Ω M hΩ hn v h₀ h₁ hd
  let H := Div443.secularPolynomial M v (Ω *ᵥ v)
  have ha : H.eval (r₁-1) < 0 := by
    rw [show H.eval (r₁-1) = _ from he (r₁-1)]
    exact mul_neg_of_pos_of_neg
      (mul_pos_of_neg_of_neg h₁ (by linarith)) (by linarith)
  have hb : H.eval (r₂+1) < 0 := by
    rw [show H.eval (r₂+1) = _ from he (r₂+1)]
    exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos h₁ (by linarith)) (by linarith)
  have hm : 0 < H.eval ((r₁+r₂)/2) := by
    rw [show H.eval ((r₁+r₂)/2) = _ from he ((r₁+r₂)/2)]
    exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos h₁ (by linarith)) (by linarith)
  filter_upwards [eventually_square_negative (M.charpoly.eval (r₁-1)) _ ha,
    eventually_square_positive (M.charpoly.eval ((r₁+r₂)/2)) _ hm,
    eventually_square_negative (M.charpoly.eval (r₂+1)) _ hb] with L hLa hLm hLb
  apply feedback_spectral_data_of_three_signs _ (r₁-1) ((r₁+r₂)/2) (r₂+1)
    (by linarith) (by linarith)
  all_goals rw [null_feedback_charpoly M Ω hn v L]
  · simpa only [eval_add, eval_mul, eval_C] using hLa
  · simpa only [eval_add, eval_mul, eval_C] using hLm
  · simpa only [eval_add, eval_mul, eval_C] using hLb


/-- A line with a cyclic direction has at most finitely many noncyclic
parameters; in particular it is cyclic in a punctured neighborhood of zero. -/
public theorem eventually_cyclic_kernel_perturbation (F : SliceMatrix)
    (x k : SliceVector) (hk : (Div443.realKrylov F k).det ≠ 0) :
    ∀ᶠ t : ℝ in 𝓝[≠] (0 : ℝ),
      (Div443.realKrylov F (x + t • k)).det ≠ 0 := by
  let P : Matrix (Fin 4) (Fin 4) (Polynomial ℝ) :=
    (X : Polynomial ℝ) • (Div443.realKrylov F k).map C + (Div443.realKrylov F x).map C
  have hc : P.det.coeff 4 = (Div443.realKrylov F k).det := by
    simpa [P] using coeff_det_X_add_C_card (Div443.realKrylov F k) (Div443.realKrylov F x)
  have hp : P.det ≠ 0 := by
    intro h
    apply hk
    simpa [h] using hc.symm
  have he (t : ℝ) : P.det.eval t = (Div443.realKrylov F (x + t • k)).det := by
    change (Polynomial.evalRingHom t) P.det = _
    rw [RingHom.map_det]
    congr 1
    ext i j
    change (Polynomial.evalRingHom t)
      (X * C (Div443.realKrylov F k i j) + C (Div443.realKrylov F x i j)) = _
    simp only [map_add, map_mul, Polynomial.coe_evalRingHom, eval_X, eval_C,
      Div443.realKrylov, Matrix.mulVec_add, Matrix.mulVec_smul,
      Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  filter_upwards [(Polynomial.eventually_eval_ne_zero_cofinite hp).filter_mono
    (nhdsNE_le_cofinite (0 : ℝ))] with t ht
  rwa [he] at ht


/-- A cyclic kernel direction transverse to the normalization row gives
cyclic kernel vectors with nonzero normalization pairing arbitrarily close
to a boundary vector. -/
public theorem exists_cyclic_kernel_near (F Q : SliceMatrix) (h x k : SliceVector)
    (hx : Q *ᵥ x = 0) (hk : Q *ᵥ k = 0)
    (hcyc : (Div443.realKrylov F k).det ≠ 0)
    (horth : h ⬝ᵥ x = 0) (htrans : h ⬝ᵥ k ≠ 0)
    (U : Set SliceVector) (hU : U ∈ 𝓝 x) :
    ∃ y ∈ U, Q *ᵥ y = 0 ∧ h ⬝ᵥ y ≠ 0 ∧
      (Div443.realKrylov F y).det ≠ 0 := by
  have hc : ContinuousAt (fun t : ℝ => x + t • k) 0 := by fun_prop
  have hu : ∀ᶠ t : ℝ in 𝓝 (0 : ℝ), x + t • k ∈ U := by
    apply hc.eventually
    simpa using hU
  have hle : 𝓝[>] (0 : ℝ) ≤ 𝓝[≠] (0 : ℝ) :=
    nhdsWithin_mono 0 (fun t ht => ne_of_gt ht)
  have hall : ∀ᶠ t : ℝ in 𝓝[>] (0 : ℝ),
      0 < t ∧ x + t • k ∈ U ∧
        (Div443.realKrylov F (x + t • k)).det ≠ 0 := by
    filter_upwards [self_mem_nhdsWithin, hu.filter_mono nhdsWithin_le_nhds,
      (eventually_cyclic_kernel_perturbation F x k hcyc).filter_mono hle]
      with t ht htU htcyc
    exact ⟨ht, htU, htcyc⟩
  obtain ⟨t, ht, htU, htcyc⟩ := hall.exists
  refine ⟨x + t • k, htU, ?_, ?_, htcyc⟩
  · simp [Matrix.mulVec_add, Matrix.mulVec_smul, hx, hk]
  · simpa only [dotProduct_add, dotProduct_smul, horth, zero_add, smul_eq_mul]
      using mul_ne_zero ht.ne' htrans


/-- The shifted determinant formulation of absence of real spectrum implies
the characteristic-polynomial formulation used in secular identities. -/
public theorem null_charpoly_no_real_roots (M : SliceMatrix)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0) :
    ∀ r : ℝ, M.charpoly.eval r ≠ 0 := by
  intro r hr
  apply hM r
  have hs : Matrix.scalar (Fin 4) r = r • (1 : SliceMatrix) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
  have he : M - r • 1 = -(Matrix.scalar (Fin 4) r - M) := by rw [hs]; abel
  rw [he, Matrix.det_neg, ← Matrix.eval_charpoly, hr, mul_zero]


/-- The null-witness perturbation and the large-feedback spectral construction
can be realized simultaneously, in any prescribed neighborhood and beyond
any prescribed feedback threshold. -/
public theorem exists_null_feedback_spectral_data (Ω M A B : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hself : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (v₀ : SliceVector) (h₀ : nullMoment Ω M v₀ 0 = 0)
    (h₁ : nullMoment Ω M v₀ 1 = 0) (h₂ : nullMoment Ω M v₀ 2 ≠ 0)
    (hη : realC3Eta M Ω A v₀ (B *ᵥ v₀) < 0)
    (U : Set SliceVector) (hU : U ∈ 𝓝 v₀) (R : ℝ) :
    ∃ v ∈ U, nullMoment Ω M v 0 = 0 ∧ nullMoment Ω M v 1 < 0 ∧
      0 < nullSecularDiscriminant Ω M v ∧ realC3Eta M Ω A v (B *ᵥ v) < 0 ∧
      ∃ (L : ℝ) (μ : SliceVector) (e : Fin 4 → SliceVector),
        0 < L ∧ R < L ∧ StrictMono μ ∧
        (∀ i, (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) *ᵥ e i = μ i • e i) ∧
        (∀ i, e i ≠ 0) ∧
        (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) (L • v)).det ≠ 0 := by
  obtain ⟨v, hvU, hv₀, hv₁, hvd, hvη⟩ := exists_mu0_zero_mu1_neg_near
    Ω M A B hΩ hΩ0 hself hM v₀ h₀ h₁ h₂ hη U hU
  have hs := eventually_feedback_spectral_data Ω M hΩ
    (null_charpoly_no_real_roots M hM) v hv₀ hv₁ hvd
  obtain ⟨L, hL, hLR, hspec⟩ :=
    ((eventually_gt_atTop (0 : ℝ)).and ((eventually_gt_atTop R).and hs)).exists
  obtain ⟨μ, e, hμ, he, he0⟩ := hspec
  exact ⟨v, hvU, hv₀, hv₁, hvd, hvη, L, μ, e, hL, hLR, hμ, he, he0,
    null_feedback_cyclic Ω M A v (B *ᵥ v) hvη L hL.ne'⟩


/-- Exact feedback interpolation formula, including its leading term. -/
public theorem null_feedback_operator_expansion (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0)
    (hu : (Div443.realKrylov M v).det ≠ 0) (q : ℝ) :
    Div443.krylovOperator (M - q • vecMulVec v (Ω *ᵥ v)) v x =
      (Div443.realKrylov M x + q • realC3R M Ω v x) *
        (Div443.realKrylov M v)⁻¹ := by
  let h := Ω *ᵥ v
  have hrow : v ᵥ* Ω = h := by rw [← Matrix.mulVec_transpose, hΩ]
  have hv : h ⬝ᵥ v = 0 := by
    rw [dotProduct_comm]
    simpa [nullMoment, h] using h₀
  let F := M - q • vecMulVec v h
  let Q : SliceMatrix :=
    !![1, 0, q*(h ⬝ᵥ (M *ᵥ v)), q*(h ⬝ᵥ (M *ᵥ (M *ᵥ v)));
       0, 1, 0, q*(h ⬝ᵥ (M *ᵥ v)); 0, 0, 1, 0; 0, 0, 0, 1]
  have hp (y : SliceVector) : Div443.realKrylov F y * Q =
      Div443.realKrylov M y + q • realC3R M Ω v y := by
    ext i j
    change (Div443.realKrylov F y * Q) i j =
      Div443.realKrylov M y i j + q * realC3R M Ω v y i j
    fin_cases j <;>
      simp [Div443.realKrylov, Q, F, realC3R, hrow,
        Matrix.mul_apply, Fin.sum_univ_four, pow_succ',
        ← Matrix.mulVec_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.vecMulVec_mulVec, Matrix.mulVec_sub, Matrix.mulVec_smul,
        hv] <;> ring
  have hz : realC3R M Ω v v = 0 := by
    ext i j
    fin_cases j <;> simp [realC3R]
  have hpv : Div443.realKrylov F v * Q = Div443.realKrylov M v := by
    simpa [hz] using hp v
  have hF : (Div443.realKrylov F v).det ≠ 0 := by
    intro he
    have hh := congrArg Matrix.det hpv
    rw [Matrix.det_mul, he, zero_mul] at hh
    exact hu hh.symm
  have hi : (Div443.realKrylov F v)⁻¹ = Q * (Div443.realKrylov M v)⁻¹ := by
    apply Matrix.inv_eq_right_inv
    rw [← Matrix.mul_assoc, hpv, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hu)]
  change Div443.krylovOperator F v x = _
  rw [Div443.krylovOperator_eq_quotient F v x hF, hi, ← Matrix.mul_assoc, hp]


/-- The actual residual operator for feedback strength `q`. -/
def nullFeedbackResidual (Ω M A : SliceMatrix) (v x : SliceVector) (q : ℝ) : SliceMatrix :=
  let F := M - q • vecMulVec v (Ω *ᵥ v)
  Div443.krylovOperator F v x * A - Div443.krylovOperator F v (A *ᵥ x)

/-- Exact affine dependence of the residual on feedback strength. -/
public theorem null_feedback_residual_expansion (Ω M A : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0)
    (hu : (Div443.realKrylov M v).det ≠ 0) (q : ℝ) :
    nullFeedbackResidual Ω M A v x q =
      nullFeedbackResidual Ω M A v x 0 + q • realC3Leading M Ω A v x := by
  simp only [nullFeedbackResidual, null_feedback_operator_expansion Ω M hΩ v _ h₀ hu,
    zero_smul, sub_zero, Div443.krylovOperator_eq_quotient M v _ hu,
    realC3Leading, Matrix.add_mul, Matrix.smul_mul, smul_sub]
  abel


/-- Exact quadratic dependence of the characteristic invariant on feedback
strength, with leading coefficient equal to the given C3 invariant. -/
public theorem null_feedback_eta_expansion (Ω M A : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0)
    (hu : (Div443.realKrylov M v).det ≠ 0) :
    ∃ b c : ℝ, ∀ q : ℝ,
      ((nullFeedbackResidual Ω M A v x q).trace^2 -
        (nullFeedbackResidual Ω M A v x q * nullFeedbackResidual Ω M A v x q).trace)/2 =
      q^2 * realC3Eta M Ω A v x + q*b+c := by
  let T := nullFeedbackResidual Ω M A v x 0
  let Z := realC3Leading M Ω A v x
  refine ⟨T.trace*Z.trace - (T*Z).trace,
    (T.trace^2-(T*T).trace)/2, ?_⟩
  intro q
  rw [null_feedback_residual_expansion Ω M A hΩ v x h₀ hu q]
  change ((T + q • Z).trace^2 - ((T + q • Z)*(T + q • Z)).trace)/2 =
    q^2*((Z.trace^2-(Z*Z).trace)/2) + q*(T.trace*Z.trace-(T*Z).trace) +
      (T.trace^2-(T*T).trace)/2
  simp only [Matrix.trace_add, Matrix.trace_smul, Matrix.add_mul, Matrix.mul_add,
    Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_mul_comm Z T]
  ring


/-- Strictly negative leading C3 invariant makes the actual residual invariant
negative for all sufficiently large feedback strengths. -/
public theorem eventually_null_feedback_eta_negative (Ω M A : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0) (hη : realC3Eta M Ω A v x < 0) :
    ∀ᶠ q : ℝ in atTop,
      ((nullFeedbackResidual Ω M A v x q).trace^2 -
        (nullFeedbackResidual Ω M A v x q * nullFeedbackResidual Ω M A v x q).trace)/2 < 0 := by
  obtain ⟨b, c, he⟩ := null_feedback_eta_expansion Ω M A hΩ v x h₀
    (null_eta_neg_cyclic M Ω A v x hη)
  let p : Polynomial ℝ := C (realC3Eta M Ω A v x) * X^2 + C b * X + C c
  have ht := p.tendsto_atBot_of_leadingCoeff_nonpos
    (by rw [show p.degree = 2 from degree_quadratic hη.ne]; norm_num)
    (by rw [show p.leadingCoeff = _ from leadingCoeff_quadratic hη.ne]; exact hη.le)
  filter_upwards [ht.eventually_lt_atBot 0] with q hq
  rw [he]
  simp only [p, eval_add, eval_mul, eval_C, eval_pow, eval_X] at hq
  nlinarith only [hq]


/-- Simultaneously scaling both interpolant generators preserves the operator. -/
public theorem null_krylovOperator_scale (F : SliceMatrix) (v x : SliceVector)
    (hv : (Div443.realKrylov F v).det ≠ 0) (L : ℝ) (hL : L ≠ 0) :
    Div443.krylovOperator F (L • v) (L • x) = Div443.krylovOperator F v x := by
  have hs : (Div443.realKrylov F (L • v)).det ≠ 0 := by
    rw [Div443.realKrylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ hL) hv
  symm
  apply Div443.krylovOperator_unique F _ (L • v) (L • x) hs
  · exact (Div443.krylovOperator_commutes F F v x rfl).symm
  · rw [Matrix.mulVec_smul, Div443.krylovOperator_apply F v x hv]


/-- The scaled adaptive residual is exactly the feedback-strength residual
at `q = L²`; simultaneous generator scaling cancels. -/
public theorem null_scaled_residual_eq (Ω M A : SliceMatrix) (v x : SliceVector)
    (hv : (Div443.realKrylov M v).det ≠ 0) (L : ℝ) (hL : L ≠ 0) :
    let F := M - vecMulVec (L • v) (Ω *ᵥ (L • v))
    Div443.krylovOperator F (L • v) (L • x) * A -
      Div443.krylovOperator F (L • v) (A *ᵥ (L • x)) =
        nullFeedbackResidual Ω M A v x (L^2) := by
  let F := M - vecMulVec (L • v) (Ω *ᵥ (L • v))
  have hs : (Div443.realKrylov F (L • v)).det ≠ 0 := by
    rw [null_feedback_scaled_krylov_det M Ω v L]
    exact mul_ne_zero (pow_ne_zero _ hL) hv
  have hc : (Div443.realKrylov F v).det ≠ 0 := by
    rw [Div443.realKrylov_smul, Matrix.det_smul] at hs
    exact (mul_ne_zero_iff.mp hs).2
  have hf : F = M - L^2 • vecMulVec v (Ω *ᵥ v) := by
    dsimp [F]
    congr 1
    ext i j
    simp only [Matrix.vecMulVec_apply, Matrix.mulVec_smul, Pi.smul_apply,
      Matrix.smul_apply, smul_eq_mul]
    ring
  change Div443.krylovOperator F (L • v) (L • x) * A -
    Div443.krylovOperator F (L • v) (A *ᵥ (L • x)) = _
  rw [Matrix.mulVec_smul, null_krylovOperator_scale F v x hc L hL,
    null_krylovOperator_scale F v (A *ᵥ x) hc L hL, hf]
  rfl


/-- Large-`L` negativity for the actual scaled adaptive residual. -/
public theorem eventually_scaled_adaptive_eta_negative (Ω M A : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0) (hη : realC3Eta M Ω A v x < 0) :
    ∀ᶠ L : ℝ in atTop,
      let F := M - vecMulVec (L • v) (Ω *ᵥ (L • v))
      let T := Div443.krylovOperator F (L • v) (L • x) * A -
        Div443.krylovOperator F (L • v) (A *ᵥ (L • x))
      (T.trace^2 - (T*T).trace)/2 < 0 := by
  have he := (tendsto_pow_atTop (by norm_num : 2 ≠ 0) :
    Tendsto (fun L : ℝ => L^2) atTop atTop).eventually
      (eventually_null_feedback_eta_negative Ω M A hΩ v x h₀ hη)
  filter_upwards [he, eventually_gt_atTop (0 : ℝ)] with L hL hpos
  dsimp only
  rw [null_scaled_residual_eq Ω M A v x (null_eta_neg_cyclic M Ω A v x hη) L hpos.ne']
  exact hL


/-- Exact quartic scaling of the actual adaptive residual invariant. -/
public theorem null_scaled_adaptive_eta_expansion (Ω M A : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (v x : SliceVector)
    (h₀ : nullMoment Ω M v 0 = 0)
    (hv : (Div443.realKrylov M v).det ≠ 0) :
    ∃ b c : ℝ, ∀ L : ℝ, L ≠ 0 →
      let F := M - vecMulVec (L • v) (Ω *ᵥ (L • v))
      let T := Div443.krylovOperator F (L • v) (L • x) * A -
        Div443.krylovOperator F (L • v) (A *ᵥ (L • x))
      (T.trace^2-(T*T).trace)/2 = L^4 * realC3Eta M Ω A v x + L^2*b+c := by
  obtain ⟨b, c, he⟩ := null_feedback_eta_expansion Ω M A hΩ v x h₀ hv
  refine ⟨b, c, ?_⟩
  intro L hL
  dsimp only
  rw [null_scaled_residual_eq Ω M A v x hv L hL, he]
  ring


end Maxrank444.Real.FourSlice
