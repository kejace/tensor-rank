module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option Elab.async false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_0 : alphaRowInt 0 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_1 : alphaRowInt 1 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_2 : alphaRowInt 2 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_3 : alphaRowInt 3 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_4 : alphaRowInt 4 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_5 : alphaRowInt 5 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_6 : alphaRowInt 6 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_7 : alphaRowInt 7 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_8 : alphaRowInt 8 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_9 : alphaRowInt 9 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_10 : alphaRowInt 10 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_11 : alphaRowInt 11 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 0 through 11. -/
theorem defect_chunk_0 :
    ∀ i : Fin 12, alphaRowInt (0 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_0
  · exact row_1
  · exact row_2
  · exact row_3
  · exact row_4
  · exact row_5
  · exact row_6
  · exact row_7
  · exact row_8
  · exact row_9
  · exact row_10
  · exact row_11

end OctonionTensorRank.QuaternionDirectSum15.Certificate
