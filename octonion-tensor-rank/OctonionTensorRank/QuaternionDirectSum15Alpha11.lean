module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_132 : alphaRowInt 132 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_133 : alphaRowInt 133 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_134 : alphaRowInt 134 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_135 : alphaRowInt 135 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_136 : alphaRowInt 136 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_137 : alphaRowInt 137 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_138 : alphaRowInt 138 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_139 : alphaRowInt 139 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_140 : alphaRowInt 140 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_141 : alphaRowInt 141 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_142 : alphaRowInt 142 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_143 : alphaRowInt 143 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 132 through 143. -/
theorem defect_chunk_11 :
    ∀ i : Fin 12, alphaRowInt (132 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_132
  · exact row_133
  · exact row_134
  · exact row_135
  · exact row_136
  · exact row_137
  · exact row_138
  · exact row_139
  · exact row_140
  · exact row_141
  · exact row_142
  · exact row_143

end OctonionTensorRank.QuaternionDirectSum15.Certificate
