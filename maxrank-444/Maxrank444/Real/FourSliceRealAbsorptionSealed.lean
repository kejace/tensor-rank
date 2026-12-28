module

public import Maxrank444.Real.FourSliceRealAbsorptionTheorem
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Topology.Instances.Matrix

/-!
Normalized real feedback eigenbases, coordinate transport, and the algebraic
transverse Jacobian calculation for four-slice absorption.

The normalized spectral data and automatic quotient continuity are proved here.
Construction of the transverse implicit-function chart, its derivative identity,
and the final theorem `fourSlice_real_absorption_hasRankLe_eight` remain open.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped BigOperators Topology

/-- The rank-one feedback preserves self-adjointness for the given form. -/
public theorem feedback_form_selfadjoint (Ω M : SliceMatrix) (u : SliceVector)
    (hΩ : Ω.transpose = Ω) (hM : M.transpose * Ω = Ω * M) :
    (M - vecMulVec u (Ω *ᵥ u)).transpose * Ω =
      Ω * (M - vecMulVec u (Ω *ᵥ u)) := by
  simp only [Matrix.transpose_sub, Matrix.sub_mul, Matrix.mul_sub,
    Matrix.transpose_vecMulVec, Matrix.vecMulVec_mul, Matrix.mul_vecMulVec, hM]
  rw [← Matrix.mulVec_transpose, hΩ]

/-- Distinct real eigenvalues are orthogonal for a possibly indefinite form. -/
public theorem form_eigenvectors_orthogonal (Ω F : SliceMatrix)
    (hF : F.transpose * Ω = Ω * F) (a b : ℝ) (x y : SliceVector)
    (hx : F *ᵥ x = a • x) (hy : F *ᵥ y = b • y) (hab : a ≠ b) :
    x ⬝ᵥ (Ω *ᵥ y) = 0 := by
  have he : a * (x ⬝ᵥ (Ω *ᵥ y)) = b * (x ⬝ᵥ (Ω *ᵥ y)) := by
    calc
      _ = (F *ᵥ x) ⬝ᵥ (Ω *ᵥ y) := by rw [hx, smul_dotProduct, smul_eq_mul]
      _ = x ⬝ᵥ ((F.transpose * Ω) *ᵥ y) := by
        rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec x F.transpose,
          Matrix.vecMul_transpose]
      _ = _ := by rw [hF, ← Matrix.mulVec_mulVec, hy, Matrix.mulVec_smul,
        dotProduct_smul, smul_eq_mul]
  exact (mul_eq_mul_right_iff.mp he).resolve_left hab

/-- Nonzero overlaps normalize a real simple eigenbasis to the all-ones row. -/
public theorem normalized_real_eigenbasis (F : SliceMatrix) (μ a : SliceVector)
    (v : Fin 4 → SliceVector) (hμ : Function.Injective μ)
    (hv : ∀ i, F *ᵥ v i = μ i • v i) (hv0 : ∀ i, v i ≠ 0)
    (ha : ∀ i, a ⬝ᵥ v i ≠ 0) :
    ∃ S : SliceMatrixˣ, F * S.val = S.val * diagonal μ ∧
      a ᵥ* S.val = (fun _ => 1) := by
  classical
  let r : Fin 4 → SliceVector := fun i => (a ⬝ᵥ v i)⁻¹ • v i
  have hr (i : Fin 4) : Module.End.HasEigenvector F.toLin' (μ i) (r i) := by
    refine ⟨Module.End.mem_eigenspace_iff.mpr ?_, ?_⟩
    · change F *ᵥ r i = μ i • r i
      simp only [r, Matrix.mulVec_smul, hv, smul_smul]
      rw [mul_comm]
    · exact smul_ne_zero (inv_ne_zero (ha i)) (hv0 i)
  let b := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' F.toLin' μ hμ r hr)
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hVS : V * S = 1 := b.toMatrix_mul_toMatrix_flip b₀
  have hcol (i j : Fin 4) : S i j = r j i := by
    simp [S, b₀, b, Module.Basis.toMatrix_apply]
  refine ⟨⟨S, V, hSV, hVS⟩, ?_, ?_⟩
  · ext i j
    rw [Matrix.mul_diagonal]
    have hij := congrFun (hr j).apply_eq_smul i
    simpa [Matrix.toLin'_apply, Matrix.mulVec, dotProduct,
      Matrix.mul_apply, hcol, mul_comm] using hij
  · ext j
    change (∑ i, a i * S i j) = 1
    simp only [hcol]
    change a ⬝ᵥ ((a ⬝ᵥ v j)⁻¹ • v j) = 1
    rw [dotProduct_smul, smul_eq_mul]
    exact inv_mul_cancel₀ (ha j)

