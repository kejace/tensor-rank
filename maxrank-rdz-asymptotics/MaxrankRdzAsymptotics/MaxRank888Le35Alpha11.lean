module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha11Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha11Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha11Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha11Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_11 (q : Fin 16) : alphaRow (176+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_176
  · exact alpha_row_177
  · exact alpha_row_178
  · exact alpha_row_179
  · exact alpha_row_180
  · exact alpha_row_181
  · exact alpha_row_182
  · exact alpha_row_183
  · exact alpha_row_184
  · exact alpha_row_185
  · exact alpha_row_186
  · exact alpha_row_187
  · exact alpha_row_188
  · exact alpha_row_189
  · exact alpha_row_190
  · exact alpha_row_191

end MaxrankRdzAsymptotics.Cert888
