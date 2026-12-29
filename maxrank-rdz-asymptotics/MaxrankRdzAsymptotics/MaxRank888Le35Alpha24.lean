module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha24Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha24Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha24Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha24Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_24 (q : Fin 16) : alphaRow (384+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_384
  · exact alpha_row_385
  · exact alpha_row_386
  · exact alpha_row_387
  · exact alpha_row_388
  · exact alpha_row_389
  · exact alpha_row_390
  · exact alpha_row_391
  · exact alpha_row_392
  · exact alpha_row_393
  · exact alpha_row_394
  · exact alpha_row_395
  · exact alpha_row_396
  · exact alpha_row_397
  · exact alpha_row_398
  · exact alpha_row_399

end MaxrankRdzAsymptotics.Cert888
