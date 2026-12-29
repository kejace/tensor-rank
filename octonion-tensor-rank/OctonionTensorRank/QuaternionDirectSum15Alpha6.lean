module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_72 : alphaRowInt 72 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_73 : alphaRowInt 73 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_74 : alphaRowInt 74 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_75 : alphaRowInt 75 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_76 : alphaRowInt 76 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_77 : alphaRowInt 77 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_78 : alphaRowInt 78 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_79 : alphaRowInt 79 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_80 : alphaRowInt 80 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_81 : alphaRowInt 81 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_82 : alphaRowInt 82 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_83 : alphaRowInt 83 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 72 through 83. -/
theorem defect_chunk_6 :
    ∀ i : Fin 12, alphaRowInt (72 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_72
  · exact row_73
  · exact row_74
  · exact row_75
  · exact row_76
  · exact row_77
  · exact row_78
  · exact row_79
  · exact row_80
  · exact row_81
  · exact row_82
  · exact row_83

end OctonionTensorRank.QuaternionDirectSum15.Certificate
