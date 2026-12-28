module

public import Maxrank444.Real.RealC3NullToAbsorptionLandmark

/-!
Boundary factorization and eventual cyclicity for null feedback.
The final rank implication is not yet established in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 1200000

/-- A cyclic input detects every nonzero resolvent row. -/
public theorem null_secularPolynomial_ne_zero (M : SliceMatrix)
    (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0) (v r : SliceVector)
    (hv : (Div443.realKrylov M v).det ≠ 0) (hr : r ≠ 0) :
    Div443.secularPolynomial M v r ≠ 0 := by
  intro hz
  have he := Div443.secularPolynomial_eq_moments M hn v r
  rw [hz] at he
  have h0 : Div443.secularMoment M v r 0 = 0 := by
    have h := congrArg (fun p : Polynomial ℝ => p.coeff 3) he
    simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C] at h
    norm_num at h
    exact h.symm
  have h1 : Div443.secularMoment M v r 1 = 0 := by
    have h := congrArg (fun p : Polynomial ℝ => p.coeff 2) he
    simpa [h0, coeff_mul_X_pow] using h.symm
  have h2 : Div443.secularMoment M v r 2 = 0 := by
    have h := congrArg (fun p : Polynomial ℝ => p.coeff 1) he
    simpa [h0, h1, coeff_mul_X_pow] using h.symm
  have h3 : Div443.secularMoment M v r 3 = 0 := by
    have h := congrArg (fun p : Polynomial ℝ => p.coeff 0) he
    simpa [h0, h1, h2, coeff_mul_X_pow] using h.symm
  have hrow : r ᵥ* Div443.realKrylov M v = 0 := by
    ext j
    fin_cases j
    · simpa [Matrix.vecMul, dotProduct, Div443.realKrylov,
        Div443.secularMoment] using h0
    · simpa [Matrix.vecMul, dotProduct, Div443.realKrylov,
        Div443.secularMoment] using h1
    · simpa [Matrix.vecMul, dotProduct, Div443.realKrylov,
        Div443.secularMoment, pow_succ', Matrix.mulVec_mulVec] using h2
    · simpa [Matrix.vecMul, dotProduct, Div443.realKrylov,
        Div443.secularMoment, pow_succ', Matrix.mulVec_mulVec] using h3
  apply hr
  apply Matrix.vecMul_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hv))
  simpa using hrow


/-- The row induced by a nonzero vector and a nonsingular form is nonzero. -/
public theorem null_resolvent_pairing_ne_zero (Ω M : SliceMatrix)
    (hΩ : Ω.det ≠ 0) (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0)
    (v k : SliceVector) (hv : (Div443.realKrylov M v).det ≠ 0) (hk : k ≠ 0) :
    Div443.secularPolynomial M v (k ᵥ* Ω) ≠ 0 := by
  apply null_secularPolynomial_ne_zero M hn v _ hv
  intro hz
  apply hk
  apply Matrix.vecMul_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hΩ))
  simpa using hz


/-- A nonzero polynomial and a secular pencil eventually have no common
real roots. This avoids any sign assumption on the characteristic quartic. -/
public theorem eventually_null_no_common_real_roots (p H q : Polynomial ℝ)
    (hp : ∀ z : ℝ, p.eval z ≠ 0) (hq : q ≠ 0) :
    ∀ᶠ L : ℝ in atTop, ∀ z : ℝ, q.eval z = 0 →
      p.eval z + L^2 * H.eval z ≠ 0 := by
  have he (z : ℝ) : ∀ᶠ L : ℝ in atTop,
      p.eval z + L^2 * H.eval z ≠ 0 := by
    let f : Polynomial ℝ := C (p.eval z) + X^2 * C (H.eval z)
    have hf : f ≠ 0 := by
      intro h
      apply hp z
      have hh := congrArg (fun g : Polynomial ℝ => g.coeff 0) h
      simpa [f] using hh
    filter_upwards [(Polynomial.eventually_eval_ne_zero_cofinite hf).filter_mono
      atTop_le_cofinite] with L hL
    simpa only [f, eval_add, eval_C, eval_mul, eval_pow, eval_X] using hL
  have hall : ∀ᶠ L : ℝ in atTop, ∀ z ∈ q.roots.toFinset,
      p.eval z + L^2 * H.eval z ≠ 0 := by
    exact (q.roots.toFinset.eventually_all).mpr (fun z _ => he z)
  filter_upwards [hall] with L hL z hz
  exact hL z (Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hq).mpr hz))


