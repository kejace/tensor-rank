module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha35Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha35Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha35Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha35Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_35 (q : Fin 16) : alphaRow (560+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_560
  · exact alpha_row_561
  · exact alpha_row_562
  · exact alpha_row_563
  · exact alpha_row_564
  · exact alpha_row_565
  · exact alpha_row_566
  · exact alpha_row_567
  · exact alpha_row_568
  · exact alpha_row_569
  · exact alpha_row_570
  · exact alpha_row_571
  · exact alpha_row_572
  · exact alpha_row_573
  · exact alpha_row_574
  · exact alpha_row_575

end MaxrankRdzAsymptotics.Cert889
