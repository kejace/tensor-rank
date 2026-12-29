module

public import OctonionTensorRank.TauOctonionRank13Reconstruction
public import OctonionTensorRank.TauOctonionRank13CertResidual

@[expose] public section

namespace OctonionTensorRank

open TensorRankCore Rank13Hermitian Rank13Cert Rank13Bridge

/-- Exact upper bound: the 3-slice octonion subtensor has real tensor rank at most 13. -/
theorem tauOctonion_hasRankLe_13 : HasRankLe tauOctonion 13 := by
  obtain ⟨x, hx⟩ := Rank13Nodes.exists_nodes
  have hb := fun t => (hx t).1
  have hp := fun t => denominators_positive t (x t) (hb t)
  have hs := compression_slices_of_nodes (fun t => chart (x t 0) (x t 1)) (P x)
    (fun t => (hp t).1) (fun t => (hp t).2.1)
    (fun t => (hx t).2.1) (fun t => (hx t).2.2) (fun t => (hp t).2.2)
    (P_annihilates x hb)
  exact octonion_rank_of_residual (P x) (Q x) (d x) (M x 0) GapproxReal
    ((G_residual_bound x hb).trans_lt (by norm_num)) hs

/-- Exact real tensor rank of the 3-slice octonion subtensor: R_ℝ(τ_𝕆) = 13. -/
theorem tauOctonion_exact_rank_13 :
    HasRankLe tauOctonion 13 ∧ ¬ HasRankLe tauOctonion 12 :=
  ⟨tauOctonion_hasRankLe_13, not_hasRankLe_tauOctonion_12⟩

end OctonionTensorRank
