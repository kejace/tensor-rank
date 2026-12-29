module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha16Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha16Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha16Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha16Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_16 (q : Fin 16) : alphaRow (256+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_256
  · exact alpha_row_257
  · exact alpha_row_258
  · exact alpha_row_259
  · exact alpha_row_260
  · exact alpha_row_261
  · exact alpha_row_262
  · exact alpha_row_263
  · exact alpha_row_264
  · exact alpha_row_265
  · exact alpha_row_266
  · exact alpha_row_267
  · exact alpha_row_268
  · exact alpha_row_269
  · exact alpha_row_270
  · exact alpha_row_271

end MaxrankRdzAsymptotics.Cert889
