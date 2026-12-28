module

public import Maxrank444.Real.FourSliceRealAbsorptionFinal
import Maxrank444.Real.BranchIVAndTriangularAbsorptionRank8
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
Building blocks for R55 Theorem T. These lemmas address the root-opening and
adjugate-pairing steps. The implication from H1--H6 to absorption data is not
asserted in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter Set
open scoped Topology

/-- The nilpotent part of the double-Jordan pencil. -/
public def nilpotentPart (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) :=
  M ^ 2 - d • 1

/-- Both permitted choices in H5, with `false` meaning the constant polynomial. -/
public def jordanDirection (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) (linear : Bool) :=
  nilpotentPart M d * (if linear then M else 1)

/-- The unipotent change of cyclic vector. -/
public def cyclicChange (L : Matrix (Fin 4) (Fin 4) ℝ) (s : ℝ) := 1 + s • L

/-- The interpolation residual before the unipotent change. -/
public def interpolationResidual (M A : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) := A - Div443.krylovOperator M v (A *ᵥ v)

/-- The feedback quartic in Step 1, with its plus sign fixed explicitly. -/
public def feedbackPolynomial (d h : ℝ) (q : ℝ[X]) : ℝ[X] :=
  (X ^ 2 - C d) ^ 2 + C h * q

/-- The ordinary monic cubic discriminant. -/
public def cubicDiscriminant (b c e : ℝ) : ℝ :=
  b ^ 2 * c ^ 2 - 4 * c ^ 3 - 4 * b ^ 3 * e - 27 * e ^ 2 + 18 * b * c * e

/-- Cayley--Hamilton gives the nilpotence used in Step 0 directly from H1. -/
public theorem nilpotentPart_sq_zero (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ)
    (hchi : M.charpoly = (X ^ 2 - C d) ^ 2) :
    nilpotentPart M d * nilpotentPart M d = 0 := by
  have h := Matrix.aeval_self_charpoly M
  rw [hchi] at h
  simpa [nilpotentPart, pow_two, Algebra.algebraMap_eq_smul_one] using h

public theorem nilpotentPart_commutes (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ) :
    nilpotentPart M d * M = M * nilpotentPart M d := by
  simp [nilpotentPart, Matrix.sub_mul, Matrix.mul_sub, pow_succ, Matrix.mul_assoc]

public theorem jordanDirection_sq_zero (M : Matrix (Fin 4) (Fin 4) ℝ) (d : ℝ)
    (hchi : M.charpoly = (X ^ 2 - C d) ^ 2) (linear : Bool) :
    jordanDirection M d linear * jordanDirection M d linear = 0 := by
  have hn := nilpotentPart_sq_zero M d hchi
  have hc := nilpotentPart_commutes M d
  cases linear
  · simpa [jordanDirection] using hn
  · simp only [jordanDirection, ↓reduceIte]
    calc
      _ = nilpotentPart M d * (M * nilpotentPart M d) * M := by noncomm_ring
      _ = nilpotentPart M d * (nilpotentPart M d * M) * M := by rw [hc]
      _ = (nilpotentPart M d * nilpotentPart M d) * (M * M) := by noncomm_ring
      _ = 0 := by rw [hn, Matrix.zero_mul]

public theorem interpolationResidual_apply (M A : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) (hv : (Div443.realKrylov M v).det ≠ 0) :
    interpolationResidual M A v *ᵥ v = 0 := by
  simp [interpolationResidual, Matrix.sub_mulVec, Div443.krylovOperator_apply M v _ hv]

public theorem cyclicChange_inverse (L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L * L = 0) (s : ℝ) :
    cyclicChange L s * cyclicChange L (-s) = 1 := by
  simp only [cyclicChange, Matrix.add_mul, Matrix.mul_add, Matrix.one_mul,
    Matrix.mul_one, Matrix.smul_mul, Matrix.mul_smul, hL, smul_zero]
  module

public theorem cyclicChange_residual (L B : Matrix (Fin 4) (Fin 4) ℝ) (s : ℝ) :
    cyclicChange L (-s) * B = B - s • (L * B) := by
  simp [cyclicChange, Matrix.add_mul, sub_eq_add_neg]

public theorem cyclicChange_apply (L : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) (s : ℝ) :
    cyclicChange L s *ᵥ v = v + s • (L *ᵥ v) := by
  simp [cyclicChange, Matrix.add_mulVec, Matrix.smul_mulVec]

