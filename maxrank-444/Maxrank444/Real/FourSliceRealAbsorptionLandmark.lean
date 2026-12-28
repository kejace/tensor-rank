module

public import Maxrank444.Real.FourSliceRealAbsorptionSealed
import Mathlib.Topology.Instances.Matrix

/-!
Exact elimination of the lifting variable and recovery of the omitted equation
in the real absorption chart. The implicit-function chart is not yet constructed.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped BigOperators Topology

/-- The polynomial weighted residual, including at points with zero coordinates. -/
def absorptionWeighted (D : SliceMatrix) (p : SliceVector) : SliceMatrix :=
  diagonal p * D - diagonal (p ᵥ* D)

/-- The matrix multiplying the lifting variable in the middle equation. -/
def absorptionLiftMatrix (D : SliceMatrix) (p : SliceVector) (ε : ℝ) : SliceMatrix :=
  1 + ε • absorptionWeighted D p

/-- Exact elimination of the lifting variable on the invertible locus. -/
def absorptionLift (D : SliceMatrix) (p : SliceVector) (ε : ℝ) : SliceVector :=
  (absorptionLiftMatrix D p ε)⁻¹ *ᵥ
    (ε • (diagonal p * assemblySkew D) *ᵥ p)

public theorem absorptionWeighted_eq (D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    absorptionWeighted D p = diagonal p * assemblyResidual D p := by
  exact (weighted_residual_eq D p hp).symm

public theorem absorptionLift_zero (D : SliceMatrix) (p : SliceVector) :
    absorptionLift D p 0 = 0 := by
  simp [absorptionLift, absorptionLiftMatrix]

public theorem absorptionLift_equation (D : SliceMatrix) (p : SliceVector) (ε : ℝ)
    (hp : ∀ i, p i ≠ 0) (hdet : (absorptionLiftMatrix D p ε).det ≠ 0) :
    (1 + ε • (diagonal p * assemblyResidual D p)) *ᵥ absorptionLift D p ε =
      ε • (diagonal p * assemblySkew D) *ᵥ p := by
  rw [← absorptionWeighted_eq D p hp]
  change absorptionLiftMatrix D p ε *ᵥ _ = _
  rw [absorptionLift, Matrix.mulVec_mulVec,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hdet), Matrix.one_mulVec]

/-- The full residual always lies in the hyperplane annihilated by `p`. -/
public theorem absorption_residual_orthogonal (A D : SliceMatrix) (p z : SliceVector)
    (η : ℝ) (hp : ∀ i, p i ≠ 0) :
    p ⬝ᵥ ((assemblySkew A - η • assemblySkew D) *ᵥ p -
      absorptionL₁ A D p η *ᵥ z) = 0 := by
  have hleft : p ᵥ* absorptionL₁ A D p η = 0 := by
    simp [absorptionL₁, Matrix.vecMul_sub, Matrix.vecMul_smul,
      assemblyResidual_vecMul A p hp, assemblyResidual_vecMul D p hp]
  have hright : (assemblySkew A - η • assemblySkew D) *ᵥ p =
      absorptionL₁ A D p η *ᵥ p := by
    simp [absorptionL₁, Matrix.sub_mulVec, Matrix.smul_mulVec,
      assemblyResidual_mulVec A p hp, assemblyResidual_mulVec D p hp]
  rw [hright, dotProduct_sub, Matrix.dotProduct_mulVec,
    Matrix.dotProduct_mulVec, hleft, zero_dotProduct, zero_dotProduct, sub_self]

/-- Three fixed tests together with the automatic left-kernel equation
recover all four entries of the residual. -/
public theorem absorption_residual_eq_zero_iff_three_tests
    (A D : SliceMatrix) (p z k l₀ l₁ : SliceVector) (η : ℝ)
    (hp : ∀ i, p i ≠ 0)
    (hframe : Matrix.det (![p, k, l₀, l₁] : SliceMatrix) ≠ 0) :
    let G := (assemblySkew A - η • assemblySkew D) *ᵥ p -
      absorptionL₁ A D p η *ᵥ z
    G = 0 ↔ k ⬝ᵥ G = 0 ∧ l₀ ⬝ᵥ G = 0 ∧ l₁ ⬝ᵥ G = 0 := by
  dsimp only
  constructor
  · intro h
    simp [h]
  · rintro ⟨hk, h₀, h₁⟩
    apply Matrix.mulVec_injective_iff_isUnit.mpr
      ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hframe))
    ext i
    fin_cases i
    · simpa [Matrix.mulVec] using absorption_residual_orthogonal A D p z η hp
    · simpa [Matrix.mulVec] using hk
    · simpa [Matrix.mulVec] using h₀
    · simpa [Matrix.mulVec] using h₁

