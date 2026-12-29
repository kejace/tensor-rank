module

public import OctonionTensorRank.OctonionLowerBound18
public import TensorRankCore.ForMathlib.KrawczykCert
import Mathlib.Tactic

/-!
# Algebraic reconstruction tools for the thirteen-node certificate

These lemmas isolate the linear algebra from the existence and enclosure of
the real nodes. No existence of certificate data is asserted in this module.
-/

@[expose] public section

namespace OctonionTensorRank.Rank13Bridge

open TensorRankCore Matrix
open TensorRankCore.Krawczyk

/-- Compression of a diagonal tensor supplies one term per diagonal entry. -/
theorem compression_hasRankLe {r m n p : ℕ}
    (P : Matrix (Fin m) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
    (d : Fin p → Fin r → ℝ) :
    HasRankLe (fun k => P * diagonal (d k) * Q) r :=
  hasRankLe_mul_right Q (hasRankLe_mul_left P (hasRankLe_of_diag d))

/-- A small left residual proves invertibility of the exact right factor. -/
theorem unit_of_left_residual {n : ℕ}
    (R A : Matrix (Fin n) (Fin n) ℝ)
    (h : matInfNorm (1 - R * A) < 1) : IsUnit A := by
  have hRA := isUnit_of_matInfNorm_one_sub_lt_one (R * A) h
  have hd := (Matrix.isUnit_iff_isUnit_det (R * A)).mp hRA
  rw [Matrix.det_mul] at hd
  exact (Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_of_mul_isUnit_right hd)

/-- A left residual also certifies the determinant needed by nonsingular inversion. -/
theorem det_unit_of_left_residual {n : ℕ}
    (R A : Matrix (Fin n) (Fin n) ℝ)
    (h : matInfNorm (1 - R * A) < 1) : IsUnit A.det :=
  (Matrix.isUnit_iff_isUnit_det A).mp (unit_of_left_residual R A h)

/-- A Neumann residual bounds the error of the exact inverse in the induced
row-sum norm, rather than just bounding its entries independently. -/
theorem neumann_inverse_enclosure {n : ℕ}
    (R A : Matrix (Fin n) (Fin n) ℝ) (e : ℝ)
    (he : e < 1) (hres : matInfNorm (1 - R * A) ≤ e) :
    matInfNorm (A⁻¹ - R) ≤ e * matInfNorm R / (1 - e) := by
  have hA := det_unit_of_left_residual R A (hres.trans_lt he)
  have he₀ : 0 ≤ e := (matInfNorm_nonneg _).trans hres
  have hden : 0 < 1 - e := sub_pos.mpr he
  have hfac : A⁻¹ - R = (1 - R * A) * A⁻¹ := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc,
      Matrix.mul_nonsing_inv A hA, Matrix.mul_one]
  have herr : matInfNorm (A⁻¹ - R) ≤ e * matInfNorm A⁻¹ := by
    rw [hfac]
    exact (matInfNorm_mul_le _ _).trans
      (mul_le_mul_of_nonneg_right hres (matInfNorm_nonneg _))
  have hsum : matInfNorm A⁻¹ ≤ matInfNorm R + matInfNorm (A⁻¹ - R) := by
    have hid : R + (A⁻¹ - R) = A⁻¹ := by abel
    simpa only [hid] using matInfNorm_add_le R (A⁻¹ - R)
  have hinv : matInfNorm A⁻¹ ≤ matInfNorm R / (1 - e) := by
    apply (le_div_iff₀ hden).mpr
    nlinarith
  calc
    matInfNorm (A⁻¹ - R) ≤ e * matInfNorm A⁻¹ := herr
    _ ≤ e * (matInfNorm R / (1 - e)) := mul_le_mul_of_nonneg_left hinv he₀
    _ = e * matInfNorm R / (1 - e) := by ring

