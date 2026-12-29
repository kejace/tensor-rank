module

public import OctonionTensorRank.QuaternionDirectSum15AlphaBase
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_36 : alphaRowInt 36 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_37 : alphaRowInt 37 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_38 : alphaRowInt 38 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_39 : alphaRowInt 39 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_40 : alphaRowInt 40 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_41 : alphaRowInt 41 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_42 : alphaRowInt 42 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_43 : alphaRowInt 43 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_44 : alphaRowInt 44 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_45 : alphaRowInt 45 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_46 : alphaRowInt 46 ≤ 400000000000000000000000000 := by
  decide +kernel

private theorem row_47 : alphaRowInt 47 ≤ 400000000000000000000000000 := by
  decide +kernel

/-- Kernel check for defect rows 36 through 47. -/
theorem defect_chunk_3 :
    ∀ i : Fin 12, alphaRowInt (36 + i.val) ≤ 400000000000000000000000000 := by
  intro i
  fin_cases i
  · exact row_36
  · exact row_37
  · exact row_38
  · exact row_39
  · exact row_40
  · exact row_41
  · exact row_42
  · exact row_43
  · exact row_44
  · exact row_45
  · exact row_46
  · exact row_47

end OctonionTensorRank.QuaternionDirectSum15.Certificate
