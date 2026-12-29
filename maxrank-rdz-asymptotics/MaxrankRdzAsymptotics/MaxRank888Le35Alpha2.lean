module

public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha2Part0
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha2Part1
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha2Part2
public import MaxrankRdzAsymptotics.MaxRank888Le35Alpha2Part3
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem alpha_chunk_2 (q : Fin 16) : alphaRow (32+q) ≤ 230000000000000000000000000 := by
  fin_cases q
  · exact alpha_row_32
  · exact alpha_row_33
  · exact alpha_row_34
  · exact alpha_row_35
  · exact alpha_row_36
  · exact alpha_row_37
  · exact alpha_row_38
  · exact alpha_row_39
  · exact alpha_row_40
  · exact alpha_row_41
  · exact alpha_row_42
  · exact alpha_row_43
  · exact alpha_row_44
  · exact alpha_row_45
  · exact alpha_row_46
  · exact alpha_row_47

end MaxrankRdzAsymptotics.Cert888