/-- The normalized compression has the prescribed slices. -/
theorem normalized_compression {n r p : ℕ}
    (P : Matrix (Fin n) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
    (d : Fin p → Fin r → ℝ) (A : Matrix (Fin n) (Fin n) ℝ)
    (T : Tensor3 ℝ n n p) (hA : IsUnit A.det)
    (h : ∀ k, P * diagonal (d k) * Q = A * T k) :
    (fun k => (A⁻¹ * P) * diagonal (d k) * Q) = T := by
  funext k
  rw [Matrix.mul_assoc A⁻¹ P, Matrix.mul_assoc A⁻¹, h k,
    ← Matrix.mul_assoc, Matrix.nonsing_inv_mul A hA, Matrix.one_mul]

/-- Slice identities and an invertible normalizer suffice for a rank bound. -/
theorem rank_of_compression {n r p : ℕ}
    (P : Matrix (Fin n) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
    (d : Fin p → Fin r → ℝ) (A : Matrix (Fin n) (Fin n) ℝ)
    (T : Tensor3 ℝ n n p) (hA : IsUnit A.det)
    (h : ∀ k, P * diagonal (d k) * Q = A * T k) : HasRankLe T r := by
  rw [← normalized_compression P Q d A T hA h]
  exact compression_hasRankLe (A⁻¹ * P) Q d

/-- The residual formulation avoids assuming an exact rational inverse. -/
theorem rank_of_compression_residual {n r p : ℕ}
    (P : Matrix (Fin n) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin n) ℝ)
    (d : Fin p → Fin r → ℝ) (A G : Matrix (Fin n) (Fin n) ℝ)
    (T : Tensor3 ℝ n n p) (hA : matInfNorm (1 - G * A) < 1)
    (h : ∀ k, P * diagonal (d k) * Q = A * T k) : HasRankLe T r :=
  rank_of_compression P Q d A T (det_unit_of_left_residual G A hA) h

/-- The pivot correction annihilates the covector matrix exactly. -/
theorem pivot_annihilation {n s : ℕ}
    (Kp : Matrix (Fin s) (Fin s) ℝ) (Kr : Matrix (Fin n) (Fin s) ℝ)
    (h : IsUnit Kp.det) : Kr - (Kr * Kp⁻¹) * Kp = 0 := by
  rw [Matrix.mul_assoc, Matrix.nonsing_inv_mul Kp h, Matrix.mul_one, sub_self]

/-- An invertible concatenated frame detects a zero matrix. -/
theorem eq_zero_of_frame {𝕜 : Type*} [Field 𝕜] {m n a b : ℕ}
    (X : Matrix (Fin n) (Fin a) 𝕜) (Y : Matrix (Fin n) (Fin b) 𝕜)
    (Z : Matrix (Fin a ⊕ Fin b) (Fin n) 𝕜)
    (hframe : Matrix.fromCols X Y * Z = 1)
    (E : Matrix (Fin m) (Fin n) 𝕜) (hX : E * X = 0) (hY : E * Y = 0) :
    E = 0 := by
  have hz : E * Matrix.fromCols X Y = 0 := by
    rw [Matrix.mul_fromCols, hX, hY]
    ext i j
    cases j <;> rfl
  calc
    E = E * (Matrix.fromCols X Y * Z) := by rw [hframe, Matrix.mul_one]
    _ = 0 := by rw [← Matrix.mul_assoc, hz, Matrix.zero_mul]

/-- Equality can be checked on the two halves of a spanning frame. -/
theorem eq_of_frame {𝕜 : Type*} [Field 𝕜] {m n a b : ℕ}
    (X : Matrix (Fin n) (Fin a) 𝕜) (Y : Matrix (Fin n) (Fin b) 𝕜)
    (Z : Matrix (Fin a ⊕ Fin b) (Fin n) 𝕜)
    (hframe : Matrix.fromCols X Y * Z = 1)
    (E F : Matrix (Fin m) (Fin n) 𝕜)
    (hX : E * X = F * X) (hY : E * Y = F * Y) : E = F := by
  apply sub_eq_zero.mp
  apply eq_zero_of_frame X Y Z hframe
  · rw [Matrix.sub_mul, hX, sub_self]
  · rw [Matrix.sub_mul, hY, sub_self]

/-- Coefficient comparison identifies the first relative slice.
The scalar can be any nonzero element, including the complex unit. -/
theorem identify_first_slice {𝕜 : Type*} [Field 𝕜] {n a b : ℕ}
    (c : 𝕜) (hc : c ≠ 0)
    (B M₀ M₁ : Matrix (Fin n) (Fin n) 𝕜)
    (X : Matrix (Fin n) (Fin a) 𝕜) (Y : Matrix (Fin n) (Fin b) 𝕜)
    (Z : Matrix (Fin a ⊕ Fin b) (Fin n) 𝕜)
    (hframe : Matrix.fromCols X Y * Z = 1)
    (hBX : (1 + c • B) * X = 0) (hBY : (-1 + c • B) * Y = 0)
    (hX : (M₀ + c • M₁) * X = 0) (hY : (-M₀ + c • M₁) * Y = 0) :
    M₁ = M₀ * B := by
  apply eq_of_frame X Y Z hframe
  · have hs := congrArg (fun W => M₀ * W) hBX
    simp only [Matrix.mul_add, Matrix.one_mul, Matrix.add_mul,
      Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_zero] at hs hX
    have hh : c • (M₁ * X) = c • (M₀ * (B * X)) := by
      exact add_left_cancel (hX.trans hs.symm)
    rw [Matrix.mul_assoc]
    exact (smul_right_injective _ hc) hh
  · have hs := congrArg (fun W => M₀ * W) hBY
    simp only [Matrix.mul_add, Matrix.neg_mul, Matrix.one_mul, Matrix.add_mul,
      Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_zero,
      Matrix.mul_neg] at hs hY
    have hh : c • (M₁ * Y) = c • (M₀ * (B * Y)) := by
      exact add_left_cancel (hY.trans hs.symm)
    rw [Matrix.mul_assoc]
    exact (smul_right_injective _ hc) hh

/-- The remaining two coefficient equations identify the second relative slice. -/
theorem identify_second_slice {𝕜 : Type*} [Field 𝕜] {n a : ℕ}
    (c t : 𝕜) (ht : t ≠ 0)
    (B C M₀ M₂ : Matrix (Fin n) (Fin n) 𝕜)
    (X Y : Matrix (Fin n) (Fin a) 𝕜)
    (Z : Matrix (Fin a ⊕ Fin a) (Fin n) 𝕜)
    (hframe : Matrix.fromCols X Y * Z = 1)
    (hBX : (-1 + c • B) * X = t • (C * Y))
    (hBY : (1 + c • B) * Y = t • (C * X))
    (hX : (-M₀ + c • (M₀ * B)) * X = t • (M₂ * Y))
    (hY : (M₀ + c • (M₀ * B)) * Y = t • (M₂ * X)) :
    M₂ = M₀ * C := by
  have hp : M₀ * (1 + c • B) = M₀ + c • (M₀ * B) := by
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.mul_smul]
  have hm : M₀ * (-1 + c • B) = -M₀ + c • (M₀ * B) := by
    rw [Matrix.mul_add, Matrix.mul_neg, Matrix.mul_one, Matrix.mul_smul]
  apply eq_of_frame X Y Z hframe
  · have hs := congrArg (fun W => M₀ * W) hBY
    rw [← Matrix.mul_assoc, hp, hY, Matrix.mul_smul,
      ← Matrix.mul_assoc] at hs
    exact (smul_right_injective _ ht) hs
  · have hs := congrArg (fun W => M₀ * W) hBX
    rw [← Matrix.mul_assoc, hm, hX, Matrix.mul_smul,
      ← Matrix.mul_assoc] at hs
    exact (smul_right_injective _ ht) hs

