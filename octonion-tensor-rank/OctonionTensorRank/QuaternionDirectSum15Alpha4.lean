module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_48 : alphaRowInt 48 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_49 : alphaRowInt 49 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_50 : alphaRowInt 50 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_51 : alphaRowInt 51 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_52 : alphaRowInt 52 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_53 : alphaRowInt 53 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_54 : alphaRowInt 54 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_55 : alphaRowInt 55 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_56 : alphaRowInt 56 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_57 : alphaRowInt 57 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_58 : alphaRowInt 58 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_59 : alphaRowInt 59 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 48 through 59. -/
theorem defect_chunk_4 :
    ∀ i : Fin 12, alphaRowInt (48 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_48
  · exact row_49
  · exact row_50
  · exact row_51
  · exact row_52
  · exact row_53
  · exact row_54
  · exact row_55
  · exact row_56
  · exact row_57
  · exact row_58
  · exact row_59

end OctonionTensorRank.QuaternionDirectSum15.Certificate
