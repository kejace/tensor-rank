module

public import OctonionTensorRank.TauOctonionRank13Bridge
public import OctonionTensorRank.TauOctonionRank13Data
public import OctonionTensorRank.TauOctonionRank13Interval
public import OctonionTensorRank.TauOctonionRank13Polar
public import OctonionTensorRank.TauOctonionRank13Frame

/-!
# Convention transfer for the thirteen-node reconstruction

The conditional results here record the remaining reconstruction obligations.
They do not assert that the numerical certificate has been internalized.
-/

@[expose] public section

set_option maxHeartbeats 0

namespace OctonionTensorRank

open TensorRankCore Matrix

namespace Rank13Bridge

/-- Coordinate sign change relating the certificate to Cayley–Dickson coordinates. -/
noncomputable def D : Matrix (Fin 8) (Fin 8) ℝ :=
  diagonal ![1, 1, 1, 1, 1, 1, 1, -1]

/-- The standard doubled quaternionic pencil used by the certificate. -/
noncomputable def standardTau : Tensor3 ℝ 8 8 3 :=
  ![1, !![0, -1, 0, 0, 0, 0, 0, 0;
    1, 0, 0, 0, 0, 0, 0, 0;
    0, 0, 0, -1, 0, 0, 0, 0;
    0, 0, 1, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 0, 0;
    0, 0, 0, 0, 1, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 0, -1;
    0, 0, 0, 0, 0, 0, 1, 0],
    !![0, 0, -1, 0, 0, 0, 0, 0;
    0, 0, 0, 1, 0, 0, 0, 0;
    1, 0, 0, 0, 0, 0, 0, 0;
    0, -1, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, -1, 0;
    0, 0, 0, 0, 0, 0, 0, 1;
    0, 0, 0, 0, 1, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 0, 0]]

/-- The diagonal convention change is its own inverse. -/
theorem D_sq : D * D = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [D, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.diagonal]

/-- The certificate's pencil agrees with the actual octonion slices. -/
theorem octonion_convention : tauOctonion = fun k => D * standardTau k * D := by
  funext k i j
  have ht : tauOctonion k i j =
      octonionMulTensor i (k.castLE (by decide)) j := by
    simp [tauOctonion, L_oct, Pi.single_apply]
  rw [ht]
  simp only [D, Matrix.diagonal_mul, Matrix.mul_diagonal]
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [octonionMulTensor, Rank25Cert.tensorEntry, Rank25Cert.basisMul, standardTau]

/-- Transport any standard-pencil rank bound into octonion coordinates. -/
theorem transfer_of_convention {r : ℕ} (h : HasRankLe standardTau r) :
    HasRankLe tauOctonion r := by
  rw [octonion_convention]
  exact hasRankLe_mul_right D (hasRankLe_mul_left D h)

/-- The convention change also transports rank bounds back to the standard pencil. -/
theorem transfer_to_standard {r : ℕ} (h : HasRankLe tauOctonion r) :
    HasRankLe standardTau r := by
  have he : (fun k => D * tauOctonion k * D) = standardTau := by
    rw [octonion_convention]
    funext k
    simp only [← Matrix.mul_assoc, D_sq, Matrix.one_mul]
    rw [Matrix.mul_assoc, D_sq, Matrix.mul_one]
  rw [← he]
  exact hasRankLe_mul_right D (hasRankLe_mul_left D h)

/-- Equivalence of rank statements under the concrete coordinate convention. -/
theorem convention_rank_iff {r : ℕ} :
    HasRankLe tauOctonion r ↔ HasRankLe standardTau r :=
  ⟨transfer_to_standard, transfer_of_convention⟩

/-- The previously established lower bound in the certificate's convention. -/
theorem standard_lower_bound : ¬ HasRankLe standardTau 12 := by
  intro h
  exact not_hasRankLe_tauOctonion_12 (transfer_of_convention h)

/-- The known fourteen-term upper bound also holds in standard coordinates. -/
theorem standard_upper_bound_14 : HasRankLe standardTau 14 :=
  transfer_to_standard tauOctonion_hasRankLe_14

