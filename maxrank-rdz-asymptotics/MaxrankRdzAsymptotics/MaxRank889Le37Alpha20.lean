module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha20Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha20Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha20Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha20Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_20 (q : Fin 16) : alphaRow (320+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_320
  · exact alpha_row_321
  · exact alpha_row_322
  · exact alpha_row_323
  · exact alpha_row_324
  · exact alpha_row_325
  · exact alpha_row_326
  · exact alpha_row_327
  · exact alpha_row_328
  · exact alpha_row_329
  · exact alpha_row_330
  · exact alpha_row_331
  · exact alpha_row_332
  · exact alpha_row_333
  · exact alpha_row_334
  · exact alpha_row_335

end MaxrankRdzAsymptotics.Cert889