/-- Orthogonality diagonalizes the nondegenerate form in a simple eigenbasis. -/
public theorem eigenbasis_form_diagonal (Ω F : SliceMatrix) (S : SliceMatrixˣ)
    (μ : SliceVector) (hμ : Function.Injective μ)
    (hF : F.transpose * Ω = Ω * F) (hΩ : Ω.det ≠ 0)
    (hS : F * S.val = S.val * diagonal μ) :
    ∃ d : SliceVector, (∀ i, d i ≠ 0) ∧
      S.val.transpose * Ω * S.val = diagonal d := by
  let d : SliceVector := fun i => (S.val.transpose * Ω * S.val) i i
  have heig (i : Fin 4) : F *ᵥ (fun k => S.val k i) =
      μ i • (fun k => S.val k i) := by
    ext k
    have hij := congrFun (congrFun hS k) i
    rw [Matrix.mul_diagonal] at hij
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct,
      smul_eq_mul, mul_comm] using hij
  have hd : S.val.transpose * Ω * S.val = diagonal d := by
    ext i j
    by_cases hij : i = j
    · subst j
      simp [d]
    · rw [Matrix.diagonal_apply_ne _ hij, Matrix.mul_assoc]
      change (fun k => S.val k i) ⬝ᵥ (Ω *ᵥ (fun k => S.val k j)) = 0
      exact form_eigenvectors_orthogonal Ω F hF _ _ _ _
        (heig i) (heig j) (fun h => hij (hμ h))
  refine ⟨d, ?_, hd⟩
  have hs : S.val.det ≠ 0 := (Matrix.isUnits_det_units S).ne_zero
  have hn : (diagonal d).det ≠ 0 := by
    rw [← hd, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero (mul_ne_zero hs hΩ) hs
  rw [Matrix.det_diagonal, Finset.prod_ne_zero_iff] at hn
  exact fun i => hn i (Finset.mem_univ i)

/-- The two leading slices in the normalized feedback eigenbasis. -/
public theorem normalized_feedback_congruences (Ω M : SliceMatrix) (u μ : SliceVector)
    (v : Fin 4 → SliceVector) (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M) (hμ : Function.Injective μ)
    (hv : ∀ i, (M - vecMulVec u (Ω *ᵥ u)) *ᵥ v i = μ i • v i)
    (hv0 : ∀ i, v i ≠ 0) (ha : ∀ i, (Ω *ᵥ u) ⬝ᵥ v i ≠ 0) :
    ∃ (S : SliceMatrixˣ) (d : SliceVector), (∀ i, d i ≠ 0) ∧
      S.val.transpose * Ω * S.val = diagonal d ∧
      S.val.transpose * Ω * M * S.val = diagonal (fun i => μ i * d i) + assemblyOnes ∧
      (M - vecMulVec u (Ω *ᵥ u)) = S.val * diagonal μ * S.inv ∧
      (Ω *ᵥ u) ᵥ* S.val = (fun _ => 1) := by
  let F := M - vecMulVec u (Ω *ᵥ u)
  obtain ⟨S, hS, hrow⟩ := normalized_real_eigenbasis F μ (Ω *ᵥ u) v hμ hv hv0 ha
  obtain ⟨d, hd0, hd⟩ := eigenbasis_form_diagonal Ω F S μ hμ
    (feedback_form_selfadjoint Ω M u hΩ hM) hΩ0 hS
  refine ⟨S, d, hd0, hd, ?_, ?_, hrow⟩
  · have hMF : M = F + vecMulVec u (Ω *ᵥ u) := sub_add_cancel _ _ |>.symm
    rw [hMF, Matrix.mul_add, Matrix.add_mul]
    have hfirst : S.val.transpose * Ω * F * S.val =
        diagonal (fun i => μ i * d i) := by
      calc
        _ = (S.val.transpose * Ω) * (F * S.val) := Matrix.mul_assoc _ _ _
        _ = (S.val.transpose * Ω * S.val) * diagonal μ := by
          rw [hS]
          simp only [Matrix.mul_assoc]
        _ = _ := by rw [hd, Matrix.diagonal_mul_diagonal]; congr 1; ext i; exact mul_comm _ _
    rw [hfirst]
    congr 1
    rw [Matrix.mul_vecMulVec, Matrix.vecMulVec_mul, ← Matrix.mulVec_mulVec,
      Matrix.mulVec_transpose, hrow]
    ext i j
    simp [vecMulVec, assemblyOnes]
  · calc
      F = F * (S.val * S.inv) := by rw [S.val_inv, Matrix.mul_one]
      _ = S.val * diagonal μ * S.inv := by rw [← Matrix.mul_assoc, hS]

/-- Affine normalization is coordinate sum one in the normalized basis. -/
public theorem normalized_coordinates_sum (S : SliceMatrixˣ) (a w : SliceVector)
    (ha : a ᵥ* S.val = fun _ => 1) (hw : a ⬝ᵥ w = 1) :
    ∑ i, (S.inv *ᵥ w) i = 1 := by
  have h := Matrix.dotProduct_mulVec a S.val (S.inv *ᵥ w)
  rw [Matrix.mulVec_mulVec, S.val_inv, Matrix.one_mulVec, ha, hw] at h
  simpa [dotProduct] using h.symm

/-- The cyclic generator has reciprocal form-diagonal coordinates. -/
public theorem normalized_generator_coordinates (Ω : SliceMatrix) (S : SliceMatrixˣ)
    (u d : SliceVector) (hd : ∀ i, d i ≠ 0)
    (hform : S.val.transpose * Ω * S.val = diagonal d)
    (hrow : (Ω *ᵥ u) ᵥ* S.val = fun _ => 1) :
    S.inv *ᵥ u = fun i => (d i)⁻¹ := by
  have heq : diagonal d * S.inv = S.val.transpose * Ω := by
    rw [← hform]
    simp only [Matrix.mul_assoc, S.val_inv, Matrix.mul_one]
  have hu : diagonal d *ᵥ (S.inv *ᵥ u) = fun _ => 1 := by
    rw [Matrix.mulVec_mulVec, heq, ← Matrix.mulVec_mulVec,
      Matrix.mulVec_transpose, hrow]
  ext i
  apply mul_left_cancel₀ (hd i)
  rw [mul_inv_cancel₀ (hd i)]
  simpa only [Matrix.mulVec_diagonal] using congrFun hu i

/-- Cyclicity forces every normalized spectral coordinate to be nonzero. -/
public theorem cyclic_normalized_coordinates_ne_zero
    (F : SliceMatrix) (S : SliceMatrixˣ) (μ d u w : SliceVector)
    (hu : (Div443.realKrylov F u).det ≠ 0)
    (hw : (Div443.realKrylov F w).det ≠ 0) (hd : ∀ i, d i ≠ 0)
    (hF : F = S.val * diagonal μ * S.inv)
    (hcoord : S.inv *ᵥ u = fun i => (d i)⁻¹) :
    ∀ i, (S.inv *ᵥ w) i ≠ 0 := by
  have hJ := krylovOperator_spectral_coordinates F S μ d u w hu hd hF hcoord
  have hn := Div443.krylovOperator_det_ne_zero F u w hu hw
  rw [hJ, Matrix.det_mul, Matrix.det_mul] at hn
  have hdiag := (mul_ne_zero_iff.mp (mul_ne_zero_iff.mp hn).1).2
  rw [Matrix.det_diagonal, Finset.prod_ne_zero_iff] at hdiag
  intro i
  exact (mul_ne_zero_iff.mp (hdiag i (Finset.mem_univ i))).2

/-- A cyclic vector cannot be orthogonal to a nonzero form-eigenvector. -/
public theorem cyclic_form_eigenvector_overlap (Ω F : SliceMatrix) (u v : SliceVector)
    (μ : ℝ) (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hF : F.transpose * Ω = Ω * F) (hv : F *ᵥ v = μ • v) (hv0 : v ≠ 0)
    (hu : (Div443.realKrylov F u).det ≠ 0) : (Ω *ᵥ u) ⬝ᵥ v ≠ 0 := by
  intro hz
  let a := Ω *ᵥ v
  have ha : a ᵥ* F = μ • a := by
    change (Ω *ᵥ v) ᵥ* F = μ • (Ω *ᵥ v)
    rw [Matrix.vecMul_mulVec, hΩ, ← hF, ← Matrix.vecMul_vecMul,
      Matrix.vecMul_transpose, hv, Matrix.smul_vecMul,
      ← Matrix.mulVec_transpose, hΩ]
  have hp (n : ℕ) : a ᵥ* F ^ n = μ ^ n • a := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.vecMul_vecMul, ha, Matrix.smul_vecMul, ih,
        smul_smul, pow_succ']
  have hau : a ⬝ᵥ u = 0 := by
    calc
      a ⬝ᵥ u = u ⬝ᵥ (Ω *ᵥ v) := dotProduct_comm _ _
      _ = (u ᵥ* Ω) ⬝ᵥ v := Matrix.dotProduct_mulVec _ _ _
      _ = 0 := by rw [← Matrix.mulVec_transpose, hΩ]; exact hz
  have hK : a ᵥ* Div443.realKrylov F u = 0 := by
    ext j
    change a ⬝ᵥ ((F ^ j.val) *ᵥ u) = 0
    rw [Matrix.dotProduct_mulVec, hp, smul_dotProduct, hau, smul_zero]
  have ha0 : a = 0 := by
    apply Matrix.vecMul_injective_iff_isUnit.mpr
      ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hu))
    simpa using hK
  apply hv0
  apply Matrix.mulVec_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hΩ0))
  simpa using ha0

