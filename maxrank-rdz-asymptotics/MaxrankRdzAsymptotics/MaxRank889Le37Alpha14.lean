module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha14Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha14Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha14Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha14Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_14 (q : Fin 16) : alphaRow (224+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_224
  · exact alpha_row_225
  · exact alpha_row_226
  · exact alpha_row_227
  · exact alpha_row_228
  · exact alpha_row_229
  · exact alpha_row_230
  · exact alpha_row_231
  · exact alpha_row_232
  · exact alpha_row_233
  · exact alpha_row_234
  · exact alpha_row_235
  · exact alpha_row_236
  · exact alpha_row_237
  · exact alpha_row_238
  · exact alpha_row_239

end MaxrankRdzAsymptotics.Cert889
