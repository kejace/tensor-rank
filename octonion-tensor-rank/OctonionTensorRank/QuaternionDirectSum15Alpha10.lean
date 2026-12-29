module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_120 : alphaRowInt 120 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_121 : alphaRowInt 121 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_122 : alphaRowInt 122 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_123 : alphaRowInt 123 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_124 : alphaRowInt 124 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_125 : alphaRowInt 125 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_126 : alphaRowInt 126 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_127 : alphaRowInt 127 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_128 : alphaRowInt 128 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_129 : alphaRowInt 129 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_130 : alphaRowInt 130 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_131 : alphaRowInt 131 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 120 through 131. -/
theorem defect_chunk_10 :
    ∀ i : Fin 12, alphaRowInt (120 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_120
  · exact row_121
  · exact row_122
  · exact row_123
  · exact row_124
  · exact row_125
  · exact row_126
  · exact row_127
  · exact row_128
  · exact row_129
  · exact row_130
  · exact row_131

end OctonionTensorRank.QuaternionDirectSum15.Certificate