/-- The current unconditional bounds, expressed in the certificate convention. -/
theorem standard_bounds : HasRankLe standardTau 14 ∧ ¬ HasRankLe standardTau 12 :=
  ⟨standard_upper_bound_14, standard_lower_bound⟩

/-- A real compression satisfying the three exact slice identities would finish
the upper-bound argument. The slice identities are explicit hypotheses. -/
theorem octonion_rank_of_slices {r : ℕ}
    (P : Matrix (Fin 8) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin 8) ℝ)
    (d : Fin 3 → Fin r → ℝ) (A : Matrix (Fin 8) (Fin 8) ℝ)
    (hA : IsUnit A.det)
    (h : ∀ k, P * diagonal (d k) * Q = A * standardTau k) :
    HasRankLe tauOctonion r :=
  transfer_of_convention (rank_of_compression P Q d A standardTau hA h)

/-- The analogous finishing lemma with a certified approximate left inverse. -/
theorem octonion_rank_of_residual {r : ℕ}
    (P : Matrix (Fin 8) (Fin r) ℝ) (Q : Matrix (Fin r) (Fin 8) ℝ)
    (d : Fin 3 → Fin r → ℝ) (A G : Matrix (Fin 8) (Fin 8) ℝ)
    (hA : TensorRankCore.Krawczyk.matInfNorm (1 - G * A) < 1)
    (h : ∀ k, P * diagonal (d k) * Q = A * standardTau k) :
    HasRankLe tauOctonion r :=
  transfer_of_convention (rank_of_compression_residual P Q d A G standardTau hA h)

/-- Unit-scale kernel frame; scaling its paired columns does not affect spanning. -/
noncomputable def X₀ : Matrix (Fin 8) (Fin 4) ℂ :=
  !![1, 0, 0, 0;
    -Complex.I, 0, 0, 0;
    0, -1, 0, 0;
    0, Complex.I, 0, 0;
    0, 0, 1, 0;
    0, 0, -Complex.I, 0;
    0, 0, 0, -1;
    0, 0, 0, Complex.I]

/-- The coefficient of the second spinor coordinate in the unit-scale frame. -/
noncomputable def X₁ : Matrix (Fin 8) (Fin 4) ℂ :=
  !![0, 1, 0, 0;
    0, Complex.I, 0, 0;
    1, 0, 0, 0;
    Complex.I, 0, 0, 0;
    0, 0, 0, 1;
    0, 0, 0, Complex.I;
    0, 0, 1, 0;
    0, 0, Complex.I, 0]

/-- Complexification of the first relative standard slice. -/
noncomputable def B : Matrix (Fin 8) (Fin 8) ℂ :=
  (standardTau 1).map Complex.ofRealHom

/-- Complexification of the second relative standard slice. -/
noncomputable def C : Matrix (Fin 8) (Fin 8) ℂ :=
  (standardTau 2).map Complex.ofRealHom