/-- Spectral normalization, including all cyclic and affine base conditions. -/
public theorem normalized_cyclic_feedback_data (Ω M : SliceMatrix) (u w μ : SliceVector)
    (v : Fin 4 → SliceVector) (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M) (hμ : Function.Injective μ)
    (hv : ∀ i, (M - vecMulVec u (Ω *ᵥ u)) *ᵥ v i = μ i • v i)
    (hv0 : ∀ i, v i ≠ 0)
    (hu : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) u).det ≠ 0)
    (hw : (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) w).det ≠ 0)
    (hnorm : (Ω *ᵥ u) ⬝ᵥ w = 1) :
    ∃ (S : SliceMatrixˣ) (d : SliceVector), S.val.det ≠ 0 ∧ (∀ i, d i ≠ 0) ∧
      S.val.transpose * Ω * S.val = diagonal d ∧
      S.val.transpose * Ω * M * S.val = diagonal (fun i => μ i * d i) + assemblyOnes ∧
      (M - vecMulVec u (Ω *ᵥ u)) = S.val * diagonal μ * S.inv ∧
      S.inv *ᵥ u = (fun i => (d i)⁻¹) ∧ NormalizedPoint (S.inv *ᵥ w) := by
  have hF := feedback_form_selfadjoint Ω M u hΩ hM
  have ha (i : Fin 4) := cyclic_form_eigenvector_overlap Ω _ u (v i) (μ i)
    hΩ hΩ0 hF (hv i) (hv0 i) hu
  obtain ⟨S, d, hd, hform, hMcoord, hFcoord, hrow⟩ :=
    normalized_feedback_congruences Ω M u μ v hΩ hΩ0 hM hμ hv hv0 ha
  have hcoord := normalized_generator_coordinates Ω S u d hd hform hrow
  refine ⟨S, d, (Matrix.isUnits_det_units S).ne_zero, hd, hform, hMcoord,
    hFcoord, hcoord, ?_, ?_⟩
  · exact cyclic_normalized_coordinates_ne_zero _ S μ d u w hu hw hd hFcoord hcoord
  · exact normalized_coordinates_sum S (Ω *ᵥ u) w hrow hnorm

