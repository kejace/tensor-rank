module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha28Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha28Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha28Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha28Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_28 (q : Fin 16) : alphaRow (448+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_448
  · exact alpha_row_449
  · exact alpha_row_450
  · exact alpha_row_451
  · exact alpha_row_452
  · exact alpha_row_453
  · exact alpha_row_454
  · exact alpha_row_455
  · exact alpha_row_456
  · exact alpha_row_457
  · exact alpha_row_458
  · exact alpha_row_459
  · exact alpha_row_460
  · exact alpha_row_461
  · exact alpha_row_462
  · exact alpha_row_463

end MaxrankRdzAsymptotics.Cert888
