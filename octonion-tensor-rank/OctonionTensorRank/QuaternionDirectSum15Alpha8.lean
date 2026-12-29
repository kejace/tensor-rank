module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_96 : alphaRowInt 96 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_97 : alphaRowInt 97 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_98 : alphaRowInt 98 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_99 : alphaRowInt 99 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_100 : alphaRowInt 100 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_101 : alphaRowInt 101 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_102 : alphaRowInt 102 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_103 : alphaRowInt 103 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_104 : alphaRowInt 104 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_105 : alphaRowInt 105 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_106 : alphaRowInt 106 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_107 : alphaRowInt 107 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 96 through 107. -/
theorem defect_chunk_8 :
    ∀ i : Fin 12, alphaRowInt (96 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_96
  · exact row_97
  · exact row_98
  · exact row_99
  · exact row_100
  · exact row_101
  · exact row_102
  · exact row_103
  · exact row_104
  · exact row_105
  · exact row_106
  · exact row_107

end OctonionTensorRank.QuaternionDirectSum15.Certificate
