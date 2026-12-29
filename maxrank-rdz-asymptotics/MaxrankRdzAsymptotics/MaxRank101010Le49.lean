module

public import MaxrankRdzAsymptotics.MaxRank101010Le49Map
public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaBounds
public import MaxrankRdzAsymptotics.MaxRank101010Le49InverseBounds
public import MaxrankRdzAsymptotics.MaxRank101010Le49ResidualBounds

/-!
# Maximum rank of ten by ten by ten tensors

The rational regular-zero certificate retains the supplied factor denominator
`10^12` and rounds the right inverse to denominator `2000`. Its certified bounds
are residual `12/10^13`, defect `19/100`, inverse norm `703`, linear variation
coefficient `294`, quadratic coefficient `147`, and radius `1/10^11`.
The integer checks use cached sparse Jacobian coefficients and packed integer
right-inverse data. The shared RDZ bridge supplies all three field conclusions.
-/

@[expose] public section
namespace MaxrankRdzAsymptotics
open TensorRankCore

noncomputable def certificate101010 : RdzCertificate 10 10 10 49 :=
  Cert101010.certificate Cert101010.alpha_bounds Cert101010.residual_bounds Cert101010.inverse_bounds

/-- Every real ten by ten by ten tensor has rank at most 49. -/
theorem maxRankLe_10_10_10_49_real : MaxRankLe ℝ 10 10 10 49 :=
  (maxRankLe_of_rdzCertificate certificate101010 ℝ).1

/-- Every complex ten by ten by ten tensor has rank at most 49. -/
theorem maxRankLe_10_10_10_49_complex : MaxRankLe ℂ 10 10 10 49 :=
  (maxRankLe_of_rdzCertificate certificate101010 ℝ).2.1

/-- The same bound over any real closed field, with the core API's assumptions. -/
theorem maxRankLe_10_10_10_49_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 10 10 10 49 :=
  (maxRankLe_of_rdzCertificate certificate101010 R).2.2

end MaxrankRdzAsymptotics