/-- All four coefficient equations identify a pencil relative to its first slice.
The frame right inverse is explicit, so no classification theorem is needed. -/
theorem frame_identification {𝕜 : Type*} [Field 𝕜] {n a : ℕ}
    (c t : 𝕜) (hc : c ≠ 0) (ht : t ≠ 0)
    (B C M₀ M₁ M₂ : Matrix (Fin n) (Fin n) 𝕜)
    (X Y : Matrix (Fin n) (Fin a) 𝕜)
    (Z : Matrix (Fin a ⊕ Fin a) (Fin n) 𝕜)
    (hframe : Matrix.fromCols X Y * Z = 1)
    (hBX : (1 + c • B) * X = 0)
    (hBY : (-1 + c • B) * Y = 0)
    (hCX : (-1 + c • B) * X = t • (C * Y))
    (hCY : (1 + c • B) * Y = t • (C * X))
    (hX : (M₀ + c • M₁) * X = 0)
    (hY : (-M₀ + c • M₁) * Y = 0)
    (hMX : (-M₀ + c • M₁) * X = t • (M₂ * Y))
    (hMY : (M₀ + c • M₁) * Y = t • (M₂ * X)) :
    M₁ = M₀ * B ∧ M₂ = M₀ * C := by
  have h₁ := identify_first_slice c hc B M₀ M₁ X Y Z hframe hBX hBY hX hY
  refine ⟨h₁, ?_⟩
  rw [h₁] at hMX hMY
  exact identify_second_slice c t ht B C M₀ M₂ X Y Z hframe hCX hCY hMX hMY

