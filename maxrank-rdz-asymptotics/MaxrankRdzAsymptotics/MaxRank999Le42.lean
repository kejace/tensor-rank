module

public import MaxrankRdzAsymptotics.MaxRank999Le42Map
public import MaxrankRdzAsymptotics.MaxRank999Le42AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank999Le42InverseBounds
public import MaxrankRdzAsymptotics.MaxRank999Le42ResidualBounds

/-!
# Maximum rank of nine by nine by nine tensors

The supplied factors have denominator `10^12`; the right inverse is rounded
to denominator `2000`. The certificate uses residual `15/10^13`, defect
`17/100`, inverse norm `2653`, linear coefficient `252`, and radius `1/10^11`.
All finite arithmetic checks are evaluated by the kernel.
-/

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate999 : RdzCertificate 9 9 9 42 :=
  Cert999.certificate Cert999.alpha_bounds Cert999.residual_bounds Cert999.inverse_bounds

/-- Every real nine by nine by nine tensor has rank at most 42. -/
theorem maxRankLe_9_9_9_42_real : MaxRankLe ℝ 9 9 9 42 :=
  (maxRankLe_of_rdzCertificate certificate999 ℝ).1

/-- Every complex nine by nine by nine tensor has rank at most 42. -/
theorem maxRankLe_9_9_9_42_complex : MaxRankLe ℂ 9 9 9 42 :=
  (maxRankLe_of_rdzCertificate certificate999 ℝ).2.1

/-- The same bound over any real closed field, with the core API's assumptions. -/
theorem maxRankLe_9_9_9_42_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 9 9 9 42 :=
  (maxRankLe_of_rdzCertificate certificate999 R).2.2

end MaxrankRdzAsymptotics
