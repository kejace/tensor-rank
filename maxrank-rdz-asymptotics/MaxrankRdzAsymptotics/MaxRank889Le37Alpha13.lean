module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha13Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha13Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha13Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha13Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_13 (q : Fin 16) : alphaRow (208+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_208
  · exact alpha_row_209
  · exact alpha_row_210
  · exact alpha_row_211
  · exact alpha_row_212
  · exact alpha_row_213
  · exact alpha_row_214
  · exact alpha_row_215
  · exact alpha_row_216
  · exact alpha_row_217
  · exact alpha_row_218
  · exact alpha_row_219
  · exact alpha_row_220
  · exact alpha_row_221
  · exact alpha_row_222
  · exact alpha_row_223

end MaxrankRdzAsymptotics.Cert889
