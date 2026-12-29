module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha21Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha21Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha21Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha21Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_21 (q : Fin 16) : alphaRow (336+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_336
  · exact alpha_row_337
  · exact alpha_row_338
  · exact alpha_row_339
  · exact alpha_row_340
  · exact alpha_row_341
  · exact alpha_row_342
  · exact alpha_row_343
  · exact alpha_row_344
  · exact alpha_row_345
  · exact alpha_row_346
  · exact alpha_row_347
  · exact alpha_row_348
  · exact alpha_row_349
  · exact alpha_row_350
  · exact alpha_row_351

end MaxrankRdzAsymptotics.Cert888