/-- On the invertible locus, the middle equation determines `z` uniquely. -/
public theorem absorptionLift_unique (D : SliceMatrix) (p z : SliceVector) (ε : ℝ)
    (hp : ∀ i, p i ≠ 0) (hdet : (absorptionLiftMatrix D p ε).det ≠ 0)
    (hz : (1 + ε • (diagonal p * assemblyResidual D p)) *ᵥ z =
      ε • (diagonal p * assemblySkew D) *ᵥ p) :
    z = absorptionLift D p ε := by
  apply Matrix.mulVec_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet))
  simpa only [absorptionLiftMatrix, absorptionWeighted_eq D p hp] using
    hz.trans (absorptionLift_equation D p ε hp hdet).symm

/-- Exact three-equation reduction after eliminating the lifting variable. -/
public theorem absorption_equations_iff_three_tests
    (A D : SliceMatrix) (p k l₀ l₁ : SliceVector) (η ε : ℝ)
    (hp : NormalizedPoint p)
    (hdet : (absorptionLiftMatrix D p ε).det ≠ 0)
    (hframe : Matrix.det (![p, k, l₀, l₁] : SliceMatrix) ≠ 0) :
    let z := absorptionLift D p ε
    let G := (assemblySkew A - η • assemblySkew D) *ᵥ p -
      absorptionL₁ A D p η *ᵥ z
    AbsorptionEquations A D p z η ε ↔
      k ⬝ᵥ G = 0 ∧ l₀ ⬝ᵥ G = 0 ∧ l₁ ⬝ᵥ G = 0 := by
  dsimp only
  have ht := absorption_residual_eq_zero_iff_three_tests A D p
    (absorptionLift D p ε) k l₀ l₁ η hp.1 hframe
  dsimp only at ht
  rw [← ht]
  exact ⟨fun h => h.2.2, fun h =>
    ⟨hp, absorptionLift_equation D p ε hp.1 hdet, h⟩⟩

/-- The determinant needed for elimination is nonzero near the base point. -/
public theorem eventually_absorptionLiftMatrix_det_ne_zero (D : SliceMatrix)
    (p : ℝ → SliceVector) (hp : ContinuousAt p 0) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), (absorptionLiftMatrix D (p ε) ε).det ≠ 0 := by
  have hB : ContinuousAt (fun ε => absorptionWeighted D (p ε)) 0 := by
    exact (show Continuous (fun v => absorptionWeighted D v) by
      unfold absorptionWeighted
      fun_prop).continuousAt.comp hp
  have hc : ContinuousAt (fun ε => (absorptionLiftMatrix D (p ε) ε).det) 0 := by
    exact continuous_id.matrix_det.continuousAt.comp
      (continuousAt_const.add (continuousAt_id.smul hB))
  apply hc.eventually_ne
  simp [absorptionLiftMatrix]

/-- Nonzero coordinates and an invertible testing frame persist along a
continuous curve. The coordinate sum is a separate affine chart condition. -/
public theorem eventually_absorption_frame (p : ℝ → SliceVector)
    (k l₀ l₁ : SliceVector) (hp : ContinuousAt p 0)
    (hp0 : ∀ i, p 0 i ≠ 0)
    (hframe : Matrix.det (![p 0, k, l₀, l₁] : SliceMatrix) ≠ 0) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), (∀ i, p ε i ≠ 0) ∧
      Matrix.det (![p ε, k, l₀, l₁] : SliceMatrix) ≠ 0 := by
  have hn : ∀ᶠ ε in 𝓝 (0 : ℝ), ∀ i, p ε i ≠ 0 := by
    apply eventually_all.mpr
    intro i
    exact ((continuous_apply i).continuousAt.comp hp).eventually_ne (hp0 i)
  have hc : ContinuousAt (fun ε => Matrix.det (![p ε, k, l₀, l₁] : SliceMatrix)) 0 := by
    exact continuous_id.matrix_det.continuousAt.comp
      ((show Continuous (fun v : SliceVector =>
        (![v, k, l₀, l₁] : SliceMatrix)) by fun_prop).continuousAt.comp hp)
  filter_upwards [hn, hc.eventually_ne hframe] with ε hε hf
  exact ⟨hε, hf⟩