/-- The skew forms transform by congruence in the same normalized coordinates. -/
public theorem absorption_skew_congruence (Ω A S : SliceMatrix)
    (hΩ : Ω.transpose = Ω) :
    assemblySkew (S.transpose * Ω * A * S) =
      S.transpose * (Ω * A - A.transpose * Ω) * S := by
  simp only [assemblySkew, Matrix.transpose_mul, Matrix.transpose_transpose,
    hΩ, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc]

/-- With this definition of the lifting variable, its base value is zero. -/
public theorem absorption_equations_at_zero (A D : SliceMatrix) (p z : SliceVector) :
    AbsorptionEquations A D p z 0 0 ↔
      NormalizedPoint p ∧ z = 0 ∧ assemblySkew A *ᵥ p = 0 := by
  simp only [AbsorptionEquations, zero_smul, add_zero, sub_zero,
    Matrix.one_mulVec]
  constructor
  · rintro ⟨hp, hz, hG⟩
    exact ⟨hp, hz, by simpa [hz] using hG⟩
  · rintro ⟨hp, rfl, hG⟩
    exact ⟨hp, rfl, by simpa using hG⟩

/-- Transversality kills the scalar component of the reduced linearization. -/
public theorem transverse_linearization_kernel (K H : SliceMatrix) (p k x : SliceVector)
    (η : ℝ) (hk : k ᵥ* K = 0) (ht : k ⬝ᵥ (H *ᵥ p) ≠ 0)
    (he : K *ᵥ x - η • (H *ᵥ p) = 0) : η = 0 ∧ K *ᵥ x = 0 := by
  have htη : η * (k ⬝ᵥ (H *ᵥ p)) = 0 := by
    have hh := congrArg (fun y : SliceVector => k ⬝ᵥ y) he
    simp only [dotProduct_sub, dotProduct_smul, Matrix.dotProduct_mulVec k K x,
      hk, zero_dotProduct, dotProduct_zero, smul_eq_mul, zero_sub, neg_eq_zero] at hh
    exact hh
  have hη : η = 0 := (mul_eq_zero.mp htη).resolve_right ht
  exact ⟨hη, by simpa [hη] using he⟩

