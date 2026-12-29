module

public import OctonionTensorRank.TauOctonionRank13Convention
public import OctonionTensorRank.TauOctonionRank13CertInverse

@[expose] public section

namespace OctonionTensorRank.Rank13Bridge

open Rank13Hermitian Matrix

set_option maxHeartbeats 0
set_option maxRecDepth 10000

noncomputable def nodeCovectors (v : Fin 13 → Fin 3 → ℝ) : Matrix (Fin 13) (Fin 5) ℝ :=
  fun t => kappa (v t)

noncomputable def nodeRows (v : Fin 13 → Fin 3 → ℝ) : Matrix (Fin 13) (Fin 8) ℝ :=
  fun t => Q_row (v t)

theorem annihilated_nodeCubic (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ)
    (hK : P * nodeCovectors v = 0) (i : Fin 8) (a : Fin 4) (p q : ℂ) :
    ∑ t : Fin 13, (P i t : ℂ) * nodeCubic (v t) a p q = 0 := by
  have hk (j : Fin 5) : ∑ t : Fin 13, (P i t : ℂ) * (kappa (v t) j : ℂ) = 0 := by
    have h := congrArg (fun A : Matrix (Fin 8) (Fin 5) ℝ => (A i j : ℂ)) hK
    change ((∑ t : Fin 13, P i t * kappa (v t) j : ℝ) : ℂ) = ((0 : ℝ) : ℂ) at h
    push_cast at h
    exact h
  simp only [nodeCubic, Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [← mul_assoc, ← Finset.sum_mul, hk, zero_mul]
  simp

noncomputable def nodeCompression (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ) (k : Fin 3) : Matrix (Fin 8) (Fin 8) ℝ :=
  P * diagonal (fun t => v t k) * nodeRows v

noncomputable def complexCompression (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ) (k : Fin 3) : Matrix (Fin 8) (Fin 8) ℂ :=
  (nodeCompression v P k).map Complex.ofRealHom

theorem complexCompression_entry (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ) (k : Fin 3) (i j : Fin 8) :
    complexCompression v P k i j = ∑ t : Fin 13,
      (P i t : ℂ) * (v t k : ℂ) * (Q_row (v t) j : ℂ) := by
  change (((P * diagonal (fun t => v t k) * nodeRows v) i j : ℝ) : ℂ) = _
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal]
  push_cast
  rfl

theorem pencil_compression (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ) (p q : ℂ) :
    (p^2-q^2) • complexCompression v P 0 +
      (Complex.I * (p^2+q^2)) • complexCompression v P 1 -
      (2*p*q) • complexCompression v P 2 =
    P.map Complex.ofRealHom * diagonal (fun t => dot3 (fun k => (v t k : ℂ)) (N p q)) *
      (nodeRows v).map Complex.ofRealHom := by
  ext i j
  conv_rhs => rw [Matrix.mul_apply]
  simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
    complexCompression_entry, Matrix.mul_diagonal, Matrix.map_apply, nodeRows, Finset.mul_sum]
  rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro t _
  simp [dot3, N]
  ring

theorem frame_pencil_zero (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ)
    (hA : ∀ t, 0 < aa (v t 0) (v t 1) (v t 2))
    (hN : ∀ t, 0 < nn (v t 0) (v t 1) (v t 2))
    (hB : ∀ t, jba (v t 0) (v t 1) (v t 2) = 0)
    (hM : ∀ t, janm (v t 0) (v t 1) (v t 2) = 0)
    (hxy : ∀ t, 0 < v t 0 ^ 2 + v t 1 ^ 2)
    (hK : P * nodeCovectors v = 0) (p q : ℂ) :
    ((p^2-q^2) • complexCompression v P 0 +
      (Complex.I * (p^2+q^2)) • complexCompression v P 1 -
      (2*p*q) • complexCompression v P 2) *
      (p • ((frameScale : ℂ) • X₀) + q • ((frameScale : ℂ) • X₁)) = 0 := by
  rw [pencil_compression, Matrix.mul_assoc, Matrix.mul_assoc]
  ext i a
  rw [Matrix.mul_apply]
  simp only [Matrix.diagonal_mul]
  simp only [Matrix.mul_apply, Matrix.map_apply, nodeRows,
    Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.zero_apply]
  calc
    _ = ∑ t : Fin 13, (P i t : ℂ) * nodeCubic (v t) a p q := by
      apply Finset.sum_congr rfl
      intro t _
      exact congrArg (fun z : ℂ => (P i t : ℂ) * z)
        (quotient_frame (v t) (hA t) (hN t) (hB t) (hM t) (hxy t) a p q)
    _ = 0 := annihilated_nodeCubic v P hK i a p q

