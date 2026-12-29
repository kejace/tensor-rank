module

public import MaxrankRdzAsymptotics.MaxRank899Le39Map
public import MaxrankRdzAsymptotics.MaxRank899Le39AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank899Le39InverseBounds
public import MaxrankRdzAsymptotics.MaxRank899Le39ResidualBounds

/-!
# Maximum rank of eight by nine by nine tensors

The supplied factors have denominator `10^12`; the right inverse is rounded
to denominator `2000`. The certificate uses residual `11/10^13`, defect
`13/100`, inverse norm `1612`, linear coefficient `234`, and radius `1/10^11`.
All finite arithmetic checks are evaluated by the kernel.
-/

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate899 : RdzCertificate 8 9 9 39 :=
  Cert899.certificate Cert899.alpha_bounds Cert899.residual_bounds Cert899.inverse_bounds

/-- Every real eight by nine by nine tensor has rank at most 39. -/
theorem maxRankLe_8_9_9_39_real : MaxRankLe ℝ 8 9 9 39 :=
  (maxRankLe_of_rdzCertificate certificate899 ℝ).1

/-- Every complex eight by nine by nine tensor has rank at most 39. -/
theorem maxRankLe_8_9_9_39_complex : MaxRankLe ℂ 8 9 9 39 :=
  (maxRankLe_of_rdzCertificate certificate899 ℝ).2.1

/-- The same bound over any real closed field, with the core API's assumptions. -/
theorem maxRankLe_8_9_9_39_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 9 9 39 :=
  (maxRankLe_of_rdzCertificate certificate899 R).2.2

end MaxrankRdzAsymptotics
