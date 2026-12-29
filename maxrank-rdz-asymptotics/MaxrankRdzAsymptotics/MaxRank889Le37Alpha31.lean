module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha31Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha31Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha31Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha31Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_31 (q : Fin 16) : alphaRow (496+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_496
  · exact alpha_row_497
  · exact alpha_row_498
  · exact alpha_row_499
  · exact alpha_row_500
  · exact alpha_row_501
  · exact alpha_row_502
  · exact alpha_row_503
  · exact alpha_row_504
  · exact alpha_row_505
  · exact alpha_row_506
  · exact alpha_row_507
  · exact alpha_row_508
  · exact alpha_row_509
  · exact alpha_row_510
  · exact alpha_row_511

end MaxrankRdzAsymptotics.Cert889
