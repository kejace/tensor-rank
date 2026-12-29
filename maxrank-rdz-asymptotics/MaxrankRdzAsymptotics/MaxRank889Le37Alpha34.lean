module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha34Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha34Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha34Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha34Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_34 (q : Fin 16) : alphaRow (544+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_544
  · exact alpha_row_545
  · exact alpha_row_546
  · exact alpha_row_547
  · exact alpha_row_548
  · exact alpha_row_549
  · exact alpha_row_550
  · exact alpha_row_551
  · exact alpha_row_552
  · exact alpha_row_553
  · exact alpha_row_554
  · exact alpha_row_555
  · exact alpha_row_556
  · exact alpha_row_557
  · exact alpha_row_558
  · exact alpha_row_559

end MaxrankRdzAsymptotics.Cert889
