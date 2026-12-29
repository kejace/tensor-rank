module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_24 : alphaRowInt 24 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_25 : alphaRowInt 25 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_26 : alphaRowInt 26 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_27 : alphaRowInt 27 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_28 : alphaRowInt 28 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_29 : alphaRowInt 29 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_30 : alphaRowInt 30 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_31 : alphaRowInt 31 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_32 : alphaRowInt 32 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_33 : alphaRowInt 33 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_34 : alphaRowInt 34 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_35 : alphaRowInt 35 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 24 through 35. -/
theorem defect_chunk_2 :
    ∀ i : Fin 12, alphaRowInt (24 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_24
  · exact row_25
  · exact row_26
  · exact row_27
  · exact row_28
  · exact row_29
  · exact row_30
  · exact row_31
  · exact row_32
  · exact row_33
  · exact row_34
  · exact row_35

end OctonionTensorRank.QuaternionDirectSum15.Certificate
