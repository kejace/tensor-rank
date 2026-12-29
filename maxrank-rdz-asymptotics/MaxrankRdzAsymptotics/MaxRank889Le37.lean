module

public import MaxrankRdzAsymptotics.MaxRank889Le37Map
public import MaxrankRdzAsymptotics.MaxRank889Le37AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank889Le37InverseBounds
public import MaxrankRdzAsymptotics.MaxRank889Le37ResidualBounds

/-! Exact rational regular-zero certificate for eight by eight by nine tensors. -/

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate889 : RdzCertificate 8 8 9 37 :=
  Cert889.certificate Cert889.alpha_bounds Cert889.residual_bounds Cert889.inverse_bounds

/-- Every real eight by eight by nine tensor has rank at most 37. -/
theorem maxRankLe_8_8_9_37_real : MaxRankLe ℝ 8 8 9 37 :=
  (maxRankLe_of_rdzCertificate certificate889 ℝ).1

/-- Every complex eight by eight by nine tensor has rank at most 37. -/
theorem maxRankLe_8_8_9_37_complex : MaxRankLe ℂ 8 8 9 37 :=
  (maxRankLe_of_rdzCertificate certificate889 ℝ).2.1

/-- The same bound over any real closed field, with the core API's assumptions. -/
theorem maxRankLe_8_8_9_37_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 8 9 37 :=
  (maxRankLe_of_rdzCertificate certificate889 R).2.2

end MaxrankRdzAsymptotics