/-- The spectral and coordinate end game for an actual continuous absorption
curve. Curve construction is deliberately an explicit hypothesis here. -/
public theorem hasRankLe_eight_of_feedback_absorption_curve
    (Ω M A D : SliceMatrix) (S : SliceMatrixˣ) (d μ u w : SliceVector)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hd : ∀ i, d i ≠ 0)
    (hform : S.val.transpose * Ω * S.val = diagonal d)
    (hM : S.val.transpose * Ω * M * S.val =
      diagonal (fun i => μ i * d i) + assemblyOnes)
    (hu : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) u).det ≠ 0)
    (hF : M - vecMulVec u (Ω *ᵥ u) = S.val * diagonal μ * S.inv)
    (hcoord : S.inv *ᵥ u = fun i => (d i)⁻¹)
    (hp0 : ∀ i, (S.inv *ᵥ w) i ≠ 0)
    (hker : (Ω * A - A.transpose * Ω) *ᵥ w = 0)
    (p z : ℝ → SliceVector) (η : ℝ → ℝ)
    (hp : ContinuousAt p 0) (hη : ContinuousAt η 0)
    (hpbase : p 0 = S.inv *ᵥ w) (hηbase : η 0 = 0)
    (hcurve : ∀ᶠ ε in 𝓝 (0 : ℝ),
      AbsorptionEquations (S.val.transpose * Ω * A * S.val)
        (S.val.transpose * Ω * D * S.val) (p ε) (z ε) (η ε) ε)
    (hC3 : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u w * A -
        Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u (A *ᵥ w)).charpoly / X =
        (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let B := S.val.transpose * Ω * A * S.val
  let E := S.val.transpose * Ω * D * S.val
  let T : Tensor3 ℝ 4 4 4 := ![diagonal d,
    diagonal (fun i => μ i * d i) + assemblyOnes, B, E]
  have hk : assemblySkew B *ᵥ (S.inv *ᵥ w) = 0 :=
    absorption_skew_kernel_coordinates Ω A S w hΩ hker
  have hR := krylov_residual_spectral_coordinates
    (M - vecMulVec u (Ω *ᵥ u)) A B S μ d u (S.inv *ᵥ w)
    hu hd hp0 hF hcoord (congruence_spectral_coordinates Ω A S d hform) hk
  simp only [Matrix.mulVec_mulVec, S.val_inv, Matrix.one_mulVec] at hR
  have hc := absorption_quotient_continuity B E p η hp hη (by simpa [hpbase] using hp0)
  have ht : HasRankLe T 8 :=
    hasRankLe_eight_of_realC3_curve T d (fun i => μ i * d i)
      (S.inv *ᵥ w) _ S hp0 hR rfl rfl p z η hpbase hηbase hcurve hc.1 hc.2 hC3
  have hunit : IsUnit (S.val.transpose * Ω) := by
    apply (Matrix.isUnit_iff_isUnit_det _).mpr
    apply isUnit_iff_ne_zero.mpr
    rw [Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero (Matrix.isUnits_det_units S).ne_zero hΩ0
  let P : SliceMatrixˣ := hunit.unit
  have hP : P.val = S.val.transpose * Ω := hunit.unit_spec
  apply hasRankLe_eight_of_invertible_coordinates
    (fun i : Fin 4 => ![1, M, A, D] i) P S
  convert ht using 1
  funext i
  fin_cases i <;> simp [T, B, E, hP, hform, hM]




end Maxrank444.Real.FourSlice
