module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha19Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha19Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha19Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha19Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_19 (q : Fin 16) : alphaRow (304+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_304
  · exact alpha_row_305
  · exact alpha_row_306
  · exact alpha_row_307
  · exact alpha_row_308
  · exact alpha_row_309
  · exact alpha_row_310
  · exact alpha_row_311
  · exact alpha_row_312
  · exact alpha_row_313
  · exact alpha_row_314
  · exact alpha_row_315
  · exact alpha_row_316
  · exact alpha_row_317
  · exact alpha_row_318
  · exact alpha_row_319

end MaxrankRdzAsymptotics.Cert889
