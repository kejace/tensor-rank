module

public import MaxrankRdzAsymptotics.MaxRank888Le33Map
public import MaxrankRdzAsymptotics.MaxRank888Le33AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank888Le33InverseBounds
public import MaxrankRdzAsymptotics.MaxRank888Le33ResidualBounds

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate888 : RdzCertificate 8 8 8 33 :=
  Cert888Le33.certificate Cert888Le33.alpha_bounds Cert888Le33.residual_bounds Cert888Le33.inverse_bounds

theorem maxRankLe_8_8_8_33_real : MaxRankLe ℝ 8 8 8 33 :=
  (maxRankLe_of_rdzCertificate certificate888 ℝ).1

theorem maxRankLe_8_8_8_33_complex : MaxRankLe ℂ 8 8 8 33 :=
  (maxRankLe_of_rdzCertificate certificate888 ℝ).2.1

theorem maxRankLe_8_8_8_33_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 8 8 33 :=
  (maxRankLe_of_rdzCertificate certificate888 R).2.2

end MaxrankRdzAsymptotics
