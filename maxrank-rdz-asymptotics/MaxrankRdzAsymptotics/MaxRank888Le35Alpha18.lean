module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha18Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha18Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha18Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha18Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_18 (q : Fin 16) : alphaRow (288+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_288
  · exact alpha_row_289
  · exact alpha_row_290
  · exact alpha_row_291
  · exact alpha_row_292
  · exact alpha_row_293
  · exact alpha_row_294
  · exact alpha_row_295
  · exact alpha_row_296
  · exact alpha_row_297
  · exact alpha_row_298
  · exact alpha_row_299
  · exact alpha_row_300
  · exact alpha_row_301
  · exact alpha_row_302
  · exact alpha_row_303

end MaxrankRdzAsymptotics.Cert888
