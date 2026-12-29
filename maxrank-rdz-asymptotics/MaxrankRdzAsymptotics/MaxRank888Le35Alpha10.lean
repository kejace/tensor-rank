module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha10Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha10Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha10Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha10Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_10 (q : Fin 16) : alphaRow (160+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_160
  · exact alpha_row_161
  · exact alpha_row_162
  · exact alpha_row_163
  · exact alpha_row_164
  · exact alpha_row_165
  · exact alpha_row_166
  · exact alpha_row_167
  · exact alpha_row_168
  · exact alpha_row_169
  · exact alpha_row_170
  · exact alpha_row_171
  · exact alpha_row_172
  · exact alpha_row_173
  · exact alpha_row_174
  · exact alpha_row_175

end MaxrankRdzAsymptotics.Cert888
