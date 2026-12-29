module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha23Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha23Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha23Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha23Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_23 (q : Fin 16) : alphaRow (368+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_368
  · exact alpha_row_369
  · exact alpha_row_370
  · exact alpha_row_371
  · exact alpha_row_372
  · exact alpha_row_373
  · exact alpha_row_374
  · exact alpha_row_375
  · exact alpha_row_376
  · exact alpha_row_377
  · exact alpha_row_378
  · exact alpha_row_379
  · exact alpha_row_380
  · exact alpha_row_381
  · exact alpha_row_382
  · exact alpha_row_383

end MaxrankRdzAsymptotics.Cert888