/-- The paper's block triangular three-variable Jacobian is nonsingular. -/
public theorem transverse_chart_matrix_det (a b c d : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ( !![0, a, -c; -a, 0, -d; 0, 0, -b] : Matrix (Fin 3) (Fin 3) ℝ).det ≠ 0 := by
  have he : ( !![0, a, -c; -a, 0, -d; 0, 0, -b] :
      Matrix (Fin 3) (Fin 3) ℝ).det = -(a * a * b) := by
    simp [Matrix.det_fin_three]
  rw [he]
  exact neg_ne_zero.mpr (mul_ne_zero (mul_ne_zero ha ha) hb)

/-- Division by the nonzero base coordinates is continuous locally. -/
public theorem continuousAt_assemblyResidual (A : SliceMatrix) (p : ℝ → SliceVector)
    (hp : ContinuousAt p 0) (hp0 : ∀ i, p 0 i ≠ 0) :
    ContinuousAt (fun ε => fun i j : Fin 4 => assemblyResidual A (p ε) i j) 0 := by
  have hr : ContinuousAt (fun ε => p ε ᵥ* A) 0 :=
    (show Continuous (fun x : SliceVector => x ᵥ* A) by fun_prop).continuousAt.comp hp
  have hq : ContinuousAt (fun ε => fun i => (p ε ᵥ* A) i / p ε i) 0 := by
    apply continuousAt_pi.mpr
    intro i
    exact ((continuous_apply i).continuousAt.comp hr).div
      ((continuous_apply i).continuousAt.comp hp) (hp0 i)
  exact continuousAt_const.sub (continuous_id.matrix_diagonal.continuousAt.comp hq)

/-- The determinant and evaluated characteristic polynomial conditions follow
from continuity of the parameter curve and its nonzero base coordinates. -/
public theorem absorption_quotient_continuity (A D : SliceMatrix)
    (p : ℝ → SliceVector) (η : ℝ → ℝ)
    (hp : ContinuousAt p 0) (hη : ContinuousAt η 0) (hp0 : ∀ i, p 0 i ≠ 0) :
    ContinuousAt (fun ε => (absorptionC₂ D (p ε) ε).det) 0 ∧
    ∀ x, ContinuousAt (fun ε =>
      ((absorptionC₂ D (p ε) ε)⁻¹ * absorptionC₁ A D (p ε) (η ε)).charpoly.eval x) 0 := by
  have hrA : ContinuousAt (fun ε => assemblyResidual A (p ε)) 0 :=
    continuousAt_assemblyResidual A p hp hp0
  have hrD : ContinuousAt (fun ε => assemblyResidual D (p ε)) 0 :=
    continuousAt_assemblyResidual D p hp hp0
  have hi : ContinuousAt (fun ε => fun i => (p ε i)⁻¹) 0 := by
    apply continuousAt_pi.mpr
    intro i
    exact ((continuous_apply i).continuousAt.comp hp).inv₀ (hp0 i)
  have hH : ContinuousAt (fun ε => assemblyH (p ε)) 0 :=
    (continuous_id.matrix_diagonal.continuousAt.comp hi).sub continuousAt_const
  have h₂ : ContinuousAt (fun ε => absorptionC₂ D (p ε) ε) 0 := by
    exact (show Continuous (fun B : SliceMatrix => assemblyP * B * assemblyE) by
      fun_prop).continuousAt.comp (hH.add (continuousAt_id.smul hrD))
  have h₁ : ContinuousAt (fun ε => absorptionC₁ A D (p ε) (η ε)) 0 := by
    exact (show Continuous (fun B : SliceMatrix => assemblyP * B * assemblyE) by
      fun_prop).continuousAt.comp (hrA.sub (hη.smul hrD))
  have hdet : ContinuousAt (fun ε => (absorptionC₂ D (p ε) ε).det) 0 :=
    continuous_id.matrix_det.continuousAt.comp h₂
  have hinv : ContinuousAt (fun ε => (absorptionC₂ D (p ε) ε)⁻¹) 0 := by
    apply (continuousAt_matrix_inv _ ?_).comp h₂
    have heq : (Ring.inverse : ℝ → ℝ) = Inv.inv :=
      funext fun x => Ring.inverse_eq_inv x
    rw [heq]
    exact continuousAt_inv₀ (absorptionC₂_zero_det D (p 0) hp0)
  refine ⟨hdet, ?_⟩
  intro x
  simp only [Matrix.eval_charpoly]
  exact continuous_id.matrix_det.continuousAt.comp (continuousAt_const.sub (hinv.mul h₁))

/-- Applying a congruence to inverse coordinates cancels the right basis change. -/
public theorem congruence_mulVec_coordinates (S : SliceMatrixˣ) (B : SliceMatrix)
    (w : SliceVector) :
    (S.val.transpose * B * S.val) *ᵥ (S.inv *ᵥ w) =
      S.val.transpose *ᵥ (B *ᵥ w) := by
  simp only [← Matrix.mulVec_mulVec, Matrix.mulVec_mulVec w S.val S.inv,
    S.val_inv, Matrix.one_mulVec]

/-- The transverse skew pairing is unchanged in inverse coordinates. -/
public theorem congruence_pairing_coordinates (S : SliceMatrixˣ) (B : SliceMatrix)
    (k w : SliceVector) :
    (S.inv *ᵥ k) ⬝ᵥ ((S.val.transpose * B * S.val) *ᵥ (S.inv *ᵥ w)) =
      k ⬝ᵥ (B *ᵥ w) := by
  rw [congruence_mulVec_coordinates, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec, S.val_inv, Matrix.one_mulVec]

/-- A skew-kernel witness transports to the normalized absorption matrix. -/
public theorem absorption_skew_kernel_coordinates (Ω A : SliceMatrix) (S : SliceMatrixˣ)
    (w : SliceVector) (hΩ : Ω.transpose = Ω)
    (hw : (Ω * A - A.transpose * Ω) *ᵥ w = 0) :
    assemblySkew (S.val.transpose * Ω * A * S.val) *ᵥ (S.inv *ᵥ w) = 0 := by
  rw [absorption_skew_congruence Ω A S.val hΩ, congruence_mulVec_coordinates,
    hw, Matrix.mulVec_zero]

/-- The skew pairing reverses sign on exchanging its arguments. -/
public theorem assemblySkew_pairing_swap (A : SliceMatrix) (x y : SliceVector) :
    x ⬝ᵥ (assemblySkew A *ᵥ y) = -(y ⬝ᵥ (assemblySkew A *ᵥ x)) := by
  have ht (x y : SliceVector) : x ⬝ᵥ (A.transpose *ᵥ y) = y ⬝ᵥ (A *ᵥ x) := by
    rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, dotProduct_comm]
  simp only [assemblySkew, Matrix.sub_mulVec, dotProduct_sub, ht]
  ring