/-- Concrete tolerances can be weakened before applying the residual criterion. -/
theorem unit_of_left_residual_le {n : ℕ}
    (R A : Matrix (Fin n) (Fin n) ℝ) (e : ℝ)
    (h : matInfNorm (1 - R * A) ≤ e) (he : e < 1) : IsUnit A :=
  unit_of_left_residual R A (h.trans_lt he)

/-- The residual identities normalize the three coefficient slices at once. -/
theorem normalize_three_slices {n : ℕ}
    (A B C M₁ M₂ : Matrix (Fin n) (Fin n) ℝ)
    (hA : IsUnit A.det) (h₁ : M₁ = A * B) (h₂ : M₂ = A * C) :
    A⁻¹ * A = 1 ∧ A⁻¹ * M₁ = B ∧ A⁻¹ * M₂ = C := by
  rw [h₁, h₂, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul A hA, Matrix.one_mul, Matrix.one_mul]
  exact ⟨rfl, rfl, rfl⟩

/-- A cubic vanishing at two distinct nonzero roots of a quadratic has the
linear quotient determined by its endpoint coefficients. This coefficient
form avoids choosing or approximating either root. -/
theorem cubic_quotient_of_two_roots {𝕜 : Type*} [Field 𝕜]
    (α β γ a b c₀ c₁ c₂ c₃ r s : 𝕜)
    (hr : r ≠ 0) (hs : s ≠ 0) (hrs : r ≠ s)
    (hq_r : α * r ^ 2 + β * r + γ = 0)
    (hq_s : α * s ^ 2 + β * s + γ = 0)
    (hf_r : c₀ * r ^ 3 + c₁ * r ^ 2 + c₂ * r + c₃ = 0)
    (hf_s : c₀ * s ^ 3 + c₁ * s ^ 2 + c₂ * s + c₃ = 0)
    (h₀ : c₀ = α * a) (h₃ : c₃ = γ * b) :
    c₁ = α * b + β * a ∧ c₂ = γ * a + β * b := by
  have hrem_r : r * ((c₁ - α * b - β * a) * r + (c₂ - γ * a - β * b)) = 0 := by
    linear_combination hf_r - (a * r + b) * hq_r - r ^ 3 * h₀ - h₃
  have hrem_s : s * ((c₁ - α * b - β * a) * s + (c₂ - γ * a - β * b)) = 0 := by
    linear_combination hf_s - (a * s + b) * hq_s - s ^ 3 * h₀ - h₃
  have hlin_r := (mul_eq_zero.mp hrem_r).resolve_left hr
  have hlin_s := (mul_eq_zero.mp hrem_s).resolve_left hs
  have hdiff : (c₁ - α * b - β * a) * (r - s) = 0 := by
    linear_combination hlin_r - hlin_s
  have he₁ := (mul_eq_zero.mp hdiff).resolve_right (sub_ne_zero.mpr hrs)
  constructor
  · linear_combination he₁
  · linear_combination hlin_r - r * he₁

/-- Nonzero endpoint coefficients of the quadratic ensure its roots are nonzero;
the quotient then has coefficients c₀/α and c₃/γ. -/
theorem cubic_endpoint_quotient {𝕜 : Type*} [Field 𝕜]
    (α β γ c₀ c₁ c₂ c₃ r s : 𝕜) (hα : α ≠ 0) (hγ : γ ≠ 0) (hrs : r ≠ s)
    (hq_r : α * r ^ 2 + β * r + γ = 0)
    (hq_s : α * s ^ 2 + β * s + γ = 0)
    (hf_r : c₀ * r ^ 3 + c₁ * r ^ 2 + c₂ * r + c₃ = 0)
    (hf_s : c₀ * s ^ 3 + c₁ * s ^ 2 + c₂ * s + c₃ = 0) :
    c₁ = α * (c₃ / γ) + β * (c₀ / α) ∧
      c₂ = γ * (c₀ / α) + β * (c₃ / γ) := by
  have hr : r ≠ 0 := by
    intro h
    exact hγ (by simpa [h] using hq_r)
  have hs : s ≠ 0 := by
    intro h
    exact hγ (by simpa [h] using hq_s)
  apply cubic_quotient_of_two_roots α β γ (c₀ / α) (c₃ / γ)
    c₀ c₁ c₂ c₃ r s hr hs hrs hq_r hq_s hf_r hf_s
  · field_simp [hα]
  · field_simp [hγ]

end OctonionTensorRank.Rank13Bridge
