module

public import OctonionTensorRank.TauOctonionRank13CertMatrices

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes Rank13Hermitian TensorRankCore.Krawczyk

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem product_positive_check : ∀ t : Fin 13, 0 < (imul (ivAA t) (ivNN t)).lo := by
  decide +kernel

theorem ivK_sound (t : Fin 13) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ j, Contains (ivK t j) (kappa (chart (x 0) (x 1)) j) := by
  have hb := box_sound t x hx
  have ha := ivEval_sound aaPoly (box t) x hb
  have hn := ivEval_sound nnPoly (box t) x hb
  have hba := ivEval_sound baPoly (box t) x hb
  have hanm := ivEval_sound anmPoly (box t) x hb
  rw [aaPoly_eq, ← chart_aa] at ha
  rw [nnPoly_eq, ← chart_nn] at hn
  rw [baPoly_eq] at hba
  rw [anmPoly_eq] at hanm
  have hr := idiv_sound hba ha (Or.inl (positive_checks t).1)
  have hu := idiv_sound hanm (imul_sound ha hn) (Or.inl (product_positive_check t))
  intro j
  fin_cases j
  · simpa [ivK, kappa] using point_sound 1
  · exact hr
  · exact ipow_sound hr 2
  · exact hu
  · exact imul_sound hr hu

theorem Kp_sound (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ i j, Contains (ivKp i j) (Kp x i j) :=
  fun i j => ivK_sound (Rank13Data.pivots i) _ (hx _) j

theorem K_residual_bound (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    matInfNorm (1 - KapproxReal * Kp x) ≤ (1 / 10^19 : ℝ) := by
  apply matInfNorm_le_of_intervals (iresidual ivKapprox ivKp) _
    (iresidual_sound _ _ _ _ (fun i j => ratIv_sound (Kapprox i j)) (Kp_sound x hx))
    _ (by norm_num)
  intro i
  have hb : (10^19 : ℝ) * (isum (fun j => iabs (iresidual ivKapprox ivKp i j))).hi ≤
      (grid : ℝ) := by exact_mod_cast K_residual_check i
  nlinarith

theorem inverse_error (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    matInfNorm ((Kp x)⁻¹ - KapproxReal) ≤ (1 / 10^15 : ℝ) :=
  inverse_error_of_residual _ (K_residual_bound x hx)

theorem inverse_sound (x : Fin 13 → Fin 2 → ℝ)
    (hx : ∀ t i, |x t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) :
    ∀ i j, Contains (ivKi i j) ((Kp x)⁻¹ i j) := by
  intro i j
  have hr := (matInfNorm_le_iff _ (by norm_num)).mp (inverse_error x hx) i
  have he : |((Kp x)⁻¹ - KapproxReal) i j| ≤ (1 / 10^15 : ℝ) :=
    (Finset.single_le_sum (fun k _ => abs_nonneg (((Kp x)⁻¹ - KapproxReal) i k))
      (Finset.mem_univ j)).trans hr
  have hl := (ratIv_sound (Kapprox i j - 1 / 10^15)).1
  have hu := (ratIv_sound (Kapprox i j + 1 / 10^15)).2
  have hi := abs_le.mp he
  change ((ivKi i j).lo : ℝ) ≤ ((Kp x)⁻¹ i j) * grid ∧
    ((Kp x)⁻¹ i j) * grid ≤ (ivKi i j).hi
  dsimp only [ivKi]
  push_cast at hl hu
  change -(1 / 10^15 : ℝ) ≤ (Kp x)⁻¹ i j - (Kapprox i j : ℝ) ∧
    (Kp x)⁻¹ i j - (Kapprox i j : ℝ) ≤ 1 / 10^15 at hi
  constructor <;> nlinarith [grid_real_pos]

end OctonionTensorRank.Rank13Cert
