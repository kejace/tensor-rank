module

public import TensorRankCore.Tensor3.RealClosedTransfer
public import Mathlib.FieldTheory.IsRealClosed.Real
import Maxrank444.Real.MaxRankReal444Theorem
import Maxrank444.Real.MaxRankReal443Theorem

/-! Exact maximal tensor ranks over arbitrary real-closed fields, obtained
from the real theorems by Tarski–Seidenberg transfer. -/

@[expose] public section

namespace Maxrank444

/-- Every real-closed field has exact maximal 4 × 4 × 4 tensor rank eight. -/
theorem exactMaxRank_444_eight_realClosed {R : Type*} [Field R] [IsRealClosed R] :
    ExactMaxRank R 4 4 4 8 := by
  exact (TensorRankCore.exactMaxRank_realClosed_iff ℝ R).mp
    Real.maxrank_real_444_eq_eight

/-- Every real-closed field has exact maximal 4 × 4 × 3 tensor rank seven. -/
theorem exactMaxRank_443_seven_realClosed {R : Type*} [Field R] [IsRealClosed R] :
    ExactMaxRank R 4 4 3 7 := by
  exact (TensorRankCore.exactMaxRank_realClosed_iff ℝ R).mp
    Real.maxrank_real_443_eq_seven

end Maxrank444
