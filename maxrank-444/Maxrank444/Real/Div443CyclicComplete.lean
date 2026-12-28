module

public import Maxrank444.Real.Div443Pfaffian
public import Maxrank444.Real.Div443SplitPerturb
public import Maxrank444.Real.Div443CubicAbsorption
public import Maxrank444.Real.MaxRankReal443
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic

/-!
# Real Krylov operators for division-three-space absorption

This file proves the Krylov-operator part of R6 Lemma 4.1. It does not yet
prove the unconditional division-three-space bound. In particular, the
symmetrizer exclusion, real split-feedback existence and all-derogatory
classification are not consequences asserted here.
-/

@[expose] public section

noncomputable section

namespace Maxrank444.Real.Div443

open Matrix

/-- The columns are the first four iterates, in their natural order. -/
def realKrylov (F : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := fun i j => ((F ^ j.val) *ᵥ u) i

/-- Polynomial interpolation from the coordinates of a real Krylov basis. -/
def krylovOperator (F : Matrix (Fin 4) (Fin 4) ℝ) (u y : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  ∑ i : Fin 4, ((realKrylov F u)⁻¹ *ᵥ y) i • F ^ i.val

/-- Applying the polynomial to the generator recovers the prescribed vector. -/
theorem krylovOperator_apply (F : Matrix (Fin 4) (Fin 4) ℝ) (u y : Fin 4 → ℝ)
    (hu : (realKrylov F u).det ≠ 0) : krylovOperator F u y *ᵥ u = y := by
  have h := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M *ᵥ y)
    (Matrix.mul_nonsing_inv (realKrylov F u) (isUnit_iff_ne_zero.mpr hu))
  rw [← Matrix.mulVec_mulVec, Matrix.one_mulVec] at h
  calc
    krylovOperator F u y *ᵥ u = realKrylov F u *ᵥ ((realKrylov F u)⁻¹ *ᵥ y) := by
      simp only [krylovOperator, Matrix.sum_mulVec, Matrix.smul_mulVec]
      ext i
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.mulVec_apply_eq_sum, realKrylov]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = y := h

/-- Every Krylov interpolant commutes with every operator commuting with `F`. -/
theorem krylovOperator_commutes (F C : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (hC : C * F = F * C) :
    C * krylovOperator F u y = krylovOperator F u y * C := by
  simp only [krylovOperator, Matrix.mul_sum, Matrix.sum_mul,
    Matrix.mul_smul, Matrix.smul_mul]
  exact Finset.sum_congr rfl (fun i _ =>
    congrArg (fun M => ((realKrylov F u)⁻¹ *ᵥ y) i • M)
      (SemiconjBy.pow_right hC i.val))

/-- Intertwining on the generator intertwines all columns of its Krylov matrix. -/
theorem realKrylov_intertwine (F C : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (hC : C * F = F * C) :
    C * realKrylov F u = realKrylov F (C *ᵥ u) := by
  ext i j
  change (C *ᵥ ((F ^ j.val) *ᵥ u)) i = ((F ^ j.val) *ᵥ (C *ᵥ u)) i
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, SemiconjBy.pow_right hC j.val]

/-- The polynomial construction equals the explicit Krylov quotient in R6. -/
theorem krylovOperator_eq_quotient (F : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0) :
    krylovOperator F u y = realKrylov F y * (realKrylov F u)⁻¹ := by
  have hc : krylovOperator F u y * F = F * krylovOperator F u y :=
    (krylovOperator_commutes F F u y rfl).symm
  have h := realKrylov_intertwine F (krylovOperator F u y) u hc
  rw [krylovOperator_apply F u y hu] at h
  calc
    krylovOperator F u y =
        (krylovOperator F u y * realKrylov F u) * (realKrylov F u)⁻¹ := by
      rw [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hu)]
      simp
    _ = _ := congrArg (fun M => M * (realKrylov F u)⁻¹) h

/-- Two cyclic generators give an invertible Krylov interpolant. -/
theorem krylovOperator_det_ne_zero (F : Matrix (Fin 4) (Fin 4) ℝ)
    (u x : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hx : (realKrylov F x).det ≠ 0) : (krylovOperator F u x).det ≠ 0 := by
  rw [krylovOperator_eq_quotient F u x hu, Matrix.det_mul, Matrix.det_nonsing_inv]
  simpa only [Ring.inverse_eq_inv] using mul_ne_zero hx (inv_ne_zero hu)

