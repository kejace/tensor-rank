module

public import MaxrankRdzAsymptotics.MaxRank999Le40Map
public import MaxrankRdzAsymptotics.MaxRank999Le40AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank999Le40InverseBounds
public import MaxrankRdzAsymptotics.MaxRank999Le40ResidualBounds

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate999 : RdzCertificate 9 9 9 40 :=
  Cert999Le40.certificate Cert999Le40.alpha_bounds Cert999Le40.residual_bounds Cert999Le40.inverse_bounds

theorem maxRankLe_9_9_9_40_real : MaxRankLe ℝ 9 9 9 40 :=
  (maxRankLe_of_rdzCertificate certificate999 ℝ).1

theorem maxRankLe_9_9_9_40_complex : MaxRankLe ℂ 9 9 9 40 :=
  (maxRankLe_of_rdzCertificate certificate999 ℝ).2.1

theorem maxRankLe_9_9_9_40_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 9 9 9 40 :=
  (maxRankLe_of_rdzCertificate certificate999 R).2.2

end MaxrankRdzAsymptotics