/-- Step 5 uses the full adjugate factorization; no division by `vᵀΩv` occurs. -/
public theorem trace_adjugate_pairing
    (B c Ω : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) (κ : ℝ)
    (hadj : B.adjugate = κ • vecMulVec v (Ω *ᵥ v)) :
    (B.adjugate * c).trace = κ * ((Ω *ᵥ v) ⬝ᵥ (c *ᵥ v)) := by
  rw [hadj, Matrix.smul_mul, Matrix.trace_smul, Matrix.vecMulVec_mul,
    Matrix.trace_vecMulVec]
  simp only [smul_eq_mul, dotProduct_comm v, Matrix.dotProduct_mulVec]

/-- Once the adjugate identity is proved, nonzero e3 forces nonzero sigma,
even when the original cyclic vector is isotropic. -/
public theorem sigma_ne_zero_of_adjugate_trace
    (B c Ω : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) (κ : ℝ)
    (hadj : B.adjugate = κ • vecMulVec v (Ω *ᵥ v))
    (he : (B.adjugate * c).trace ≠ 0) :
    (Ω *ᵥ v) ⬝ᵥ (c *ᵥ v) ≠ 0 := by
  rw [trace_adjugate_pairing B c Ω v κ hadj] at he
  exact (mul_ne_zero_iff.mp he).2

public theorem sigma_affine (L Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) (s : ℝ) :
    (Ω *ᵥ v) ⬝ᵥ (cyclicChange L s *ᵥ v) =
      (Ω *ᵥ v) ⬝ᵥ v + s * ((Ω *ᵥ v) ⬝ᵥ (L *ᵥ v)) := by
  rw [cyclicChange_apply, dotProduct_add, dotProduct_smul, smul_eq_mul]

/-- The rank-and-kernels part of Step 5, stated independently of any
Jordan normal form. The coordinate selected in this proof is a nonzero
coordinate of v, not the possibly zero quadratic pairing of v with itself. -/
public theorem adjugate_eq_of_one_dimensional_kernels
    (B Ω : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (hv : v ≠ 0) (hdet : B.det = 0)
    (hker : ∀ x, B *ᵥ x = 0 → ∃ a : ℝ, x = a • v)
    (hleft : ∀ x, x ᵥ* B = 0 → ∃ a : ℝ, x = a • (Ω *ᵥ v)) :
    ∃ κ : ℝ, B.adjugate = κ • vecMulVec v (Ω *ᵥ v) := by
  classical
  have hcol (j : Fin 4) : B *ᵥ (fun i => B.adjugate i j) = 0 := by
    have h := congrArg (fun T : Matrix (Fin 4) (Fin 4) ℝ => fun i => T i j)
      (Matrix.mul_adjugate B)
    ext i
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, hdet] using congrFun h i
  choose a ha using fun j => hker _ (hcol j)
  obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
    simpa only [ne_eq, funext_iff, Pi.zero_apply, not_forall] using hv
  have hrow : B.adjugate i ᵥ* B = 0 := by
    have h := congrArg (fun T : Matrix (Fin 4) (Fin 4) ℝ => T i)
      (Matrix.adjugate_mul B)
    ext j
    simpa [Matrix.mul_apply, Matrix.vecMul, dotProduct, hdet] using congrFun h j
  obtain ⟨b, hb⟩ := hleft _ hrow
  refine ⟨b / v i, ?_⟩
  ext j k
  have haj := congrFun (ha k) j
  have hai := congrFun (ha k) i
  have hbi := congrFun hb k
  simp only [Pi.smul_apply, smul_eq_mul] at haj hai hbi
  simp only [Matrix.smul_apply, smul_eq_mul, Matrix.vecMulVec_apply]
  rw [haj]
  have haival : a k = B.adjugate i k / v i := (eq_div_iff hi).mpr hai.symm
  rw [haival, hbi]
  ring

/-- Nonzero adjugate yields a nonzero proportionality scalar. -/
public theorem adjugate_scalar_ne_zero
    (B Ω : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) (κ : ℝ)
    (hadj : B.adjugate = κ • vecMulVec v (Ω *ᵥ v)) (hn : B.adjugate ≠ 0) :
    κ ≠ 0 := by
  intro h
  simp [h] at hadj
  exact hn hadj

/-- The actual polynomial-sum Krylov residual always kills w. -/
public theorem krylov_residual_apply (F A : Matrix (Fin 4) (Fin 4) ℝ)
    (u w : Fin 4 → ℝ) (hu : (Div443.realKrylov F u).det ≠ 0) :
    (Div443.krylovOperator F u w * A - Div443.krylovOperator F u (A *ᵥ w)) *ᵥ w = 0 := by
  simp only [Matrix.sub_mulVec, ← Matrix.mulVec_mulVec]
  rw [Div443.krylovOperator_exchange F u w (A *ᵥ w) hu, sub_self]

