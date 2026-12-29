module

public import MaxrankRdzAsymptotics.MaxRank888Le35Map
public import MaxrankRdzAsymptotics.MaxRank888Le35AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank888Le35InverseBounds
public import MaxrankRdzAsymptotics.MaxRank888Le35ResidualBounds

/-!
# Maximum rank of eight by eight by eight tensors

The rational regular-zero certificate retains the supplied factor denominator
`10^12` and rounds the right inverse to denominator `1000`. Its certified bounds
are residual `14/10^13`, defect `23/100`, inverse norm `986`, linear variation
coefficient `210`, quadratic coefficient `105`, and radius `1/10^11`.
The integer checks use cached sparse Jacobian coefficients and packed integer
right-inverse data. The shared RDZ bridge supplies all three field conclusions.
-/

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate888 : RdzCertificate 8 8 8 35 :=
  Cert888.certificate Cert888.alpha_bounds Cert888.residual_bounds Cert888.inverse_bounds

/-- Every real eight by eight by eight tensor has rank at most 35. -/
theorem maxRankLe_8_8_8_35_real : MaxRankLe ℝ 8 8 8 35 :=
  (maxRankLe_of_rdzCertificate certificate888 ℝ).1

/-- Every complex eight by eight by eight tensor has rank at most 35. -/
theorem maxRankLe_8_8_8_35_complex : MaxRankLe ℂ 8 8 8 35 :=
  (maxRankLe_of_rdzCertificate certificate888 ℝ).2.1

/-- The same bound over any real closed field, with the core API's assumptions. -/
theorem maxRankLe_8_8_8_35_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 8 8 35 :=
  (maxRankLe_of_rdzCertificate certificate888 R).2.2

end MaxrankRdzAsymptotics
