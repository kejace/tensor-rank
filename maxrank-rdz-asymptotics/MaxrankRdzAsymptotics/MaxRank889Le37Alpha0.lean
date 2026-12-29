module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha0Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha0Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha0Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha0Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_0 (q : Fin 16) : alphaRow (0+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_0
  · exact alpha_row_1
  · exact alpha_row_2
  · exact alpha_row_3
  · exact alpha_row_4
  · exact alpha_row_5
  · exact alpha_row_6
  · exact alpha_row_7
  · exact alpha_row_8
  · exact alpha_row_9
  · exact alpha_row_10
  · exact alpha_row_11
  · exact alpha_row_12
  · exact alpha_row_13
  · exact alpha_row_14
  · exact alpha_row_15

end MaxrankRdzAsymptotics.Cert889
