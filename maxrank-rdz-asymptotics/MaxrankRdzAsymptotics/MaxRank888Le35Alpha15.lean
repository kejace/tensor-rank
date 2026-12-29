module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha15Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha15Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha15Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha15Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_15 (q : Fin 16) : alphaRow (240+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_240
  · exact alpha_row_241
  · exact alpha_row_242
  · exact alpha_row_243
  · exact alpha_row_244
  · exact alpha_row_245
  · exact alpha_row_246
  · exact alpha_row_247
  · exact alpha_row_248
  · exact alpha_row_249
  · exact alpha_row_250
  · exact alpha_row_251
  · exact alpha_row_252
  · exact alpha_row_253
  · exact alpha_row_254
  · exact alpha_row_255

end MaxrankRdzAsymptotics.Cert888
