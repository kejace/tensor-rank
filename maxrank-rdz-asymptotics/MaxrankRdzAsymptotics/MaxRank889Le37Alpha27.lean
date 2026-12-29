module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha27Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha27Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha27Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha27Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_27 (q : Fin 16) : alphaRow (432+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_432
  · exact alpha_row_433
  · exact alpha_row_434
  · exact alpha_row_435
  · exact alpha_row_436
  · exact alpha_row_437
  · exact alpha_row_438
  · exact alpha_row_439
  · exact alpha_row_440
  · exact alpha_row_441
  · exact alpha_row_442
  · exact alpha_row_443
  · exact alpha_row_444
  · exact alpha_row_445
  · exact alpha_row_446
  · exact alpha_row_447

end MaxrankRdzAsymptotics.Cert889