/-- Nonzero overlaps with four distinct form-eigenvectors imply cyclicity.
The determinant identity avoids choosing or normalizing an eigenbasis. -/
public theorem null_cyclic_of_eigenvector_overlaps (Ω F : SliceMatrix)
    (hF : F.transpose * Ω = Ω * F) (μ : SliceVector)
    (e : Fin 4 → SliceVector) (hμ : Function.Injective μ)
    (he : ∀ i, F *ᵥ e i = μ i • e i) (k : SliceVector)
    (hk : ∀ i, (e i ᵥ* Ω) ⬝ᵥ k ≠ 0) :
    (Div443.realKrylov F k).det ≠ 0 := by
  let R : SliceMatrix := fun i => e i ᵥ* Ω
  have hr (i : Fin 4) : R i ᵥ* F = μ i • R i := by
    dsimp [R]
    rw [Matrix.vecMul_vecMul, ← hF, ← Matrix.vecMul_vecMul,
      Matrix.vecMul_transpose, he, Matrix.smul_vecMul]
  have hp (i : Fin 4) (n : ℕ) :
      R i ⬝ᵥ ((F^n) *ᵥ k) = μ i ^ n * (R i ⬝ᵥ k) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
        hr, smul_dotProduct, smul_eq_mul, ih, pow_succ']
      ring
  have hid : R * Div443.realKrylov F k =
      diagonal (fun i => R i ⬝ᵥ k) * vandermonde μ := by
    ext i j
    rw [Matrix.diagonal_mul, vandermonde_apply]
    change R i ⬝ᵥ (fun x => Div443.realKrylov F k x j) = _
    have hcol : (fun x => Div443.realKrylov F k x j) = (F^j.val) *ᵥ k := by
      fin_cases j <;> simp [Div443.realKrylov, pow_succ']
    rw [hcol, hp]
    exact mul_comm _ _
  have hn : (diagonal (fun i => R i ⬝ᵥ k) * vandermonde μ).det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_diagonal]
    exact mul_ne_zero (Finset.prod_ne_zero_iff.mpr (fun i _ => hk i))
      (Matrix.det_vandermonde_ne_zero_iff.mpr hμ)
  rw [← hid, Matrix.det_mul] at hn
  exact (mul_ne_zero_iff.mp hn).2


