module

public import OctonionTensorRank.TauOctonionRank13Quotient
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-! Identification of the stored Gaussian coefficients with the scroll forms. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Hermitian

set_option maxHeartbeats 0
set_option maxRecDepth 4096

noncomputable def gaussianValue (c : Rank13Data.GaussianInt) : ℂ :=
  (c.1 : ℂ) + Complex.I * (c.2 : ℂ)

noncomputable def phiScaledEval (p q : ℂ) (j : Fin 5) : ℂ :=
  ∑ k : Fin 13, gaussianValue (Rank13Data.phiScaled j k) * p ^ (12 - k.val) * q ^ k.val

/-- All five degree-twelve coefficient arrays are exactly the scaled scroll map. -/
theorem phiScaled_matches (p q : ℂ) (j : Fin 5) :
    phiScaledEval p q j = (10 ^ 18 : ℂ) * phi p q j := by
  fin_cases j <;>
    norm_num [phiScaledEval, gaussianValue, Rank13Data.phiScaled, phi,
      spinorA, spinorB, spinorNu, spinorMu, spatialA, spatialB, spatialNu, spatialMu,
      N, Fin.sum_univ_succ] <;>
    ring_nf <;> norm_num [Complex.I_sq] <;> ring

end OctonionTensorRank.Rank13Hermitian
