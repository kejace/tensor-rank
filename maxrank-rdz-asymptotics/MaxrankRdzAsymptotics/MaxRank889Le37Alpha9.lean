module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha9Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha9Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha9Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha9Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_9 (q : Fin 16) : alphaRow (144+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_144
  · exact alpha_row_145
  · exact alpha_row_146
  · exact alpha_row_147
  · exact alpha_row_148
  · exact alpha_row_149
  · exact alpha_row_150
  · exact alpha_row_151
  · exact alpha_row_152
  · exact alpha_row_153
  · exact alpha_row_154
  · exact alpha_row_155
  · exact alpha_row_156
  · exact alpha_row_157
  · exact alpha_row_158
  · exact alpha_row_159

end MaxrankRdzAsymptotics.Cert889
