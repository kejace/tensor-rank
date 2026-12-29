module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha5Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha5Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha5Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha5Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_5 (q : Fin 16) : alphaRow (80+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_80
  · exact alpha_row_81
  · exact alpha_row_82
  · exact alpha_row_83
  · exact alpha_row_84
  · exact alpha_row_85
  · exact alpha_row_86
  · exact alpha_row_87
  · exact alpha_row_88
  · exact alpha_row_89
  · exact alpha_row_90
  · exact alpha_row_91
  · exact alpha_row_92
  · exact alpha_row_93
  · exact alpha_row_94
  · exact alpha_row_95

end MaxrankRdzAsymptotics.Cert888
