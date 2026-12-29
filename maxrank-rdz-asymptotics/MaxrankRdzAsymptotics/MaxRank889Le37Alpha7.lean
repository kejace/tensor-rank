module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha7Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha7Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha7Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha7Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_7 (q : Fin 16) : alphaRow (112+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_112
  · exact alpha_row_113
  · exact alpha_row_114
  · exact alpha_row_115
  · exact alpha_row_116
  · exact alpha_row_117
  · exact alpha_row_118
  · exact alpha_row_119
  · exact alpha_row_120
  · exact alpha_row_121
  · exact alpha_row_122
  · exact alpha_row_123
  · exact alpha_row_124
  · exact alpha_row_125
  · exact alpha_row_126
  · exact alpha_row_127

end MaxrankRdzAsymptotics.Cert889
