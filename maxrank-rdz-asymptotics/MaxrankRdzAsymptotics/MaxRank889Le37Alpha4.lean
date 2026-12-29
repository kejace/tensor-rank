module

public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha4Part0
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha4Part1
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha4Part2
public import MaxrankRdzAsymptotics.MaxRank889Le37Alpha4Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem alpha_chunk_4 (q : Fin 16) : alphaRow (64+q) ≤ 260000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_64
  · exact alpha_row_65
  · exact alpha_row_66
  · exact alpha_row_67
  · exact alpha_row_68
  · exact alpha_row_69
  · exact alpha_row_70
  · exact alpha_row_71
  · exact alpha_row_72
  · exact alpha_row_73
  · exact alpha_row_74
  · exact alpha_row_75
  · exact alpha_row_76
  · exact alpha_row_77
  · exact alpha_row_78
  · exact alpha_row_79

end MaxrankRdzAsymptotics.Cert889
