module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha32Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha32Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha32Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha32Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_32 (q : Fin 16) : alphaRow (512+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_512
  · exact alpha_row_513
  · exact alpha_row_514
  · exact alpha_row_515
  · exact alpha_row_516
  · exact alpha_row_517
  · exact alpha_row_518
  · exact alpha_row_519
  · exact alpha_row_520
  · exact alpha_row_521
  · exact alpha_row_522
  · exact alpha_row_523
  · exact alpha_row_524
  · exact alpha_row_525
  · exact alpha_row_526
  · exact alpha_row_527

end MaxrankRdzAsymptotics.Cert889
