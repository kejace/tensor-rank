module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha25Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha25Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha25Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha25Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_25 (q : Fin 16) : alphaRow (400+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_400
  · exact alpha_row_401
  · exact alpha_row_402
  · exact alpha_row_403
  · exact alpha_row_404
  · exact alpha_row_405
  · exact alpha_row_406
  · exact alpha_row_407
  · exact alpha_row_408
  · exact alpha_row_409
  · exact alpha_row_410
  · exact alpha_row_411
  · exact alpha_row_412
  · exact alpha_row_413
  · exact alpha_row_414
  · exact alpha_row_415

end MaxrankRdzAsymptotics.Cert888
