module

public import OctonionTensorRank.TauOctonionRank13CertMatricesData
public import OctonionTensorRank.TauOctonionRank13Cert
public import OctonionTensorRank.TauOctonionRank13Frame
public import OctonionTensorRank.TauOctonionRank13Bridge

@[expose] public section

namespace OctonionTensorRank.Rank13Cert

open Rank13Interval Rank13Nodes Rank13Hermitian TensorRankCore.Krawczyk

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem baPoly_eq (z : Fin 2 → ℝ) : eval baPoly z =
    ba (chart (z 0) (z 1) 0) (chart (z 0) (z 1) 1) (chart (z 0) (z 1) 2) := by
  norm_num [eval, baPoly, ba, chart]
  ring

theorem anmPoly_eq (z : Fin 2 → ℝ) : eval anmPoly z =
    anm (chart (z 0) (z 1) 0) (chart (z 0) (z 1) 1) (chart (z 0) (z 1) 2) := by
  norm_num [eval, anmPoly, anm, chart]
  ring

noncomputable def K (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 13) (Fin 5) ℝ :=
  fun t => kappa (chart (x t 0) (x t 1))

noncomputable def Kp (x : Fin 13 → Fin 2 → ℝ) : Matrix (Fin 5) (Fin 5) ℝ :=
  fun i => K x (Rank13Data.pivots i)

noncomputable def KapproxReal : Matrix (Fin 5) (Fin 5) ℝ :=
  fun i j => Kapprox i j

/-- The exact inverse correction is bounded in the induced infinity norm. -/
theorem inverse_error_of_residual (A : Matrix (Fin 5) (Fin 5) ℝ)
    (h : matInfNorm (1 - KapproxReal * A) ≤ (1 / 10^19 : ℝ)) :
    matInfNorm (A⁻¹ - KapproxReal) ≤ (1 / 10^15 : ℝ) := by
  have hr : matInfNorm KapproxReal ≤ 1000 := by
    apply (matInfNorm_le_iff _ (by norm_num)).mpr
    intro i
    change ∑ j, |(Kapprox i j : ℝ)| ≤ 1000
    exact_mod_cast Kapprox_norm_check i
  have he := Rank13Bridge.neumann_inverse_enclosure KapproxReal A (1 / 10^19)
    (by norm_num) h
  have hp : (0 : ℝ) < 1 - 1 / 10^19 := by norm_num
  apply he.trans
  apply (div_le_iff₀ hp).mpr
  nlinarith

end OctonionTensorRank.Rank13Cert
