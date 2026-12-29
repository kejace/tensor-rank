module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_84 : alphaRowInt 84 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_85 : alphaRowInt 85 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_86 : alphaRowInt 86 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_87 : alphaRowInt 87 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_88 : alphaRowInt 88 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_89 : alphaRowInt 89 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_90 : alphaRowInt 90 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_91 : alphaRowInt 91 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_92 : alphaRowInt 92 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_93 : alphaRowInt 93 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_94 : alphaRowInt 94 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_95 : alphaRowInt 95 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 84 through 95. -/
theorem defect_chunk_7 :
    ∀ i : Fin 12, alphaRowInt (84 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_84
  · exact row_85
  · exact row_86
  · exact row_87
  · exact row_88
  · exact row_89
  · exact row_90
  · exact row_91
  · exact row_92
  · exact row_93
  · exact row_94
  · exact row_95

end OctonionTensorRank.QuaternionDirectSum15.Certificate
