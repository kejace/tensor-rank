module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha29Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha29Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha29Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha29Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_29 (q : Fin 16) : alphaRow (464+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_464
  · exact alpha_row_465
  · exact alpha_row_466
  · exact alpha_row_467
  · exact alpha_row_468
  · exact alpha_row_469
  · exact alpha_row_470
  · exact alpha_row_471
  · exact alpha_row_472
  · exact alpha_row_473
  · exact alpha_row_474
  · exact alpha_row_475
  · exact alpha_row_476
  · exact alpha_row_477
  · exact alpha_row_478
  · exact alpha_row_479

end MaxrankRdzAsymptotics.Cert888