/-- Polynomial interpolation preserves self-adjointness for the supplied form. -/
theorem krylovOperator_selfAdjoint (F Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (hF : Ω * F = F.transpose * Ω) :
    Ω * krylovOperator F u y = (krylovOperator F u y).transpose * Ω := by
  simp only [krylovOperator, Matrix.mul_sum, Matrix.transpose_sum, Matrix.sum_mul,
    Matrix.mul_smul, Matrix.transpose_smul, Matrix.smul_mul]
  apply Finset.sum_congr rfl
  intro i _
  apply congrArg (fun M => ((realKrylov F u)⁻¹ *ᵥ y) i • M)
  rw [Matrix.transpose_pow]
  exact SemiconjBy.pow_right hF i.val

/-- Exchange of the interpolated and evaluation vectors. -/
theorem krylovOperator_exchange (F : Matrix (Fin 4) (Fin 4) ℝ)
    (u y z : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0) :
    krylovOperator F u y *ᵥ z = krylovOperator F u z *ᵥ y := by
  have hc : krylovOperator F u y * F = F * krylovOperator F u y :=
    (krylovOperator_commutes F F u y rfl).symm
  calc
    krylovOperator F u y *ᵥ z =
        krylovOperator F u y *ᵥ (krylovOperator F u z *ᵥ u) := by
      rw [krylovOperator_apply F u z hu]
    _ = krylovOperator F u z *ᵥ y := by
      rw [Matrix.mulVec_mulVec, krylovOperator_commutes F _ u z hc,
        ← Matrix.mulVec_mulVec, krylovOperator_apply F u y hu]

/-- The interpolant is uniquely determined by commutation and its generator value. -/
theorem krylovOperator_unique (F C : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hC : C * F = F * C) (hy : C *ᵥ u = y) : C = krylovOperator F u y := by
  rw [krylovOperator_eq_quotient F u y hu, ← hy, ← realKrylov_intertwine F C u hC,
    Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hu), Matrix.mul_one]

/-- The dual generator identity `u* J_y = y*`. -/
theorem krylovOperator_row (F Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (u y : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hF : Ω * F = F.transpose * Ω) :
    (u ᵥ* Ω) ᵥ* krylovOperator F u y = y ᵥ* Ω := by
  rw [Matrix.vecMul_vecMul, krylovOperator_selfAdjoint F Ω u y hF,
    ← Matrix.vecMul_mulVec, krylovOperator_apply F u y hu]

/-- The skew-kernel condition is exactly the dual identity used in absorption. -/
theorem skew_kernel_row_identity (Ω B : Matrix (Fin 4) (Fin 4) ℝ)
    (x : Fin 4 → ℝ) (hΩ : Ω.transpose = Ω)
    (hx : skewForm Ω B *ᵥ x = 0) :
    (x ᵥ* Ω) ᵥ* B = (B *ᵥ x) ᵥ* Ω := by
  have hrow : x ᵥ* skewForm Ω B = 0 := by
    rw [← Matrix.mulVec_transpose, skewForm_transpose Ω B hΩ,
      Matrix.neg_mulVec, hx, neg_zero]
  have heq : x ᵥ* (Ω * B) = x ᵥ* (B.transpose * Ω) := by
    exact sub_eq_zero.mp (by simpa only [skewForm, Matrix.vecMul_sub] using hrow)
  simpa only [← Matrix.vecMul_vecMul, Matrix.vecMul_transpose] using heq

/-- The actual Krylov residual kills the chosen vector and has image in `ker u*`. -/
theorem krylov_residual_properties (F Ω B : Matrix (Fin 4) (Fin 4) ℝ)
    (u x : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hΩ : Ω.transpose = Ω) (hF : Ω * F = F.transpose * Ω)
    (hx : skewForm Ω B *ᵥ x = 0) :
    (krylovOperator F u x * B - krylovOperator F u (B *ᵥ x)) *ᵥ x = 0 ∧
    (u ᵥ* Ω) ᵥ* (krylovOperator F u x * B - krylovOperator F u (B *ᵥ x)) = 0 := by
  constructor
  · exact residual_kills_vector _ _ _ x (krylovOperator_exchange F u x (B *ᵥ x) hu)
  · apply residual_annihilating_row
    rw [krylovOperator_row F Ω u x hu hF,
      krylovOperator_row F Ω u (B *ᵥ x) hu hF]
    exact skew_kernel_row_identity Ω B x hΩ hx

/-- The inverse interpolant sends the second cyclic generator back to the first. -/
theorem krylovOperator_inverse_apply (F : Matrix (Fin 4) (Fin 4) ℝ)
    (u x : Fin 4 → ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hx : (realKrylov F x).det ≠ 0) : (krylovOperator F u x)⁻¹ *ᵥ x = u := by
  calc
    (krylovOperator F u x)⁻¹ *ᵥ x =
        (krylovOperator F u x)⁻¹ *ᵥ (krylovOperator F u x *ᵥ u) := by
      rw [krylovOperator_apply F u x hu]
    _ = u := by
      rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _
        (isUnit_iff_ne_zero.mpr (krylovOperator_det_ne_zero F u x hu hx)), Matrix.one_mulVec]

/-- Reconstruction using the constructed, rather than postulated, Krylov operators. -/
theorem krylov_absorption_reconstruction (F B : Matrix (Fin 4) (Fin 4) ℝ)
    (u x v : Fin 4 → ℝ) (τ : ℝ) (hu : (realKrylov F u).det ≠ 0)
    (hx : (realKrylov F x).det ≠ 0) :
    B = ((krylovOperator F u x)⁻¹ * krylovOperator F u (B *ᵥ x) +
        τ • (krylovOperator F u x)⁻¹) - τ • vecMulVec u v +
      (krylovOperator F u x)⁻¹ *
        (krylovOperator F u x * B - krylovOperator F u (B *ᵥ x) -
          τ • (1 - vecMulVec x v)) := by
  apply absorption_reconstruction
  · exact Matrix.nonsing_inv_mul _
      (isUnit_iff_ne_zero.mpr (krylovOperator_det_ne_zero F u x hu hx))
  · rw [Matrix.mul_vecMulVec, krylovOperator_inverse_apply F u x hu hx]


end Maxrank444.Real.Div443
