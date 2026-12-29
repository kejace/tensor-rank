module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha12Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha12Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha12Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha12Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_12 (q : Fin 16) : alphaRow (192+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_192
  · exact alpha_row_193
  · exact alpha_row_194
  · exact alpha_row_195
  · exact alpha_row_196
  · exact alpha_row_197
  · exact alpha_row_198
  · exact alpha_row_199
  · exact alpha_row_200
  · exact alpha_row_201
  · exact alpha_row_202
  · exact alpha_row_203
  · exact alpha_row_204
  · exact alpha_row_205
  · exact alpha_row_206
  · exact alpha_row_207

end MaxrankRdzAsymptotics.Cert888
