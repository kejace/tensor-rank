module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha6Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha6Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha6Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha6Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_6 (q : Fin 16) : alphaRow (96+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_96
  · exact alpha_row_97
  · exact alpha_row_98
  · exact alpha_row_99
  · exact alpha_row_100
  · exact alpha_row_101
  · exact alpha_row_102
  · exact alpha_row_103
  · exact alpha_row_104
  · exact alpha_row_105
  · exact alpha_row_106
  · exact alpha_row_107
  · exact alpha_row_108
  · exact alpha_row_109
  · exact alpha_row_110
  · exact alpha_row_111

end MaxrankRdzAsymptotics.Cert889
