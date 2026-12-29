module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha17Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha17Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha17Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha17Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_17 (q : Fin 16) : alphaRow (272+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_272
  · exact alpha_row_273
  · exact alpha_row_274
  · exact alpha_row_275
  · exact alpha_row_276
  · exact alpha_row_277
  · exact alpha_row_278
  · exact alpha_row_279
  · exact alpha_row_280
  · exact alpha_row_281
  · exact alpha_row_282
  · exact alpha_row_283
  · exact alpha_row_284
  · exact alpha_row_285
  · exact alpha_row_286
  · exact alpha_row_287

end MaxrankRdzAsymptotics.Cert889
