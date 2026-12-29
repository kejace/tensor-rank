module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha22Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha22Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha22Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha22Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_22 (q : Fin 16) : alphaRow (352+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_352
  · exact alpha_row_353
  · exact alpha_row_354
  · exact alpha_row_355
  · exact alpha_row_356
  · exact alpha_row_357
  · exact alpha_row_358
  · exact alpha_row_359
  · exact alpha_row_360
  · exact alpha_row_361
  · exact alpha_row_362
  · exact alpha_row_363
  · exact alpha_row_364
  · exact alpha_row_365
  · exact alpha_row_366
  · exact alpha_row_367

end MaxrankRdzAsymptotics.Cert888