/-- The two frame halves give a tight resolution of twice the identity. -/
theorem frame_resolution :
    X₀ * X₀.conjTranspose + X₁ * X₁.conjTranspose = (2 : ℂ) • 1 := by
  ext i j
  simp only [Matrix.add_apply, Matrix.mul_apply, Matrix.conjTranspose_apply,
    Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [X₀, X₁, Matrix.mul_apply, Matrix.conjTranspose_apply,
      Fin.sum_univ_succ, Complex.ext_iff, Matrix.vecMul, dotProduct]

/-- An explicit right inverse of the concatenated kernel frame. -/
noncomputable def frameRightInverse : Matrix (Fin 4 ⊕ Fin 4) (Fin 8) ℂ :=
  (1 / 2 : ℂ) • Matrix.fromRows X₀.conjTranspose X₁.conjTranspose

/-- Spanning of the frame needs no elimination or dimension count. -/
theorem frame_spans : Matrix.fromCols X₀ X₁ * frameRightInverse = 1 := by
  rw [frameRightInverse, Matrix.mul_smul, Matrix.fromCols_mul_fromRows, frame_resolution]
  simp [smul_smul]

/-- First endpoint coefficient of the standard kernel identity. -/
theorem frame_first : (1 + Complex.I • B) * X₀ = 0 := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [B, standardTau, X₀, Matrix.mul_apply, Fin.sum_univ_succ,
      Complex.ext_iff, Matrix.map_apply, Matrix.vecMul, dotProduct, Matrix.one_apply]

/-- Last endpoint coefficient of the standard kernel identity. -/
theorem frame_last : (-1 + Complex.I • B) * X₁ = 0 := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [B, standardTau, X₁, Matrix.mul_apply, Fin.sum_univ_succ,
      Complex.ext_iff, Matrix.map_apply, Matrix.vecMul, dotProduct, Matrix.one_apply]

/-- First middle coefficient of the standard kernel identity. -/
theorem frame_middle₀ : (1 + Complex.I • B) * X₁ = (2 : ℂ) • (C * X₀) := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [B, C, standardTau, X₀, X₁, Matrix.mul_apply, Fin.sum_univ_succ,
      Complex.ext_iff, Matrix.map_apply, Matrix.vecMul, dotProduct, Matrix.one_apply]

/-- Second middle coefficient of the standard kernel identity. -/
theorem frame_middle₁ : (-1 + Complex.I • B) * X₀ = (2 : ℂ) • (C * X₁) := by
  ext i j
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;>
    norm_num [B, C, standardTau, X₀, X₁, Matrix.mul_apply, Fin.sum_univ_succ,
      Complex.ext_iff, Matrix.map_apply, Matrix.vecMul, dotProduct, Matrix.one_apply]

/-- Identification for the fixed standard frame, with all frame premises discharged. -/
theorem standard_frame_identification (M₀ M₁ M₂ : Matrix (Fin 8) (Fin 8) ℂ)
    (hX : (M₀ + Complex.I • M₁) * X₀ = 0)
    (hY : (-M₀ + Complex.I • M₁) * X₁ = 0)
    (hMX : (-M₀ + Complex.I • M₁) * X₀ = (2 : ℂ) • (M₂ * X₁))
    (hMY : (M₀ + Complex.I • M₁) * X₁ = (2 : ℂ) • (M₂ * X₀)) :
    M₁ = M₀ * B ∧ M₂ = M₀ * C :=
  frame_identification Complex.I 2 Complex.I_ne_zero (by norm_num)
    B C M₀ M₁ M₂ X₀ X₁ frameRightInverse frame_spans frame_first frame_last
    frame_middle₁ frame_middle₀ hX hY hMX hMY

open Rank13Hermitian in
/-- The exact real row and scaled standard frame realize all four cubic quotients. -/
theorem quotient_frame (v : Fin 3 → ℝ)
    (hA : 0 < aa (v 0) (v 1) (v 2)) (hN : 0 < nn (v 0) (v 1) (v 2))
    (hB : jba (v 0) (v 1) (v 2) = 0) (hM : janm (v 0) (v 1) (v 2) = 0)
    (hxy : 0 < v 0 ^ 2 + v 1 ^ 2) (a : Fin 4) (p q : ℂ) :
    dot3 (fun j => (v j : ℂ)) (N p q) *
      (∑ i : Fin 8, (Q_row v i : ℂ) *
        (p * ((frameScale : ℂ) * X₀ i a) + q * ((frameScale : ℂ) * X₁ i a))) =
      nodeCubic v a p q := by
  rw [nodeCubic_quotient v hA hN hB hM hxy a p q,
    ← quotientFirst_scale, ← quotientLast_scale]
  congr 1
  have hp0 : quotientFirst v 1 = -star (quotientLast v 0) ∧
      quotientLast v 1 = star (quotientFirst v 0) := quotient_pair v 0
  have hp2 : quotientFirst v 3 = -star (quotientLast v 2) ∧
      quotientLast v 3 = star (quotientFirst v 2) := quotient_pair v 1
  fin_cases a <;>
    norm_num [hp0.1, hp0.2, hp2.1, hp2.2, Q_row, X₀, X₁, Fin.sum_univ_succ] <;>
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring

end Rank13Bridge

end OctonionTensorRank
