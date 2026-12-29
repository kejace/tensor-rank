module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha30Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha30Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha30Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha30Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_30 (q : Fin 16) : alphaRow (480+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_480
  · exact alpha_row_481
  · exact alpha_row_482
  · exact alpha_row_483
  · exact alpha_row_484
  · exact alpha_row_485
  · exact alpha_row_486
  · exact alpha_row_487
  · exact alpha_row_488
  · exact alpha_row_489
  · exact alpha_row_490
  · exact alpha_row_491
  · exact alpha_row_492
  · exact alpha_row_493
  · exact alpha_row_494
  · exact alpha_row_495

end MaxrankRdzAsymptotics.Cert889