/-- The actual three tests have the nonsingular block matrix in the paper,
provided the two complement vectors have a nonzero skew pairing. -/
public theorem transverse_test_matrix_det (A D : SliceMatrix) (p k l₀ l₁ : SliceVector)
    (hk : assemblySkew A *ᵥ k = 0)
    (hl : l₀ ⬝ᵥ (assemblySkew A *ᵥ l₁) ≠ 0)
    (ht : k ⬝ᵥ (assemblySkew D *ᵥ p) ≠ 0) :
    ( !![l₀ ⬝ᵥ (assemblySkew A *ᵥ l₀), l₀ ⬝ᵥ (assemblySkew A *ᵥ l₁),
          -(l₀ ⬝ᵥ (assemblySkew D *ᵥ p));
        l₁ ⬝ᵥ (assemblySkew A *ᵥ l₀), l₁ ⬝ᵥ (assemblySkew A *ᵥ l₁),
          -(l₁ ⬝ᵥ (assemblySkew D *ᵥ p));
        k ⬝ᵥ (assemblySkew A *ᵥ l₀), k ⬝ᵥ (assemblySkew A *ᵥ l₁),
          -(k ⬝ᵥ (assemblySkew D *ᵥ p))] : Matrix (Fin 3) (Fin 3) ℝ).det ≠ 0 := by
  have hs (x : SliceVector) : x ⬝ᵥ (assemblySkew A *ᵥ x) = 0 := by
    have hh := assemblySkew_pairing_swap A x x
    linarith
  have hkrow (x : SliceVector) : k ⬝ᵥ (assemblySkew A *ᵥ x) = 0 := by
    rw [assemblySkew_pairing_swap, hk, dotProduct_zero, neg_zero]
  rw [hs l₀, hs l₁, hkrow l₀, hkrow l₁, assemblySkew_pairing_swap A l₁ l₀]
  exact transverse_chart_matrix_det _ _ _ _ hl ht

end Maxrank444.Real.FourSlice
