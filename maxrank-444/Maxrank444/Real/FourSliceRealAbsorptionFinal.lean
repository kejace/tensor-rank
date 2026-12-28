module

public import Maxrank444.Real.FourSliceRealAbsorptionLandmark
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Matrix.Normed

@[expose] public section
noncomputable section
set_option maxHeartbeats 300000
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped BigOperators Topology Matrix.Norms.Elementwise

private def chartPoint (p a b : SliceVector) (q : Fin 3 → ℝ) : SliceVector :=
  p + q 0 • a + q 1 • b

private def chartTests (A D : SliceMatrix) (p k a b : SliceVector)
    (x : ℝ × (Fin 3 → ℝ)) : Fin 3 → ℝ :=
  let v := chartPoint p a b x.2
  let G := (assemblySkew A - x.2 2 • assemblySkew D) *ᵥ v -
    absorptionL₁ A D v (x.2 2) *ᵥ absorptionLift D v x.1
  fun i => (![a, b, k] : Matrix (Fin 3) (Fin 4) ℝ) i ⬝ᵥ G

private theorem chartTests_smooth (A D : SliceMatrix) (p k a b : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    ContDiffAt ℝ 1 (chartTests A D p k a b) (0, 0) := by
  have hv : ContDiff ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) => chartPoint p a b x.2) := by
    unfold chartPoint
    fun_prop
  have hv' (i : Fin 4) := contDiff_pi.mp hv i
  have hm : ContDiff ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      absorptionLiftMatrix D (chartPoint p a b x.2) x.1) := by
    apply contDiff_pi.mpr
    intro i
    apply contDiff_pi.mpr
    intro j
    simp only [absorptionLiftMatrix, absorptionWeighted, Matrix.add_apply,
      Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Matrix.diagonal_apply]
    apply ContDiff.add contDiff_const
    apply ContDiff.mul (by fun_prop)
    apply ContDiff.sub
    · apply ContDiff.sum
      intro r hr
      split_ifs <;> fun_prop
    · split_ifs <;> fun_prop
  have hm' (i j : Fin 4) := contDiff_pi.mp (contDiff_pi.mp hm i) j
  have hd : ContDiff ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      (absorptionLiftMatrix D (chartPoint p a b x.2) x.1).det) := by
    simp only [Matrix.det_apply']
    fun_prop
  have ha : ContDiff ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      (absorptionLiftMatrix D (chartPoint p a b x.2) x.1).adjugate) := by
    apply contDiff_pi.mpr
    intro i
    apply contDiff_pi.mpr
    intro j
    simp only [Matrix.adjugate_apply, Matrix.det_apply', Matrix.updateRow_apply]
    apply ContDiff.sum
    intro σ hσ
    apply ContDiff.mul contDiff_const
    apply contDiff_prod
    intro r hr
    split_ifs <;> fun_prop
  have hi : ContDiffAt ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      (absorptionLiftMatrix D (chartPoint p a b x.2) x.1)⁻¹) (0, 0) := by
    simp only [Matrix.inv_def, Ring.inverse_eq_inv]
    exact (hd.contDiffAt.inv (by simp [absorptionLiftMatrix])).smul ha.contDiffAt
  have hr (C : SliceMatrix) : ContDiffAt ℝ 1
      (fun x : ℝ × (Fin 3 → ℝ) => assemblyResidual C (chartPoint p a b x.2))
      (0, 0) := by
    unfold assemblyResidual
    apply ContDiffAt.sub contDiffAt_const
    apply contDiffAt_pi.mpr
    intro i
    apply contDiffAt_pi.mpr
    intro j
    simp only [Matrix.diagonal_apply]
    split_ifs
    · apply ContDiffAt.div
      · simp only [Matrix.vecMul, dotProduct, chartPoint, Pi.add_apply, Pi.smul_apply]
        fun_prop
      · exact (hv' i).contDiffAt
      · simpa [chartPoint] using hp i
    · exact contDiffAt_const
  have hi' (i j : Fin 4) := contDiffAt_pi.mp (contDiffAt_pi.mp hi i) j
  have hr' (C : SliceMatrix) (i j : Fin 4) := contDiffAt_pi.mp (contDiffAt_pi.mp (hr C) i) j
  have hz (i : Fin 4) : ContDiffAt ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      absorptionLift D (chartPoint p a b x.2) x.1 i) (0, 0) := by
    simp only [absorptionLift, Matrix.mulVec, dotProduct,
      Matrix.diagonal_mul, Pi.smul_apply, smul_eq_mul]
    apply ContDiffAt.sum
    intro j hj
    apply ContDiffAt.mul (hi' i j)
    apply ContDiffAt.mul (by fun_prop)
    apply ContDiffAt.sum
    intro r hr
    exact ((hv' j).contDiffAt.mul contDiffAt_const).mul (hv' r).contDiffAt
  have hη : ContDiffAt ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) => x.2 2) (0, 0) := by fun_prop
  have hg (i : Fin 4) : ContDiffAt ℝ 1 (fun x : ℝ × (Fin 3 → ℝ) =>
      ((assemblySkew A - x.2 2 • assemblySkew D) *ᵥ chartPoint p a b x.2 -
        absorptionL₁ A D (chartPoint p a b x.2) (x.2 2) *ᵥ
          absorptionLift D (chartPoint p a b x.2) x.1) i) (0, 0) := by
    simp only [Pi.sub_apply, Matrix.mulVec, dotProduct, absorptionL₁,
      Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
    apply ContDiffAt.sub
    · apply ContDiffAt.sum
      intro j hj
      exact (contDiffAt_const.sub (hη.mul contDiffAt_const)).mul (hv' j).contDiffAt
    · apply ContDiffAt.sum
      intro j hj
      exact ((hr' A i j).sub (hη.mul (hr' D i j))).mul (hz j)
  unfold chartTests
  apply contDiffAt_pi.mpr
  intro i
  simp only [dotProduct]
  apply ContDiffAt.sum
  intro j hj
  exact contDiffAt_const.mul (hg j)

private def chartV (a b : SliceVector) : (Fin 3 → ℝ) →L[ℝ] SliceVector :=
  (ContinuousLinearMap.proj 0).smulRight a + (ContinuousLinearMap.proj 1).smulRight b

private def chartT (k a b : SliceVector) : SliceVector →L[ℝ] (Fin 3 → ℝ) :=
  (Matrix.toLin' (![a, b, k] : Matrix (Fin 3) (Fin 4) ℝ)).toContinuousLinearMap

private def chartJ (A D : SliceMatrix) (p k a b : SliceVector) :
    (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  (chartT k a b).comp
    ((assemblySkew A).toLin'.toContinuousLinearMap.comp (chartV a b) -
      (ContinuousLinearMap.proj 2).smulRight (assemblySkew D *ᵥ p))

private theorem chartTests_partial (A D : SliceMatrix) (p k a b : SliceVector) :
    HasFDerivAt (fun q => chartTests A D p k a b (0, q)) (chartJ A D p k a b) 0 := by
  let K := (assemblySkew A).toLin'.toContinuousLinearMap
  let H := (assemblySkew D).toLin'.toContinuousLinearMap
  have hv : HasFDerivAt (chartPoint p a b) (chartV a b) 0 := by
    simpa [chartPoint, chartV, add_assoc] using
      ((chartV a b).hasFDerivAt.const_add p)
  have hh := ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2).hasFDerivAt
    (x := (0 : Fin 3 → ℝ))).smul (H.hasFDerivAt.comp 0 hv)
  have he := (chartT k a b).hasFDerivAt.comp 0 ((K.hasFDerivAt.comp 0 hv).sub hh)
  convert he using 1
  · ext q i
    simp [chartTests, absorptionLift_zero, chartT, K, H,
      Matrix.toLin'_apply, Matrix.sub_mulVec, Matrix.smul_mulVec,
      dotProduct_sub, dotProduct_smul]
    rfl
  · simp [chartJ, K, H, chartPoint]


private theorem chartJ_invertible (A D : SliceMatrix) (p k a b : SliceVector)
    (hk : assemblySkew A *ᵥ k = 0)
    (hab : a ⬝ᵥ (assemblySkew A *ᵥ b) ≠ 0)
    (ht : k ⬝ᵥ (assemblySkew D *ᵥ p) ≠ 0) :
    (chartJ A D p k a b).IsInvertible := by
  let J : Matrix (Fin 3) (Fin 3) ℝ :=
    !![a ⬝ᵥ (assemblySkew A *ᵥ a), a ⬝ᵥ (assemblySkew A *ᵥ b),
        -(a ⬝ᵥ (assemblySkew D *ᵥ p));
      b ⬝ᵥ (assemblySkew A *ᵥ a), b ⬝ᵥ (assemblySkew A *ᵥ b),
        -(b ⬝ᵥ (assemblySkew D *ᵥ p));
      k ⬝ᵥ (assemblySkew A *ᵥ a), k ⬝ᵥ (assemblySkew A *ᵥ b),
        -(k ⬝ᵥ (assemblySkew D *ᵥ p))]
  have hJ : J.det ≠ 0 := transverse_test_matrix_det A D p k a b hk hab ht
  have he (q : Fin 3 → ℝ) : chartJ A D p k a b q = J *ᵥ q := by
    ext i
    fin_cases i <;>
      simp [chartJ, chartT, chartV, Matrix.toLin'_apply, J, Matrix.mulVec, Fin.sum_univ_three, dotProduct]
    all_goals ring_nf
    all_goals rfl
  have hi : Function.Injective (chartJ A D p k a b) := by
    intro x y hxy
    exact Matrix.mulVec_injective_iff_isUnit.mpr
      ((Matrix.isUnit_iff_isUnit_det J).mpr (isUnit_iff_ne_zero.mpr hJ))
        (by simpa only [he] using hxy)
  exact ⟨(LinearEquiv.ofBijective (chartJ A D p k a b).toLinearMap
    ⟨hi, LinearMap.injective_iff_surjective.mp hi⟩).toContinuousLinearEquiv, rfl⟩

/-- A transverse normalized skew-kernel chart has a real absorption curve. -/
public theorem exists_real_absorption_curve (A D : SliceMatrix) (p₀ k a b : SliceVector)
    (hp₀ : NormalizedPoint p₀) (hker : assemblySkew A *ᵥ p₀ = 0)
    (hk : assemblySkew A *ᵥ k = 0)
    (ha : ∑ i, a i = 0) (hb : ∑ i, b i = 0)
    (hframe : Matrix.det (![p₀, k, a, b] : SliceMatrix) ≠ 0)
    (hab : a ⬝ᵥ (assemblySkew A *ᵥ b) ≠ 0)
    (ht : k ⬝ᵥ (assemblySkew D *ᵥ p₀) ≠ 0) :
    ∃ (p z : ℝ → SliceVector) (η : ℝ → ℝ),
      p 0 = p₀ ∧ z 0 = 0 ∧ η 0 = 0 ∧ ContinuousAt p 0 ∧ ContinuousAt η 0 ∧
        ∀ᶠ ε in 𝓝 (0 : ℝ), AbsorptionEquations A D (p ε) (z ε) (η ε) ε := by
  let f := chartTests A D p₀ k a b
  have hf := (chartTests_smooth A D p₀ k a b hp₀.1).hasStrictFDerivAt_fderiv
    (by norm_num : (1 : WithTop ℕ∞) ≠ 0)
  have hj : (fderiv ℝ f (0, 0)).comp
      (ContinuousLinearMap.inr ℝ ℝ (Fin 3 → ℝ)) = chartJ A D p₀ k a b := by
    exact (hf.hasFDerivAt.comp 0
      (ContinuousLinearMap.inr ℝ ℝ (Fin 3 → ℝ)).hasFDerivAt).unique
        (chartTests_partial A D p₀ k a b)
  have hzero : f (0, 0) = 0 := by
    ext i
    simp [f, chartTests, chartPoint, absorptionLift_zero, hker]
  obtain ⟨q, hq, hc, he⟩ := real_local_zero_curve f 0 _ hf
    (hj ▸ chartJ_invertible A D p₀ k a b hk hab ht) hzero
  let p : ℝ → SliceVector := fun ε => chartPoint p₀ a b (q ε)
  have hpbase : p 0 = p₀ := by simp [p, chartPoint, hq]
  have hp : ContinuousAt p 0 := by
    exact (show Continuous (chartPoint p₀ a b) by unfold chartPoint; fun_prop).continuousAt.comp hc
  refine ⟨p, fun ε => absorptionLift D (p ε) ε, fun ε => q ε 2,
    hpbase, by simp [absorptionLift_zero], by simp [hq], hp,
    (continuous_apply 2).continuousAt.comp hc, ?_⟩
  have hn (ε : ℝ) : ∑ i, p ε i = 1 := by
    simp [p, chartPoint, Finset.sum_add_distrib, ← Finset.mul_sum, hp₀.2, ha, hb]
  filter_upwards [he, eventually_absorptionLiftMatrix_det_ne_zero D p hp,
    eventually_absorption_frame p k a b hp (by simpa [hpbase] using hp₀.1)
      (by simpa [hpbase] using hframe)] with ε he hd hfr
  apply (absorption_equations_iff_three_tests A D (p ε) k a b (q ε 2) ε
    ⟨hfr.1, hn ε⟩ hd hfr.2).mpr
  have hz (i : Fin 3) := congrFun he i
  exact ⟨by simpa [f, chartTests, p] using hz 2,
    by simpa [f, chartTests, p] using hz 0,
    by simpa [f, chartTests, p] using hz 1⟩


/-- Real feedback absorption with explicit algebraic transverse-frame data.
The cubic hypothesis concerns the actual Krylov residual operator. -/
public theorem fourSlice_real_absorption_hasRankLe_eight
    (Ω M A D : SliceMatrix) (u w k μ : SliceVector) (v : Fin 4 → SliceVector)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M) (hμ : Function.Injective μ)
    (hv : ∀ i, (M - vecMulVec u (Ω *ᵥ u)) *ᵥ v i = μ i • v i)
    (hv0 : ∀ i, v i ≠ 0)
    (hu : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) u).det ≠ 0)
    (hw : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) w).det ≠ 0)
    (hnorm : (Ω *ᵥ u) ⬝ᵥ w = 1)
    (hker : (Ω * A - A.transpose * Ω) *ᵥ w = 0)
    (hk : (Ω * A - A.transpose * Ω) *ᵥ k = 0)
    (ht : k ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ w) ≠ 0)
    (hcomp : ∃ a b : SliceVector, (Ω *ᵥ u) ⬝ᵥ a = 0 ∧
      (Ω *ᵥ u) ⬝ᵥ b = 0 ∧
      Matrix.det (![w, k, a, b] : SliceMatrix) ≠ 0 ∧
      a ⬝ᵥ ((Ω * A - A.transpose * Ω) *ᵥ b) ≠ 0)
    (hC3 : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u w * A -
        Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u (A *ᵥ w)).charpoly / X =
        (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  obtain ⟨S, d, hS, hd, hform, hMc, hF, hcoord, hp₀⟩ :=
    normalized_cyclic_feedback_data Ω M u w μ v hΩ hΩ0 hM hμ hv hv0 hu hw hnorm
  obtain ⟨a, b, ha, hb, hframe, hab⟩ := hcomp
  have hrow : (Ω *ᵥ u) ᵥ* S.val = fun _ => 1 := by
    have hx : S.val.transpose *ᵥ (Ω *ᵥ u) = diagonal d *ᵥ (S.inv *ᵥ u) := by
      rw [← hform]
      simp only [← Matrix.mulVec_mulVec, Matrix.mulVec_mulVec u S.val S.inv,
        S.val_inv, Matrix.one_mulVec]
    rw [Matrix.mulVec_transpose, hcoord] at hx
    rw [hx]
    ext i
    simpa only [Matrix.mulVec_diagonal] using mul_inv_cancel₀ (hd i)
  have hsum (x : SliceVector) (hx : (Ω *ᵥ u) ⬝ᵥ x = 0) :
      ∑ i, (S.inv *ᵥ x) i = 0 := by
    have he := Matrix.dotProduct_mulVec (Ω *ᵥ u) S.val (S.inv *ᵥ x)
    rw [Matrix.mulVec_mulVec, S.val_inv, Matrix.one_mulVec, hrow, hx] at he
    simpa [dotProduct] using he.symm
  have hframe' : Matrix.det
      (![S.inv *ᵥ w, S.inv *ᵥ k, S.inv *ᵥ a, S.inv *ᵥ b] : SliceMatrix) ≠ 0 := by
    have he : (![S.inv *ᵥ w, S.inv *ᵥ k, S.inv *ᵥ a, S.inv *ᵥ b] : SliceMatrix) =
        (Matrix.of ![w, k, a, b] : SliceMatrix) * S.inv.transpose := by
      ext i j
      fin_cases i <;> simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, mul_comm]
    rw [he, Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero hframe (Matrix.isUnits_det_units S⁻¹).ne_zero
  have hpair (C : SliceMatrix) (x y : SliceVector) :
      (S.inv *ᵥ x) ⬝ᵥ (assemblySkew (S.val.transpose * Ω * C * S.val) *ᵥ
        (S.inv *ᵥ y)) = x ⬝ᵥ ((Ω * C - C.transpose * Ω) *ᵥ y) := by
    rw [absorption_skew_congruence Ω C S.val hΩ, congruence_pairing_coordinates]
  obtain ⟨p, z, η, hpbase, hzbase, hηbase, hp, hη, hcurve⟩ :=
    exists_real_absorption_curve (S.val.transpose * Ω * A * S.val)
      (S.val.transpose * Ω * D * S.val) (S.inv *ᵥ w) (S.inv *ᵥ k)
      (S.inv *ᵥ a) (S.inv *ᵥ b) hp₀
      (absorption_skew_kernel_coordinates Ω A S w hΩ hker)
      (absorption_skew_kernel_coordinates Ω A S k hΩ hk)
      (hsum a ha) (hsum b hb) hframe'
      (by simpa only [hpair] using hab) (by simpa only [hpair] using ht)
  exact hasRankLe_eight_of_feedback_absorption_curve Ω M A D S d μ u w
    hΩ hΩ0 hd hform hMc hu hF hcoord hp₀.1 hker
    p z η hp hη hpbase hηbase hcurve hC3


end Maxrank444.Real.FourSlice
