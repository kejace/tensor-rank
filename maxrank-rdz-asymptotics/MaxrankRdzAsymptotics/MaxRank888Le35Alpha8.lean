module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha8Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha8Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha8Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha8Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_8 (q : Fin 16) : alphaRow (128+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_128
  · exact alpha_row_129
  · exact alpha_row_130
  · exact alpha_row_131
  · exact alpha_row_132
  · exact alpha_row_133
  · exact alpha_row_134
  · exact alpha_row_135
  · exact alpha_row_136
  · exact alpha_row_137
  · exact alpha_row_138
  · exact alpha_row_139
  · exact alpha_row_140
  · exact alpha_row_141
  · exact alpha_row_142
  · exact alpha_row_143

end MaxrankRdzAsymptotics.Cert888
