module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_60 : alphaRowInt 60 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_61 : alphaRowInt 61 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_62 : alphaRowInt 62 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_63 : alphaRowInt 63 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_64 : alphaRowInt 64 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_65 : alphaRowInt 65 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_66 : alphaRowInt 66 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_67 : alphaRowInt 67 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_68 : alphaRowInt 68 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_69 : alphaRowInt 69 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_70 : alphaRowInt 70 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_71 : alphaRowInt 71 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 60 through 71. -/
theorem defect_chunk_5 :
    ∀ i : Fin 12, alphaRowInt (60 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_60
  · exact row_61
  · exact row_62
  · exact row_63
  · exact row_64
  · exact row_65
  · exact row_66
  · exact row_67
  · exact row_68
  · exact row_69
  · exact row_70
  · exact row_71

end OctonionTensorRank.QuaternionDirectSum15.Certificate
