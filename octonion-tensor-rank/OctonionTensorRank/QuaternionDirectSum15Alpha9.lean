module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_108 : alphaRowInt 108 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_109 : alphaRowInt 109 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_110 : alphaRowInt 110 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_111 : alphaRowInt 111 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_112 : alphaRowInt 112 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_113 : alphaRowInt 113 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_114 : alphaRowInt 114 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_115 : alphaRowInt 115 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_116 : alphaRowInt 116 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_117 : alphaRowInt 117 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_118 : alphaRowInt 118 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_119 : alphaRowInt 119 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 108 through 119. -/
theorem defect_chunk_9 :
    ∀ i : Fin 12, alphaRowInt (108 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_108
  · exact row_109
  · exact row_110
  · exact row_111
  · exact row_112
  · exact row_113
  · exact row_114
  · exact row_115
  · exact row_116
  · exact row_117
  · exact row_118
  · exact row_119

end OctonionTensorRank.QuaternionDirectSum15.Certificate
