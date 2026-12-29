module

public import OctonionTensorRank.TauOctonionRank13CertCompression

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes Rank13Hermitian TensorRankCore.Krawczyk Matrix

set_option maxHeartbeats 0
set_option maxRecDepth 10000

noncomputable def selector {m n : ℕ} (rows : Fin m → Fin n) :
    Matrix (Fin m) (Fin n) ℝ := fun i j => if rows i = j then 1 else 0

theorem selector_mul {m n k : ℕ} (rows : Fin m → Fin n)
    (A : Matrix (Fin n) (Fin k) ℝ) : selector rows * A = fun i => A (rows i) := by
  ext i j
  simp [selector, Matrix.mul_apply, ite_mul]

noncomputable def Kr (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 8) (Fin 5) ℝ :=
  fun i => K x (Rank13Data.rest i)

noncomputable def W (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 8) (Fin 5) ℝ :=
  Kr x * (Kp x)⁻¹

noncomputable def P (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 8) (Fin 13) ℝ :=
  selector Rank13Data.rest - W x * selector Rank13Data.pivots

noncomputable def Q (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 13) (Fin 8) ℝ :=
  fun t => Q_row (chart (x t 0) (x t 1))

noncomputable def d (x : Fin 13 → Fin 2 → ℝ) (k : Fin 3) (t : Fin 13) : ℝ :=
  chart (x t 0) (x t 1) k

noncomputable def M (x : Fin 13 → Fin 2 → ℝ) (k : Fin 3) : Matrix (Fin 8) (Fin 8) ℝ :=
  P x * diagonal (d x k) * Q x

noncomputable def GapproxReal : Matrix (Fin 8) (Fin 8) ℝ := fun i j => Gapprox i j

theorem P_annihilates (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) : P x * K x = 0 := by
  have hu := Rank13Bridge.det_unit_of_left_residual KapproxReal (Kp x)
    ((K_residual_bound x hx).trans_lt (by norm_num))
  rw [P, Matrix.sub_mul, Matrix.mul_assoc, selector_mul, selector_mul]
  exact Rank13Bridge.pivot_annihilation (Kp x) (Kr x) hu

theorem M_entry (x : Fin 13 → Fin 2 → ℝ) (k : Fin 3) (i j : Fin 8) :
    M x k i j =
      d x k (Rank13Data.rest i) * Q x (Rank13Data.rest i) j -
      ∑ a : Fin 5, W x i a * (d x k (Rank13Data.pivots a) * Q x (Rank13Data.pivots a) j) := by
  rw [M, Matrix.mul_assoc, P, Matrix.sub_mul, Matrix.mul_assoc,
    selector_mul, selector_mul]
  change (diagonal (d x k) * Q x) (Rank13Data.rest i) j -
    ∑ a : Fin 5, W x i a * (diagonal (d x k) * Q x) (Rank13Data.pivots a) j = _
  simp only [Matrix.diagonal_mul]

theorem M0_sound (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ i j, Contains (ivM i j) (M x 0 i j) := by
  have hW : ∀ i j, Contains (ivW i j) (W x i j) :=
    imatmul_sound _ _ _ _ (fun i j => ivK_sound (Rank13Data.rest i) _ (hx _) j)
      (inverse_sound x hx)
  intro i j
  rw [M_entry]
  exact isub_sound
    (imul_sound (ivV_sound _ _ (hx _) 0) (ivQ_sound _ _ (hx _) j))
    (isum_sound _ _ (fun a => imul_sound (hW i a)
      (imul_sound (ivV_sound _ _ (hx _) 0) (ivQ_sound _ _ (hx _) j))))

theorem G_residual_bound (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    matInfNorm (1 - GapproxReal * M x 0) ≤ (1 / 100 : ℝ) := by
  apply matInfNorm_le_of_intervals (iresidual ivGapprox ivM) _
    (iresidual_sound _ _ _ _ (fun i j => ratIv_sound (Gapprox i j)) (M0_sound x hx))
    _ (by norm_num)
  intro i
  have hb : (100 : ℝ) * (isum (fun j => iabs (iresidual ivGapprox ivM i j))).hi ≤
      (grid : ℝ) := by exact_mod_cast G_residual_check i
  nlinarith

end OctonionTensorRank.Rank13Cert
