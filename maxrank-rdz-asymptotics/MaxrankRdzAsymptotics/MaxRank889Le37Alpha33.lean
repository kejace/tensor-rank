module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha33Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha33Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha33Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha33Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_33 (q : Fin 16) : alphaRow (528+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_528
  · exact alpha_row_529
  · exact alpha_row_530
  · exact alpha_row_531
  · exact alpha_row_532
  · exact alpha_row_533
  · exact alpha_row_534
  · exact alpha_row_535
  · exact alpha_row_536
  · exact alpha_row_537
  · exact alpha_row_538
  · exact alpha_row_539
  · exact alpha_row_540
  · exact alpha_row_541
  · exact alpha_row_542
  · exact alpha_row_543

end MaxrankRdzAsymptotics.Cert889