theorem compression_slices_of_nodes (v : Fin 13 → Fin 3 → ℝ)
    (P : Matrix (Fin 8) (Fin 13) ℝ)
    (hA : ∀ t, 0 < aa (v t 0) (v t 1) (v t 2))
    (hN : ∀ t, 0 < nn (v t 0) (v t 1) (v t 2))
    (hB : ∀ t, jba (v t 0) (v t 1) (v t 2) = 0)
    (hM : ∀ t, janm (v t 0) (v t 1) (v t 2) = 0)
    (hxy : ∀ t, 0 < v t 0 ^ 2 + v t 1 ^ 2)
    (hK : P * nodeCovectors v = 0) :
    ∀ k, nodeCompression v P k = nodeCompression v P 0 * standardTau k := by
  let A := complexCompression v P
  have hz (p q : ℂ) :
      ((p^2-q^2) • A 0 + (Complex.I * (p^2+q^2)) • A 1 - (2*p*q) • A 2) *
        (p • X₀ + q • X₁) = 0 := by
    have hs := frame_pencil_zero v P hA hN hB hM hxy hK p q
    have he : p • ((frameScale : ℂ) • X₀) + q • ((frameScale : ℂ) • X₁) =
        (frameScale : ℂ) • (p • X₀ + q • X₁) := by
      ext i j
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      ring
    rw [he, Matrix.mul_smul] at hs
    exact (smul_eq_zero.mp hs).resolve_left (Complex.ofReal_ne_zero.mpr frameScale_ne_zero)
  have hX : (A 0 + Complex.I • A 1) * X₀ = 0 := by simpa using hz 1 0
  have hY : (-A 0 + Complex.I • A 1) * X₁ = 0 := by simpa using hz 0 1
  have hMX : (-A 0 + Complex.I • A 1) * X₀ = (2 : ℂ) • (A 2 * X₁) := by
    ext i a
    have hx := congrFun (congrFun hX i) a
    have hp := congrFun (congrFun (hz 1 1) i) a
    have hm := congrFun (congrFun (hz 1 (-1)) i) a
    simp only [Matrix.add_mul, Matrix.sub_mul, Matrix.neg_mul, Matrix.neg_apply, Matrix.smul_mul, Matrix.mul_add,
      Matrix.mul_smul, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
      Matrix.zero_apply, smul_eq_mul] at hx hp hm ⊢
    norm_num at hp hm
    linear_combination (1/2 : ℂ) * hp + (1/2 : ℂ) * hm - hx
  have hMY : (A 0 + Complex.I • A 1) * X₁ = (2 : ℂ) • (A 2 * X₀) := by
    ext i a
    have hy := congrFun (congrFun hY i) a
    have hp := congrFun (congrFun (hz 1 1) i) a
    have hm := congrFun (congrFun (hz 1 (-1)) i) a
    simp only [Matrix.add_mul, Matrix.sub_mul, Matrix.neg_mul, Matrix.smul_mul,
      Matrix.mul_add, Matrix.mul_smul, Matrix.add_apply, Matrix.sub_apply,
      Matrix.neg_apply, Matrix.smul_apply, Matrix.zero_apply, smul_eq_mul] at hy hp hm ⊢
    norm_num at hp hm
    linear_combination (1/2 : ℂ) * hp - (1/2 : ℂ) * hm - hy
  have h := standard_frame_identification (A 0) (A 1) (A 2) hX hY hMX hMY
  have h1 : nodeCompression v P 1 = nodeCompression v P 0 * standardTau 1 := by
    ext i j
    apply Complex.ofReal_injective
    have hc := congrFun (congrFun h.1 i) j
    simpa [A, complexCompression, B, Matrix.mul_apply] using hc
  have h2 : nodeCompression v P 2 = nodeCompression v P 0 * standardTau 2 := by
    ext i j
    apply Complex.ofReal_injective
    have hc := congrFun (congrFun h.2 i) j
    simpa [A, complexCompression, C, Matrix.mul_apply] using hc
  intro k
  fin_cases k
  · simp [standardTau]
  · exact h1
  · exact h2

end OctonionTensorRank.Rank13Bridge
