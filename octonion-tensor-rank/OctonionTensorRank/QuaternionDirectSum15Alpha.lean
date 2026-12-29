module

public import OctonionTensorRank.QuaternionDirectSum15Alpha0
public import OctonionTensorRank.QuaternionDirectSum15Alpha1
public import OctonionTensorRank.QuaternionDirectSum15Alpha2
public import OctonionTensorRank.QuaternionDirectSum15Alpha3
public import OctonionTensorRank.QuaternionDirectSum15Alpha4
public import OctonionTensorRank.QuaternionDirectSum15Alpha5
public import OctonionTensorRank.QuaternionDirectSum15Alpha6
public import OctonionTensorRank.QuaternionDirectSum15Alpha7
public import OctonionTensorRank.QuaternionDirectSum15Alpha8
public import OctonionTensorRank.QuaternionDirectSum15Alpha9
public import OctonionTensorRank.QuaternionDirectSum15Alpha10
public import OctonionTensorRank.QuaternionDirectSum15Alpha11

import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15.Certificate

/-- Every row of the scaled inverse defect satisfies the rational alpha bound. -/
theorem defect_bound (i : Fin 144) :
    alphaRowInt i.val ≤ 400000000000000000000000000 := by
  have h := i.isLt
  by_cases h0 : i.val < 12
  · have e : i.val = 0 + (i.val - 0) := by omega
    rw [e]
    exact defect_chunk_0 ⟨i.val - 0, by omega⟩
  by_cases h1 : i.val < 24
  · have e : i.val = 12 + (i.val - 12) := by omega
    rw [e]
    exact defect_chunk_1 ⟨i.val - 12, by omega⟩
  by_cases h2 : i.val < 36
  · have e : i.val = 24 + (i.val - 24) := by omega
    rw [e]
    exact defect_chunk_2 ⟨i.val - 24, by omega⟩
  by_cases h3 : i.val < 48
  · have e : i.val = 36 + (i.val - 36) := by omega
    rw [e]
    exact defect_chunk_3 ⟨i.val - 36, by omega⟩
  by_cases h4 : i.val < 60
  · have e : i.val = 48 + (i.val - 48) := by omega
    rw [e]
    exact defect_chunk_4 ⟨i.val - 48, by omega⟩
  by_cases h5 : i.val < 72
  · have e : i.val = 60 + (i.val - 60) := by omega
    rw [e]
    exact defect_chunk_5 ⟨i.val - 60, by omega⟩
  by_cases h6 : i.val < 84
  · have e : i.val = 72 + (i.val - 72) := by omega
    rw [e]
    exact defect_chunk_6 ⟨i.val - 72, by omega⟩
  by_cases h7 : i.val < 96
  · have e : i.val = 84 + (i.val - 84) := by omega
    rw [e]
    exact defect_chunk_7 ⟨i.val - 84, by omega⟩
  by_cases h8 : i.val < 108
  · have e : i.val = 96 + (i.val - 96) := by omega
    rw [e]
    exact defect_chunk_8 ⟨i.val - 96, by omega⟩
  by_cases h9 : i.val < 120
  · have e : i.val = 108 + (i.val - 108) := by omega
    rw [e]
    exact defect_chunk_9 ⟨i.val - 108, by omega⟩
  by_cases h10 : i.val < 132
  · have e : i.val = 120 + (i.val - 120) := by omega
    rw [e]
    exact defect_chunk_10 ⟨i.val - 120, by omega⟩
  have e : i.val = 132 + (i.val - 132) := by omega
  rw [e]
  exact defect_chunk_11 ⟨i.val - 132, by omega⟩

end OctonionTensorRank.QuaternionDirectSum15.Certificate
