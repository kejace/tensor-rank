module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha26Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha26Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha26Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha26Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_26 (q : Fin 16) : alphaRow (416+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_416
  · exact alpha_row_417
  · exact alpha_row_418
  · exact alpha_row_419
  · exact alpha_row_420
  · exact alpha_row_421
  · exact alpha_row_422
  · exact alpha_row_423
  · exact alpha_row_424
  · exact alpha_row_425
  · exact alpha_row_426
  · exact alpha_row_427
  · exact alpha_row_428
  · exact alpha_row_429
  · exact alpha_row_430
  · exact alpha_row_431

end MaxrankRdzAsymptotics.Cert889