/-- The resolvent polynomial detects overlap with a feedback eigenvector. -/
public theorem null_feedback_eigenvector_overlap (Ω M : SliceMatrix)
    (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0) (v r e : SliceVector)
    (L z : ℝ) (he0 : e ≠ 0)
    (he : (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) *ᵥ e = z • e)
    (hq : (Div443.secularPolynomial M v r).eval z ≠ 0) : r ⬝ᵥ e ≠ 0 := by
  let C := Matrix.scalar (Fin 4) z - M
  let a := -L * ((Ω *ᵥ (L • v)) ⬝ᵥ e)
  have hC : C.det ≠ 0 := by simpa only [Matrix.eval_charpoly] using hn z
  have hrel : C *ᵥ e = a • v := by
    ext i
    have hi := congrFun he i
    simp only [Matrix.sub_mulVec, Matrix.vecMulVec_mulVec, Pi.sub_apply,
      Pi.smul_apply, op_smul_eq_smul, smul_eq_mul] at hi
    simp only [C, Matrix.sub_mulVec, Matrix.scalar_apply, Matrix.mulVec_diagonal,
      Pi.sub_apply, Pi.smul_apply, smul_eq_mul, a]
    nlinarith [hi]
  have ha : a ≠ 0 := by
    intro hz
    apply he0
    apply Matrix.mulVec_injective_of_det_ne_zero hC
    simp [hrel, hz]
  have hadj : C.det • e = a • (C.adjugate *ᵥ v) := by
    calc
      C.det • e = C.adjugate *ᵥ (C *ᵥ e) := by
        rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec,
          Matrix.one_mulVec]
      _ = _ := by rw [hrel, Matrix.mulVec_smul]
  intro hz
  have hh := congrArg (fun y => r ⬝ᵥ y) hadj
  simp only [dotProduct_smul, smul_eq_mul, hz, mul_zero] at hh
  have hq' : r ⬝ᵥ (C.adjugate *ᵥ v) ≠ 0 := by
    simpa only [Div443.eval_secularPolynomial] using hq
  exact (mul_ne_zero ha hq') hh.symm


/-- Every fixed nonzero vector is cyclic for sufficiently large split simple
feedback. In particular the vector may be chosen in a prescribed kernel. -/
public theorem eventually_null_fixed_vector_cyclic (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0) (v k : SliceVector)
    (hv : (Div443.realKrylov M v).det ≠ 0) (hk : k ≠ 0) :
    ∀ᶠ L : ℝ in atTop, ∀ (μ : SliceVector) (e : Fin 4 → SliceVector),
      Function.Injective μ →
      (∀ i, (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) *ᵥ e i = μ i • e i) →
      (∀ i, e i ≠ 0) →
      (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) k).det ≠ 0 := by
  let q := Div443.secularPolynomial M v (k ᵥ* Ω)
  have hq : q ≠ 0 := null_resolvent_pairing_ne_zero Ω M hΩ0 hn v k hv hk
  filter_upwards [eventually_null_no_common_real_roots M.charpoly
    (Div443.secularPolynomial M v (Ω *ᵥ v)) q hn hq] with L hL μ e hμ he he0
  apply null_cyclic_of_eigenvector_overlaps Ω _
    (feedback_form_selfadjoint Ω M _ hΩ hM) μ e hμ he k
  intro i
  rw [← Matrix.mulVec_transpose, hΩ, dotProduct_comm, Matrix.dotProduct_mulVec]
  apply null_feedback_eigenvector_overlap Ω M hn v (k ᵥ* Ω) (e i) L (μ i) (he0 i) (he i)
  intro hz
  have hev : Module.End.HasEigenvector
      (M - vecMulVec (L • v) (Ω *ᵥ (L • v))).toLin' (μ i) (e i) := by
    exact ⟨Module.End.mem_eigenspace_iff.mpr (he i), he0 i⟩
  have hroot := ((Module.End.hasEigenvalue_iff_isRoot_charpoly _ _).mp
    (Module.End.hasEigenvalue_of_hasEigenvector hev))
  rw [Matrix.charpoly_toLin', Polynomial.IsRoot, null_feedback_charpoly M Ω hn v L] at hroot
  apply hL (μ i) hz
  simpa only [eval_add, eval_mul, eval_C] using hroot


/-- Characteristic factorization in coordinates adapted to the null flag. -/
public theorem null_flag_charpoly (T : SliceMatrix)
    (hc : ∀ i, T i 0 = 0) (hr : ∀ j, T 3 j = 0) :
    T.charpoly = X^2 * (X^2 - C T.trace * X +
      C ((T.trace^2 - (T*T).trace)/2)) := by
  have ht : T.trace = T 1 1 + T 2 2 := by
    simp [Matrix.trace, Fin.sum_univ_four, hc, hr]
  have he : (T.trace^2 - (T*T).trace)/2 = T 1 1 * T 2 2 - T 1 2 * T 2 1 := by
    simp [Matrix.trace, Matrix.mul_apply, Fin.sum_univ_four, hc, hr]
    ring
  rw [he, ht]
  simp [Matrix.charpoly, Matrix.charmatrix, Matrix.det_succ_row_zero,
    Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove, hc, hr]
  ring


/-- Boundary factorization for an orthogonal nonzero left and right kernel
pair, with the same trace invariant used in the large-feedback estimates. -/
public theorem null_boundary_charpoly (T : SliceMatrix) (x h : SliceVector)
    (hx : x ≠ 0) (hh : h ≠ 0) (hTx : T *ᵥ x = 0)
    (hhT : h ᵥ* T = 0) (hhx : h ⬝ᵥ x = 0) :
    T.charpoly = X^2 * (X^2 - C T.trace * X +
      C ((T.trace^2 - (T*T).trace)/2)) := by
  classical
  let f : SliceVector →ₗ[ℝ] ℝ :=
    { toFun := fun y => h ⬝ᵥ y
      map_add' := fun _ _ => dotProduct_add _ _ _
      map_smul' := fun _ _ => dotProduct_smul _ _ _ }
  have hf : f ≠ 0 := by
    intro hz
    apply hh
    ext i
    have hi := congrArg (fun g : SliceVector →ₗ[ℝ] ℝ => g (Pi.single i 1)) hz
    simpa [f] using hi
  obtain ⟨n, b, i, j, hij, hxi, hfj⟩ := exists_basis_of_pairing_eq_zero hhx hf hx
  let := FiniteDimensional.fintypeBasisIndex b
  have hn : Fintype.card (Fin 4) = Fintype.card n := by
    rw [← Module.finrank_eq_card_basis b]
    simp
  let d : Fin 4 ≃ n := Fintype.equivOfCardEq hn
  let d₁ := d.trans (Equiv.swap (d 0) i)
  have hd₁ : d₁ 0 = i := by simp [d₁]
  have hi3 : i ≠ d₁ 3 := by
    rw [← hd₁]
    exact fun he => (by decide : (0 : Fin 4) ≠ 3) (d₁.injective he)
  let d₂ := d₁.trans (Equiv.swap (d₁ 3) j)
  have hd₂0 : d₂ 0 = i := by
    simp only [d₂, Equiv.trans_apply, hd₁]
    exact Equiv.swap_apply_of_ne_of_ne hi3 hij
  have hd₂3 : d₂ 3 = j := by simp [d₂]
  let c := b.reindex d₂.symm
  have hc0 : c 0 = x := by simpa [c, hd₂0] using hxi.symm
  have hc3 (y : SliceVector) : c.repr y 3 = h ⬝ᵥ y := by
    change b.repr y (d₂ 3) = _
    rw [hd₂3]
    change b.coord j y = _
    rw [← hfj]
    rfl
  let N := LinearMap.toMatrix c c T.toLin'
  have hNc (a : Fin 4) : N a 0 = 0 := by
    simp [N, LinearMap.toMatrix_apply, hc0, Matrix.toLin'_apply, hTx]
  have hNr (a : Fin 4) : N 3 a = 0 := by
    change (LinearMap.toMatrix c c T.toLin') 3 a = 0
    rw [LinearMap.toMatrix_apply, Matrix.toLin'_apply, hc3,
      Matrix.dotProduct_mulVec, hhT, zero_dotProduct]
  have hchar : N.charpoly = T.charpoly := by
    simp only [N, LinearMap.charpoly_toMatrix, Matrix.charpoly_toLin']
  have htrace : N.trace = T.trace := by
    rw [Matrix.trace_eq_neg_charpoly_coeff, Matrix.trace_eq_neg_charpoly_coeff, hchar]
  have hchar2 : (N*N).charpoly = (T*T).charpoly := by
    have hm : N*N = LinearMap.toMatrix c c ((T*T).toLin') := by
      simp only [N, Matrix.toLin'_mul, LinearMap.toMatrix_comp c c c]
    rw [hm, LinearMap.charpoly_toMatrix, Matrix.charpoly_toLin']
  have htrace2 : (N*N).trace = (T*T).trace := by
    rw [Matrix.trace_eq_neg_charpoly_coeff, Matrix.trace_eq_neg_charpoly_coeff, hchar2]
  simpa only [hchar, htrace, htrace2] using null_flag_charpoly N hNc hNr


/-- The boundary invariant is exactly the quadratic characteristic coefficient. -/
public theorem null_boundary_coeff_two (T : SliceMatrix) (x h : SliceVector)
    (hx : x ≠ 0) (hh : h ≠ 0) (hTx : T *ᵥ x = 0)
    (hhT : h ᵥ* T = 0) (hhx : h ⬝ᵥ x = 0) :
    T.charpoly.coeff 2 = (T.trace^2 - (T*T).trace)/2 := by
  rw [null_boundary_charpoly T x h hx hh hTx hhT hhx,
    mul_comm (X^2), coeff_mul_X_pow]
  simp


/-- Strict negativity at the boundary supplies the three ordered real roots. -/
public theorem null_boundary_cubic_roots (T : SliceMatrix) (x h : SliceVector)
    (hx : x ≠ 0) (hh : h ≠ 0) (hTx : T *ᵥ x = 0)
    (hhT : h ᵥ* T = 0) (hhx : h ⬝ᵥ x = 0)
    (hη : (T.trace^2 - (T*T).trace)/2 < 0) :
    ∃ rn rp : ℝ, rn < 0 ∧ 0 < rp ∧ T.charpoly / X =
      (X - C rn) * (X - C (0 : ℝ)) * (X - C rp) := by
  obtain ⟨rn, rp, hn, hp, he⟩ := null_negative_eta_cubic_roots T.trace _ hη
  refine ⟨rn, rp, hn, hp, ?_⟩
  rw [← he]
  have hfactor : T.charpoly =
      (X * (X^2 - C T.trace * X + C ((T.trace^2 - (T*T).trace)/2))) * X := by
    rw [null_boundary_charpoly T x h hx hh hTx hhT hhx]
    ring
  rw [hfactor, mul_div_cancel_right₀ _ (X_ne_zero : (X : Polynomial ℝ) ≠ 0)]


/-- Unconditional eventual cyclicity of every fixed nonzero vector, under
exactly the null-feedback spectral hypotheses from the landmark module. -/
public theorem eventually_null_nonzero_vector_cyclic (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0) (v k : SliceVector)
    (hv : (Div443.realKrylov M v).det ≠ 0) (hk : k ≠ 0)
    (h₀ : nullMoment Ω M v 0 = 0) (h₁ : nullMoment Ω M v 1 < 0)
    (hd : 0 < nullSecularDiscriminant Ω M v) :
    ∀ᶠ L : ℝ in atTop,
      (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) k).det ≠ 0 := by
  filter_upwards [eventually_null_fixed_vector_cyclic Ω M hΩ hΩ0 hM hn v k hv hk,
    eventually_feedback_spectral_data Ω M hΩ hn v h₀ h₁ hd] with L hc hs
  obtain ⟨μ, e, hμ, he, he0⟩ := hs
  exact hc μ e hμ.injective he he0


end Maxrank444.Real.FourSlice