/-- Root data can be passed to the sealed theorem without postulating
eigenvectors. This is the final spectral bridge; constructing its frame
and root hypotheses from H1--H6 is a separate obligation. -/
public theorem hasRankLe_eight_of_root_and_frame_data
    (Ω M A D : Matrix (Fin 4) (Fin 4) ℝ) (u w k mu : Fin 4 → ℝ)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M) (hmu : Function.Injective mu)
    (hroots : ∀ i, (M - vecMulVec u (Ω *ᵥ u)).charpoly.eval (mu i) = 0)
    (hu : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) u).det ≠ 0)
    (hw : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) w).det ≠ 0)
    (hnorm : (Ω *ᵥ u) ⬝ᵥ w = 1)
    (hker : (Ω * A - A.transpose * Ω) *ᵥ w = 0)
    (hk : (Ω * A - A.transpose * Ω) *ᵥ k = 0)
    (ht : k ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ w) ≠ 0)
    (hcomp : ∃ a b : Fin 4 → ℝ, (Ω *ᵥ u) ⬝ᵥ a = 0 ∧ (Ω *ᵥ u) ⬝ᵥ b = 0 ∧
      Matrix.det (![w, k, a, b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
      a ⬝ᵥ ((Ω * A - A.transpose * Ω) *ᵥ b) ≠ 0)
    (hC3 : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u w * A -
        Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u (A *ᵥ w)).charpoly / X =
        (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  classical
  have he (i : Fin 4) : Module.End.HasEigenvalue
      (M - vecMulVec u (Ω *ᵥ u)).toLin' (mu i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot]
    exact hroots i
  choose v hv using fun i => (he i).exists_hasEigenvector
  exact FourSlice.fourSlice_real_absorption_hasRankLe_eight Ω M A D u w k mu v
    hΩ hΩ0 hM hmu (fun i => (hv i).apply_eq_smul) (fun i => (hv i).2)
    hu hw hnorm hker hk ht hcomp hC3

private theorem strict_root_between {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (hs : f a * f b < 0) :
    ∃ x, a < x ∧ x < b ∧ f x = 0 := by
  have hn : f a ≠ 0 ∧ f b ≠ 0 := ⟨by intro h; simp [h] at hs,
    by intro h; simp [h] at hs⟩
  obtain ⟨x, hx, hz⟩ : ∃ x ∈ Icc a b, f x = 0 := by
    rcases mul_neg_iff.mp hs with h | h
    · exact intermediate_value_Icc' hab.le hf.continuousOn ⟨h.2.le, h.1.le⟩
    · exact intermediate_value_Icc hab.le hf.continuousOn ⟨h.1.le, h.2.le⟩
  exact ⟨x, lt_of_le_of_ne hx.1 (fun h => hn.1 (h ▸ hz)),
    lt_of_le_of_ne hx.2 (fun h => hn.2 (h ▸ hz)), hz⟩

/-- The five alternating signs give four roots in disjoint intervals. -/
public theorem four_roots_of_alternating_signs (p : ℝ[X])
    (a b c d e : ℝ) (hab : a < b) (hbc : b < c) (hcd : c < d) (hde : d < e)
    (ha : 0 < p.eval a) (hb : p.eval b < 0) (hc : 0 < p.eval c)
    (hd : p.eval d < 0) (he : 0 < p.eval e) :
    ∃ x₀ x₁ x₂ x₃ : ℝ,
      a < x₀ ∧ x₀ < b ∧ b < x₁ ∧ x₁ < c ∧ c < x₂ ∧ x₂ < d ∧ d < x₃ ∧ x₃ < e ∧
      p.eval x₀ = 0 ∧ p.eval x₁ = 0 ∧ p.eval x₂ = 0 ∧ p.eval x₃ = 0 := by
  obtain ⟨x₀, h₀, h₀', hz₀⟩ := strict_root_between p.continuous hab
    (mul_neg_of_pos_of_neg ha hb)
  obtain ⟨x₁, h₁, h₁', hz₁⟩ := strict_root_between p.continuous hbc
    (mul_neg_of_neg_of_pos hb hc)
  obtain ⟨x₂, h₂, h₂', hz₂⟩ := strict_root_between p.continuous hcd
    (mul_neg_of_pos_of_neg hc hd)
  obtain ⟨x₃, h₃, h₃', hz₃⟩ := strict_root_between p.continuous hde
    (mul_neg_of_neg_of_pos hd he)
  exact ⟨x₀, x₁, x₂, x₃, h₀, h₀', h₁, h₁', h₂, h₂', h₃, h₃', hz₀, hz₁, hz₂, hz₃⟩

/-- Fixed finite outer endpoints suffice: small positive feedback opens all
four roots, without a uniform bound on the correction polynomial. -/
public theorem eventually_four_feedback_roots (d : ℝ) (hd : 0 < d) (q : ℝ[X])
    (hqminus : q.eval (-Real.sqrt d) < 0) (hqplus : q.eval (Real.sqrt d) < 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), 0 < h →
      ∃ x₀ x₁ x₂ x₃ : ℝ,
        x₀ < -Real.sqrt d ∧ -Real.sqrt d < x₁ ∧ x₁ < 0 ∧
        0 < x₂ ∧ x₂ < Real.sqrt d ∧ Real.sqrt d < x₃ ∧
        (feedbackPolynomial d h q).eval x₀ = 0 ∧
        (feedbackPolynomial d h q).eval x₁ = 0 ∧
        (feedbackPolynomial d h q).eval x₂ = 0 ∧
        (feedbackPolynomial d h q).eval x₃ = 0 := by
  let lam := Real.sqrt d
  have hlam : 0 < lam := Real.sqrt_pos.mpr hd
  have hlam2 : lam ^ 2 = d := Real.sq_sqrt hd.le
  have hc (x : ℝ) : Continuous (fun h : ℝ => (feedbackPolynomial d h q).eval x) := by
    simp only [feedbackPolynomial, eval_add, eval_pow, eval_sub, eval_X, eval_C, eval_mul]
    fun_prop
  have hpos (x : ℝ) (hx : x ^ 2 - d ≠ 0) :
      ∀ᶠ h in 𝓝 (0 : ℝ), 0 < (feedbackPolynomial d h q).eval x := by
    apply (hc x).continuousAt.eventually (isOpen_Ioi.mem_nhds _)
    simpa [feedbackPolynomial] using sq_pos_of_ne_zero hx
  have hleft := hpos (-2 * lam) (by nlinarith : (-2 * lam) ^ 2 - d ≠ 0)
  have hmiddle := hpos 0 (by linarith : (0 : ℝ) ^ 2 - d ≠ 0)
  have hright := hpos (2 * lam) (by nlinarith : (2 * lam) ^ 2 - d ≠ 0)
  filter_upwards [hleft, hmiddle, hright] with h hl hm hr
  intro hh
  have hminus : (feedbackPolynomial d h q).eval (-lam) < 0 := by
    simpa [feedbackPolynomial, hlam2, lam] using mul_neg_of_pos_of_neg hh hqminus
  have hplus : (feedbackPolynomial d h q).eval lam < 0 := by
    simpa [feedbackPolynomial, hlam2] using mul_neg_of_pos_of_neg hh hqplus
  obtain ⟨x₀, x₁, x₂, x₃, _, h₀, h₁, h₁', h₂, h₂', h₃, _, hz₀, hz₁, hz₂, hz₃⟩ :=
    four_roots_of_alternating_signs (feedbackPolynomial d h q)
      (-2 * lam) (-lam) 0 lam (2 * lam) (by linarith) (by linarith)
      hlam (by linarith) hl hminus hm hplus hr
  exact ⟨x₀, x₁, x₂, x₃, h₀, h₁, h₁', h₂, h₂', h₃, hz₀, hz₁, hz₂, hz₃⟩

/-- The residual cubic's positive discriminant and nonzero constant term
persist together under continuous coefficient perturbations. -/
public theorem eventually_three_residual_roots
    (b c e : ℝ → ℝ) (hb : ContinuousAt b 0) (hc : ContinuousAt c 0)
    (he : ContinuousAt e 0) (hdisc : 0 < cubicDiscriminant (b 0) (c 0) (e 0))
    (he0 : e 0 ≠ 0) :
    ∀ᶠ h in 𝓝 (0 : ℝ), e h ≠ 0 ∧
      ∃ x y z : ℝ, x < y ∧ y < z ∧
        x ^ 3 + b h * x ^ 2 + c h * x + e h = 0 ∧
        y ^ 3 + b h * y ^ 2 + c h * y + e h = 0 ∧
        z ^ 3 + b h * z ^ 2 + c h * z + e h = 0 := by
  have hd : ContinuousAt (fun h => cubicDiscriminant (b h) (c h) (e h)) 0 := by
    unfold cubicDiscriminant
    fun_prop
  filter_upwards [hd.eventually (isOpen_Ioi.mem_nhds hdisc), he.eventually_ne he0] with h hh hn
  exact ⟨hn, real_cubic_three_distinct_roots_of_disc_pos (b h) (c h) (e h) hh⟩

end Maxrank444.Real.DoubleJordan
