module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_12 : alphaRowInt 12 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_13 : alphaRowInt 13 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_14 : alphaRowInt 14 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_15 : alphaRowInt 15 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_16 : alphaRowInt 16 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_17 : alphaRowInt 17 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_18 : alphaRowInt 18 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_19 : alphaRowInt 19 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_20 : alphaRowInt 20 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_21 : alphaRowInt 21 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_22 : alphaRowInt 22 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_23 : alphaRowInt 23 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 12 through 23. -/
theorem defect_chunk_1 :
    ∀ i : Fin 12, alphaRowInt (12 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_12
  · exact row_13
  · exact row_14
  · exact row_15
  · exact row_16
  · exact row_17
  · exact row_18
  · exact row_19
  · exact row_20
  · exact row_21
  · exact row_22
  · exact row_23

end OctonionTensorRank.QuaternionDirectSum15.Certificate
