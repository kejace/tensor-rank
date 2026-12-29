module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha3Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha3Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha3Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha3Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_3 (q : Fin 16) : alphaRow (48+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_48
  · exact alpha_row_49
  · exact alpha_row_50
  · exact alpha_row_51
  · exact alpha_row_52
  · exact alpha_row_53
  · exact alpha_row_54
  · exact alpha_row_55
  · exact alpha_row_56
  · exact alpha_row_57
  · exact alpha_row_58
  · exact alpha_row_59
  · exact alpha_row_60
  · exact alpha_row_61
  · exact alpha_row_62
  · exact alpha_row_63

end MaxrankRdzAsymptotics.Cert889
