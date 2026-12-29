module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha1Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha1Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha1Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha1Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_1 (q : Fin 16) : alphaRow (16+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_16
  · exact alpha_row_17
  · exact alpha_row_18
  · exact alpha_row_19
  · exact alpha_row_20
  · exact alpha_row_21
  · exact alpha_row_22
  · exact alpha_row_23
  · exact alpha_row_24
  · exact alpha_row_25
  · exact alpha_row_26
  · exact alpha_row_27
  · exact alpha_row_28
  · exact alpha_row_29
  · exact alpha_row_30
  · exact alpha_row_31

end MaxrankRdzAsymptotics.Cert889
