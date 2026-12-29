module

public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff0
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff1
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff2
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff3
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff4
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff5
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff6
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff7
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff8
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff9
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff10
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff11
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff12
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff13
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff14
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff15
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff16
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff17
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff18
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff19
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff20
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff21
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff22
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff23
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff24
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff25
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff26
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff27
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff28
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff29
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff30
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff31
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff32
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff33
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff34
public import MaxrankRdzAsymptotics.MaxRank889Le37Coeff35
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

def coefCodeRow (q : Nat) : Nat → Nat :=
  ((if q / 16 < 18 then (if q / 16 < 9 then (if q / 16 < 4 then (if q / 16 < 2 then (if q / 16 < 1 then coefPackedBlock0 else coefPackedBlock1) else (if q / 16 < 3 then coefPackedBlock2 else coefPackedBlock3)) else (if q / 16 < 6 then (if q / 16 < 5 then coefPackedBlock4 else coefPackedBlock5) else (if q / 16 < 7 then coefPackedBlock6 else (if q / 16 < 8 then coefPackedBlock7 else coefPackedBlock8)))) else (if q / 16 < 13 then (if q / 16 < 11 then (if q / 16 < 10 then coefPackedBlock9 else coefPackedBlock10) else (if q / 16 < 12 then coefPackedBlock11 else coefPackedBlock12)) else (if q / 16 < 15 then (if q / 16 < 14 then coefPackedBlock13 else coefPackedBlock14) else (if q / 16 < 16 then coefPackedBlock15 else (if q / 16 < 17 then coefPackedBlock16 else coefPackedBlock17))))) else (if q / 16 < 27 then (if q / 16 < 22 then (if q / 16 < 20 then (if q / 16 < 19 then coefPackedBlock18 else coefPackedBlock19) else (if q / 16 < 21 then coefPackedBlock20 else coefPackedBlock21)) else (if q / 16 < 24 then (if q / 16 < 23 then coefPackedBlock22 else coefPackedBlock23) else (if q / 16 < 25 then coefPackedBlock24 else (if q / 16 < 26 then coefPackedBlock25 else coefPackedBlock26)))) else (if q / 16 < 31 then (if q / 16 < 29 then (if q / 16 < 28 then coefPackedBlock27 else coefPackedBlock28) else (if q / 16 < 30 then coefPackedBlock29 else coefPackedBlock30)) else (if q / 16 < 33 then (if q / 16 < 32 then coefPackedBlock31 else coefPackedBlock32) else (if q / 16 < 34 then coefPackedBlock33 else (if q / 16 < 35 then coefPackedBlock34 else coefPackedBlock35))))))) q

def coefCode (q s : Nat) : Nat :=
  coefCodeRow q s / coefDen s % 4835703278458516698824704

def coefRow (q : Nat) : Nat → Int :=
  ((if q / 16 < 18 then (if q / 16 < 9 then (if q / 16 < 4 then (if q / 16 < 2 then (if q / 16 < 1 then coefBlock0 else coefBlock1) else (if q / 16 < 3 then coefBlock2 else coefBlock3)) else (if q / 16 < 6 then (if q / 16 < 5 then coefBlock4 else coefBlock5) else (if q / 16 < 7 then coefBlock6 else (if q / 16 < 8 then coefBlock7 else coefBlock8)))) else (if q / 16 < 13 then (if q / 16 < 11 then (if q / 16 < 10 then coefBlock9 else coefBlock10) else (if q / 16 < 12 then coefBlock11 else coefBlock12)) else (if q / 16 < 15 then (if q / 16 < 14 then coefBlock13 else coefBlock14) else (if q / 16 < 16 then coefBlock15 else (if q / 16 < 17 then coefBlock16 else coefBlock17))))) else (if q / 16 < 27 then (if q / 16 < 22 then (if q / 16 < 20 then (if q / 16 < 19 then coefBlock18 else coefBlock19) else (if q / 16 < 21 then coefBlock20 else coefBlock21)) else (if q / 16 < 24 then (if q / 16 < 23 then coefBlock22 else coefBlock23) else (if q / 16 < 25 then coefBlock24 else (if q / 16 < 26 then coefBlock25 else coefBlock26)))) else (if q / 16 < 31 then (if q / 16 < 29 then (if q / 16 < 28 then coefBlock27 else coefBlock28) else (if q / 16 < 30 then coefBlock29 else coefBlock30)) else (if q / 16 < 33 then (if q / 16 < 32 then coefBlock31 else coefBlock32) else (if q / 16 < 34 then coefBlock33 else (if q / 16 < 35 then coefBlock34 else coefBlock35))))))) q

def coeff (q s : Nat) : Int := coefRow q s

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem coeff_eq_code (q : Fin 576) (s : Nat) :
    coeff q s = (coefCode q s : Int) - 1208925819614629174706176 := by
  fin_cases q <;> rfl

theorem coef_correct (q : Fin 576) (s : Fin 111) : coeff q s = coefSpec q s := by
  fin_cases q
  · exact coef_block_correct_0 ⟨0, by decide⟩ s
  · exact coef_block_correct_0 ⟨1, by decide⟩ s
  · exact coef_block_correct_0 ⟨2, by decide⟩ s
  · exact coef_block_correct_0 ⟨3, by decide⟩ s
  · exact coef_block_correct_0 ⟨4, by decide⟩ s
  · exact coef_block_correct_0 ⟨5, by decide⟩ s
  · exact coef_block_correct_0 ⟨6, by decide⟩ s
  · exact coef_block_correct_0 ⟨7, by decide⟩ s
  · exact coef_block_correct_0 ⟨8, by decide⟩ s
  · exact coef_block_correct_0 ⟨9, by decide⟩ s
  · exact coef_block_correct_0 ⟨10, by decide⟩ s
  · exact coef_block_correct_0 ⟨11, by decide⟩ s
  · exact coef_block_correct_0 ⟨12, by decide⟩ s
  · exact coef_block_correct_0 ⟨13, by decide⟩ s
  · exact coef_block_correct_0 ⟨14, by decide⟩ s
  · exact coef_block_correct_0 ⟨15, by decide⟩ s
  · exact coef_block_correct_1 ⟨0, by decide⟩ s
  · exact coef_block_correct_1 ⟨1, by decide⟩ s
  · exact coef_block_correct_1 ⟨2, by decide⟩ s
  · exact coef_block_correct_1 ⟨3, by decide⟩ s
  · exact coef_block_correct_1 ⟨4, by decide⟩ s
  · exact coef_block_correct_1 ⟨5, by decide⟩ s
  · exact coef_block_correct_1 ⟨6, by decide⟩ s
  · exact coef_block_correct_1 ⟨7, by decide⟩ s
  · exact coef_block_correct_1 ⟨8, by decide⟩ s
  · exact coef_block_correct_1 ⟨9, by decide⟩ s
  · exact coef_block_correct_1 ⟨10, by decide⟩ s
  · exact coef_block_correct_1 ⟨11, by decide⟩ s
  · exact coef_block_correct_1 ⟨12, by decide⟩ s
  · exact coef_block_correct_1 ⟨13, by decide⟩ s
  · exact coef_block_correct_1 ⟨14, by decide⟩ s
  · exact coef_block_correct_1 ⟨15, by decide⟩ s
  · exact coef_block_correct_2 ⟨0, by decide⟩ s
  · exact coef_block_correct_2 ⟨1, by decide⟩ s
  · exact coef_block_correct_2 ⟨2, by decide⟩ s
  · exact coef_block_correct_2 ⟨3, by decide⟩ s
  · exact coef_block_correct_2 ⟨4, by decide⟩ s
  · exact coef_block_correct_2 ⟨5, by decide⟩ s
  · exact coef_block_correct_2 ⟨6, by decide⟩ s
  · exact coef_block_correct_2 ⟨7, by decide⟩ s
  · exact coef_block_correct_2 ⟨8, by decide⟩ s
  · exact coef_block_correct_2 ⟨9, by decide⟩ s
  · exact coef_block_correct_2 ⟨10, by decide⟩ s
  · exact coef_block_correct_2 ⟨11, by decide⟩ s
  · exact coef_block_correct_2 ⟨12, by decide⟩ s
  · exact coef_block_correct_2 ⟨13, by decide⟩ s
  · exact coef_block_correct_2 ⟨14, by decide⟩ s
  · exact coef_block_correct_2 ⟨15, by decide⟩ s
  · exact coef_block_correct_3 ⟨0, by decide⟩ s
  · exact coef_block_correct_3 ⟨1, by decide⟩ s
  · exact coef_block_correct_3 ⟨2, by decide⟩ s
  · exact coef_block_correct_3 ⟨3, by decide⟩ s
  · exact coef_block_correct_3 ⟨4, by decide⟩ s
  · exact coef_block_correct_3 ⟨5, by decide⟩ s
  · exact coef_block_correct_3 ⟨6, by decide⟩ s
  · exact coef_block_correct_3 ⟨7, by decide⟩ s
  · exact coef_block_correct_3 ⟨8, by decide⟩ s
  · exact coef_block_correct_3 ⟨9, by decide⟩ s
  · exact coef_block_correct_3 ⟨10, by decide⟩ s
  · exact coef_block_correct_3 ⟨11, by decide⟩ s
  · exact coef_block_correct_3 ⟨12, by decide⟩ s
  · exact coef_block_correct_3 ⟨13, by decide⟩ s
  · exact coef_block_correct_3 ⟨14, by decide⟩ s
  · exact coef_block_correct_3 ⟨15, by decide⟩ s
  · exact coef_block_correct_4 ⟨0, by decide⟩ s
  · exact coef_block_correct_4 ⟨1, by decide⟩ s
  · exact coef_block_correct_4 ⟨2, by decide⟩ s
  · exact coef_block_correct_4 ⟨3, by decide⟩ s
  · exact coef_block_correct_4 ⟨4, by decide⟩ s
  · exact coef_block_correct_4 ⟨5, by decide⟩ s
  · exact coef_block_correct_4 ⟨6, by decide⟩ s
  · exact coef_block_correct_4 ⟨7, by decide⟩ s
  · exact coef_block_correct_4 ⟨8, by decide⟩ s
  · exact coef_block_correct_4 ⟨9, by decide⟩ s
  · exact coef_block_correct_4 ⟨10, by decide⟩ s
  · exact coef_block_correct_4 ⟨11, by decide⟩ s
  · exact coef_block_correct_4 ⟨12, by decide⟩ s
  · exact coef_block_correct_4 ⟨13, by decide⟩ s
  · exact coef_block_correct_4 ⟨14, by decide⟩ s
  · exact coef_block_correct_4 ⟨15, by decide⟩ s
  · exact coef_block_correct_5 ⟨0, by decide⟩ s
  · exact coef_block_correct_5 ⟨1, by decide⟩ s
  · exact coef_block_correct_5 ⟨2, by decide⟩ s
  · exact coef_block_correct_5 ⟨3, by decide⟩ s
  · exact coef_block_correct_5 ⟨4, by decide⟩ s
  · exact coef_block_correct_5 ⟨5, by decide⟩ s
  · exact coef_block_correct_5 ⟨6, by decide⟩ s
  · exact coef_block_correct_5 ⟨7, by decide⟩ s
  · exact coef_block_correct_5 ⟨8, by decide⟩ s
  · exact coef_block_correct_5 ⟨9, by decide⟩ s
  · exact coef_block_correct_5 ⟨10, by decide⟩ s
  · exact coef_block_correct_5 ⟨11, by decide⟩ s
  · exact coef_block_correct_5 ⟨12, by decide⟩ s
  · exact coef_block_correct_5 ⟨13, by decide⟩ s
  · exact coef_block_correct_5 ⟨14, by decide⟩ s
  · exact coef_block_correct_5 ⟨15, by decide⟩ s
  · exact coef_block_correct_6 ⟨0, by decide⟩ s
  · exact coef_block_correct_6 ⟨1, by decide⟩ s
  · exact coef_block_correct_6 ⟨2, by decide⟩ s
  · exact coef_block_correct_6 ⟨3, by decide⟩ s
  · exact coef_block_correct_6 ⟨4, by decide⟩ s
  · exact coef_block_correct_6 ⟨5, by decide⟩ s
  · exact coef_block_correct_6 ⟨6, by decide⟩ s
  · exact coef_block_correct_6 ⟨7, by decide⟩ s
  · exact coef_block_correct_6 ⟨8, by decide⟩ s
  · exact coef_block_correct_6 ⟨9, by decide⟩ s
  · exact coef_block_correct_6 ⟨10, by decide⟩ s
  · exact coef_block_correct_6 ⟨11, by decide⟩ s
  · exact coef_block_correct_6 ⟨12, by decide⟩ s
  · exact coef_block_correct_6 ⟨13, by decide⟩ s
  · exact coef_block_correct_6 ⟨14, by decide⟩ s
  · exact coef_block_correct_6 ⟨15, by decide⟩ s
  · exact coef_block_correct_7 ⟨0, by decide⟩ s
  · exact coef_block_correct_7 ⟨1, by decide⟩ s
  · exact coef_block_correct_7 ⟨2, by decide⟩ s
  · exact coef_block_correct_7 ⟨3, by decide⟩ s
  · exact coef_block_correct_7 ⟨4, by decide⟩ s
  · exact coef_block_correct_7 ⟨5, by decide⟩ s
  · exact coef_block_correct_7 ⟨6, by decide⟩ s
  · exact coef_block_correct_7 ⟨7, by decide⟩ s
  · exact coef_block_correct_7 ⟨8, by decide⟩ s
  · exact coef_block_correct_7 ⟨9, by decide⟩ s
  · exact coef_block_correct_7 ⟨10, by decide⟩ s
  · exact coef_block_correct_7 ⟨11, by decide⟩ s
  · exact coef_block_correct_7 ⟨12, by decide⟩ s
  · exact coef_block_correct_7 ⟨13, by decide⟩ s
  · exact coef_block_correct_7 ⟨14, by decide⟩ s
  · exact coef_block_correct_7 ⟨15, by decide⟩ s
  · exact coef_block_correct_8 ⟨0, by decide⟩ s
  · exact coef_block_correct_8 ⟨1, by decide⟩ s
  · exact coef_block_correct_8 ⟨2, by decide⟩ s
  · exact coef_block_correct_8 ⟨3, by decide⟩ s
  · exact coef_block_correct_8 ⟨4, by decide⟩ s
  · exact coef_block_correct_8 ⟨5, by decide⟩ s
  · exact coef_block_correct_8 ⟨6, by decide⟩ s
  · exact coef_block_correct_8 ⟨7, by decide⟩ s
  · exact coef_block_correct_8 ⟨8, by decide⟩ s
  · exact coef_block_correct_8 ⟨9, by decide⟩ s
  · exact coef_block_correct_8 ⟨10, by decide⟩ s
  · exact coef_block_correct_8 ⟨11, by decide⟩ s
  · exact coef_block_correct_8 ⟨12, by decide⟩ s
  · exact coef_block_correct_8 ⟨13, by decide⟩ s
  · exact coef_block_correct_8 ⟨14, by decide⟩ s
  · exact coef_block_correct_8 ⟨15, by decide⟩ s
  · exact coef_block_correct_9 ⟨0, by decide⟩ s
  · exact coef_block_correct_9 ⟨1, by decide⟩ s
  · exact coef_block_correct_9 ⟨2, by decide⟩ s
  · exact coef_block_correct_9 ⟨3, by decide⟩ s
  · exact coef_block_correct_9 ⟨4, by decide⟩ s
  · exact coef_block_correct_9 ⟨5, by decide⟩ s
  · exact coef_block_correct_9 ⟨6, by decide⟩ s
  · exact coef_block_correct_9 ⟨7, by decide⟩ s
  · exact coef_block_correct_9 ⟨8, by decide⟩ s
  · exact coef_block_correct_9 ⟨9, by decide⟩ s
  · exact coef_block_correct_9 ⟨10, by decide⟩ s
  · exact coef_block_correct_9 ⟨11, by decide⟩ s
  · exact coef_block_correct_9 ⟨12, by decide⟩ s
  · exact coef_block_correct_9 ⟨13, by decide⟩ s
  · exact coef_block_correct_9 ⟨14, by decide⟩ s
  · exact coef_block_correct_9 ⟨15, by decide⟩ s
  · exact coef_block_correct_10 ⟨0, by decide⟩ s
  · exact coef_block_correct_10 ⟨1, by decide⟩ s
  · exact coef_block_correct_10 ⟨2, by decide⟩ s
  · exact coef_block_correct_10 ⟨3, by decide⟩ s
  · exact coef_block_correct_10 ⟨4, by decide⟩ s
  · exact coef_block_correct_10 ⟨5, by decide⟩ s
  · exact coef_block_correct_10 ⟨6, by decide⟩ s
  · exact coef_block_correct_10 ⟨7, by decide⟩ s
  · exact coef_block_correct_10 ⟨8, by decide⟩ s
  · exact coef_block_correct_10 ⟨9, by decide⟩ s
  · exact coef_block_correct_10 ⟨10, by decide⟩ s
  · exact coef_block_correct_10 ⟨11, by decide⟩ s
  · exact coef_block_correct_10 ⟨12, by decide⟩ s
  · exact coef_block_correct_10 ⟨13, by decide⟩ s
  · exact coef_block_correct_10 ⟨14, by decide⟩ s
  · exact coef_block_correct_10 ⟨15, by decide⟩ s
  · exact coef_block_correct_11 ⟨0, by decide⟩ s
  · exact coef_block_correct_11 ⟨1, by decide⟩ s
  · exact coef_block_correct_11 ⟨2, by decide⟩ s
  · exact coef_block_correct_11 ⟨3, by decide⟩ s
  · exact coef_block_correct_11 ⟨4, by decide⟩ s
  · exact coef_block_correct_11 ⟨5, by decide⟩ s
  · exact coef_block_correct_11 ⟨6, by decide⟩ s
  · exact coef_block_correct_11 ⟨7, by decide⟩ s
  · exact coef_block_correct_11 ⟨8, by decide⟩ s
  · exact coef_block_correct_11 ⟨9, by decide⟩ s
  · exact coef_block_correct_11 ⟨10, by decide⟩ s
  · exact coef_block_correct_11 ⟨11, by decide⟩ s
  · exact coef_block_correct_11 ⟨12, by decide⟩ s
  · exact coef_block_correct_11 ⟨13, by decide⟩ s
  · exact coef_block_correct_11 ⟨14, by decide⟩ s
  · exact coef_block_correct_11 ⟨15, by decide⟩ s
  · exact coef_block_correct_12 ⟨0, by decide⟩ s
  · exact coef_block_correct_12 ⟨1, by decide⟩ s
  · exact coef_block_correct_12 ⟨2, by decide⟩ s
  · exact coef_block_correct_12 ⟨3, by decide⟩ s
  · exact coef_block_correct_12 ⟨4, by decide⟩ s
  · exact coef_block_correct_12 ⟨5, by decide⟩ s
  · exact coef_block_correct_12 ⟨6, by decide⟩ s
  · exact coef_block_correct_12 ⟨7, by decide⟩ s
  · exact coef_block_correct_12 ⟨8, by decide⟩ s
  · exact coef_block_correct_12 ⟨9, by decide⟩ s
  · exact coef_block_correct_12 ⟨10, by decide⟩ s
  · exact coef_block_correct_12 ⟨11, by decide⟩ s
  · exact coef_block_correct_12 ⟨12, by decide⟩ s
  · exact coef_block_correct_12 ⟨13, by decide⟩ s
  · exact coef_block_correct_12 ⟨14, by decide⟩ s
  · exact coef_block_correct_12 ⟨15, by decide⟩ s
  · exact coef_block_correct_13 ⟨0, by decide⟩ s
  · exact coef_block_correct_13 ⟨1, by decide⟩ s
  · exact coef_block_correct_13 ⟨2, by decide⟩ s
  · exact coef_block_correct_13 ⟨3, by decide⟩ s
  · exact coef_block_correct_13 ⟨4, by decide⟩ s
  · exact coef_block_correct_13 ⟨5, by decide⟩ s
  · exact coef_block_correct_13 ⟨6, by decide⟩ s
  · exact coef_block_correct_13 ⟨7, by decide⟩ s
  · exact coef_block_correct_13 ⟨8, by decide⟩ s
  · exact coef_block_correct_13 ⟨9, by decide⟩ s
  · exact coef_block_correct_13 ⟨10, by decide⟩ s
  · exact coef_block_correct_13 ⟨11, by decide⟩ s
  · exact coef_block_correct_13 ⟨12, by decide⟩ s
  · exact coef_block_correct_13 ⟨13, by decide⟩ s
  · exact coef_block_correct_13 ⟨14, by decide⟩ s
  · exact coef_block_correct_13 ⟨15, by decide⟩ s
  · exact coef_block_correct_14 ⟨0, by decide⟩ s
  · exact coef_block_correct_14 ⟨1, by decide⟩ s
  · exact coef_block_correct_14 ⟨2, by decide⟩ s
  · exact coef_block_correct_14 ⟨3, by decide⟩ s
  · exact coef_block_correct_14 ⟨4, by decide⟩ s
  · exact coef_block_correct_14 ⟨5, by decide⟩ s
  · exact coef_block_correct_14 ⟨6, by decide⟩ s
  · exact coef_block_correct_14 ⟨7, by decide⟩ s
  · exact coef_block_correct_14 ⟨8, by decide⟩ s
  · exact coef_block_correct_14 ⟨9, by decide⟩ s
  · exact coef_block_correct_14 ⟨10, by decide⟩ s
  · exact coef_block_correct_14 ⟨11, by decide⟩ s
  · exact coef_block_correct_14 ⟨12, by decide⟩ s
  · exact coef_block_correct_14 ⟨13, by decide⟩ s
  · exact coef_block_correct_14 ⟨14, by decide⟩ s
  · exact coef_block_correct_14 ⟨15, by decide⟩ s
  · exact coef_block_correct_15 ⟨0, by decide⟩ s
  · exact coef_block_correct_15 ⟨1, by decide⟩ s
  · exact coef_block_correct_15 ⟨2, by decide⟩ s
  · exact coef_block_correct_15 ⟨3, by decide⟩ s
  · exact coef_block_correct_15 ⟨4, by decide⟩ s
  · exact coef_block_correct_15 ⟨5, by decide⟩ s
  · exact coef_block_correct_15 ⟨6, by decide⟩ s
  · exact coef_block_correct_15 ⟨7, by decide⟩ s
  · exact coef_block_correct_15 ⟨8, by decide⟩ s
  · exact coef_block_correct_15 ⟨9, by decide⟩ s
  · exact coef_block_correct_15 ⟨10, by decide⟩ s
  · exact coef_block_correct_15 ⟨11, by decide⟩ s
  · exact coef_block_correct_15 ⟨12, by decide⟩ s
  · exact coef_block_correct_15 ⟨13, by decide⟩ s
  · exact coef_block_correct_15 ⟨14, by decide⟩ s
  · exact coef_block_correct_15 ⟨15, by decide⟩ s
  · exact coef_block_correct_16 ⟨0, by decide⟩ s
  · exact coef_block_correct_16 ⟨1, by decide⟩ s
  · exact coef_block_correct_16 ⟨2, by decide⟩ s
  · exact coef_block_correct_16 ⟨3, by decide⟩ s
  · exact coef_block_correct_16 ⟨4, by decide⟩ s
  · exact coef_block_correct_16 ⟨5, by decide⟩ s
  · exact coef_block_correct_16 ⟨6, by decide⟩ s
  · exact coef_block_correct_16 ⟨7, by decide⟩ s
  · exact coef_block_correct_16 ⟨8, by decide⟩ s
  · exact coef_block_correct_16 ⟨9, by decide⟩ s
  · exact coef_block_correct_16 ⟨10, by decide⟩ s
  · exact coef_block_correct_16 ⟨11, by decide⟩ s
  · exact coef_block_correct_16 ⟨12, by decide⟩ s
  · exact coef_block_correct_16 ⟨13, by decide⟩ s
  · exact coef_block_correct_16 ⟨14, by decide⟩ s
  · exact coef_block_correct_16 ⟨15, by decide⟩ s
  · exact coef_block_correct_17 ⟨0, by decide⟩ s
  · exact coef_block_correct_17 ⟨1, by decide⟩ s
  · exact coef_block_correct_17 ⟨2, by decide⟩ s
  · exact coef_block_correct_17 ⟨3, by decide⟩ s
  · exact coef_block_correct_17 ⟨4, by decide⟩ s
  · exact coef_block_correct_17 ⟨5, by decide⟩ s
  · exact coef_block_correct_17 ⟨6, by decide⟩ s
  · exact coef_block_correct_17 ⟨7, by decide⟩ s
  · exact coef_block_correct_17 ⟨8, by decide⟩ s
  · exact coef_block_correct_17 ⟨9, by decide⟩ s
  · exact coef_block_correct_17 ⟨10, by decide⟩ s
  · exact coef_block_correct_17 ⟨11, by decide⟩ s
  · exact coef_block_correct_17 ⟨12, by decide⟩ s
  · exact coef_block_correct_17 ⟨13, by decide⟩ s
  · exact coef_block_correct_17 ⟨14, by decide⟩ s
  · exact coef_block_correct_17 ⟨15, by decide⟩ s
  · exact coef_block_correct_18 ⟨0, by decide⟩ s
  · exact coef_block_correct_18 ⟨1, by decide⟩ s
  · exact coef_block_correct_18 ⟨2, by decide⟩ s
  · exact coef_block_correct_18 ⟨3, by decide⟩ s
  · exact coef_block_correct_18 ⟨4, by decide⟩ s
  · exact coef_block_correct_18 ⟨5, by decide⟩ s
  · exact coef_block_correct_18 ⟨6, by decide⟩ s
  · exact coef_block_correct_18 ⟨7, by decide⟩ s
  · exact coef_block_correct_18 ⟨8, by decide⟩ s
  · exact coef_block_correct_18 ⟨9, by decide⟩ s
  · exact coef_block_correct_18 ⟨10, by decide⟩ s
  · exact coef_block_correct_18 ⟨11, by decide⟩ s
  · exact coef_block_correct_18 ⟨12, by decide⟩ s
  · exact coef_block_correct_18 ⟨13, by decide⟩ s
  · exact coef_block_correct_18 ⟨14, by decide⟩ s
  · exact coef_block_correct_18 ⟨15, by decide⟩ s
  · exact coef_block_correct_19 ⟨0, by decide⟩ s
  · exact coef_block_correct_19 ⟨1, by decide⟩ s
  · exact coef_block_correct_19 ⟨2, by decide⟩ s
  · exact coef_block_correct_19 ⟨3, by decide⟩ s
  · exact coef_block_correct_19 ⟨4, by decide⟩ s
  · exact coef_block_correct_19 ⟨5, by decide⟩ s
  · exact coef_block_correct_19 ⟨6, by decide⟩ s
  · exact coef_block_correct_19 ⟨7, by decide⟩ s
  · exact coef_block_correct_19 ⟨8, by decide⟩ s
  · exact coef_block_correct_19 ⟨9, by decide⟩ s
  · exact coef_block_correct_19 ⟨10, by decide⟩ s
  · exact coef_block_correct_19 ⟨11, by decide⟩ s
  · exact coef_block_correct_19 ⟨12, by decide⟩ s
  · exact coef_block_correct_19 ⟨13, by decide⟩ s
  · exact coef_block_correct_19 ⟨14, by decide⟩ s
  · exact coef_block_correct_19 ⟨15, by decide⟩ s
  · exact coef_block_correct_20 ⟨0, by decide⟩ s
  · exact coef_block_correct_20 ⟨1, by decide⟩ s
  · exact coef_block_correct_20 ⟨2, by decide⟩ s
  · exact coef_block_correct_20 ⟨3, by decide⟩ s
  · exact coef_block_correct_20 ⟨4, by decide⟩ s
  · exact coef_block_correct_20 ⟨5, by decide⟩ s
  · exact coef_block_correct_20 ⟨6, by decide⟩ s
  · exact coef_block_correct_20 ⟨7, by decide⟩ s
  · exact coef_block_correct_20 ⟨8, by decide⟩ s
  · exact coef_block_correct_20 ⟨9, by decide⟩ s
  · exact coef_block_correct_20 ⟨10, by decide⟩ s
  · exact coef_block_correct_20 ⟨11, by decide⟩ s
  · exact coef_block_correct_20 ⟨12, by decide⟩ s
  · exact coef_block_correct_20 ⟨13, by decide⟩ s
  · exact coef_block_correct_20 ⟨14, by decide⟩ s
  · exact coef_block_correct_20 ⟨15, by decide⟩ s
  · exact coef_block_correct_21 ⟨0, by decide⟩ s
  · exact coef_block_correct_21 ⟨1, by decide⟩ s
  · exact coef_block_correct_21 ⟨2, by decide⟩ s
  · exact coef_block_correct_21 ⟨3, by decide⟩ s
  · exact coef_block_correct_21 ⟨4, by decide⟩ s
  · exact coef_block_correct_21 ⟨5, by decide⟩ s
  · exact coef_block_correct_21 ⟨6, by decide⟩ s
  · exact coef_block_correct_21 ⟨7, by decide⟩ s
  · exact coef_block_correct_21 ⟨8, by decide⟩ s
  · exact coef_block_correct_21 ⟨9, by decide⟩ s
  · exact coef_block_correct_21 ⟨10, by decide⟩ s
  · exact coef_block_correct_21 ⟨11, by decide⟩ s
  · exact coef_block_correct_21 ⟨12, by decide⟩ s
  · exact coef_block_correct_21 ⟨13, by decide⟩ s
  · exact coef_block_correct_21 ⟨14, by decide⟩ s
  · exact coef_block_correct_21 ⟨15, by decide⟩ s
  · exact coef_block_correct_22 ⟨0, by decide⟩ s
  · exact coef_block_correct_22 ⟨1, by decide⟩ s
  · exact coef_block_correct_22 ⟨2, by decide⟩ s
  · exact coef_block_correct_22 ⟨3, by decide⟩ s
  · exact coef_block_correct_22 ⟨4, by decide⟩ s
  · exact coef_block_correct_22 ⟨5, by decide⟩ s
  · exact coef_block_correct_22 ⟨6, by decide⟩ s
  · exact coef_block_correct_22 ⟨7, by decide⟩ s
  · exact coef_block_correct_22 ⟨8, by decide⟩ s
  · exact coef_block_correct_22 ⟨9, by decide⟩ s
  · exact coef_block_correct_22 ⟨10, by decide⟩ s
  · exact coef_block_correct_22 ⟨11, by decide⟩ s
  · exact coef_block_correct_22 ⟨12, by decide⟩ s
  · exact coef_block_correct_22 ⟨13, by decide⟩ s
  · exact coef_block_correct_22 ⟨14, by decide⟩ s
  · exact coef_block_correct_22 ⟨15, by decide⟩ s
  · exact coef_block_correct_23 ⟨0, by decide⟩ s
  · exact coef_block_correct_23 ⟨1, by decide⟩ s
  · exact coef_block_correct_23 ⟨2, by decide⟩ s
  · exact coef_block_correct_23 ⟨3, by decide⟩ s
  · exact coef_block_correct_23 ⟨4, by decide⟩ s
  · exact coef_block_correct_23 ⟨5, by decide⟩ s
  · exact coef_block_correct_23 ⟨6, by decide⟩ s
  · exact coef_block_correct_23 ⟨7, by decide⟩ s
  · exact coef_block_correct_23 ⟨8, by decide⟩ s
  · exact coef_block_correct_23 ⟨9, by decide⟩ s
  · exact coef_block_correct_23 ⟨10, by decide⟩ s
  · exact coef_block_correct_23 ⟨11, by decide⟩ s
  · exact coef_block_correct_23 ⟨12, by decide⟩ s
  · exact coef_block_correct_23 ⟨13, by decide⟩ s
  · exact coef_block_correct_23 ⟨14, by decide⟩ s
  · exact coef_block_correct_23 ⟨15, by decide⟩ s
  · exact coef_block_correct_24 ⟨0, by decide⟩ s
  · exact coef_block_correct_24 ⟨1, by decide⟩ s
  · exact coef_block_correct_24 ⟨2, by decide⟩ s
  · exact coef_block_correct_24 ⟨3, by decide⟩ s
  · exact coef_block_correct_24 ⟨4, by decide⟩ s
  · exact coef_block_correct_24 ⟨5, by decide⟩ s
  · exact coef_block_correct_24 ⟨6, by decide⟩ s
  · exact coef_block_correct_24 ⟨7, by decide⟩ s
  · exact coef_block_correct_24 ⟨8, by decide⟩ s
  · exact coef_block_correct_24 ⟨9, by decide⟩ s
  · exact coef_block_correct_24 ⟨10, by decide⟩ s
  · exact coef_block_correct_24 ⟨11, by decide⟩ s
  · exact coef_block_correct_24 ⟨12, by decide⟩ s
  · exact coef_block_correct_24 ⟨13, by decide⟩ s
  · exact coef_block_correct_24 ⟨14, by decide⟩ s
  · exact coef_block_correct_24 ⟨15, by decide⟩ s
  · exact coef_block_correct_25 ⟨0, by decide⟩ s
  · exact coef_block_correct_25 ⟨1, by decide⟩ s
  · exact coef_block_correct_25 ⟨2, by decide⟩ s
  · exact coef_block_correct_25 ⟨3, by decide⟩ s
  · exact coef_block_correct_25 ⟨4, by decide⟩ s
  · exact coef_block_correct_25 ⟨5, by decide⟩ s
  · exact coef_block_correct_25 ⟨6, by decide⟩ s
  · exact coef_block_correct_25 ⟨7, by decide⟩ s
  · exact coef_block_correct_25 ⟨8, by decide⟩ s
  · exact coef_block_correct_25 ⟨9, by decide⟩ s
  · exact coef_block_correct_25 ⟨10, by decide⟩ s
  · exact coef_block_correct_25 ⟨11, by decide⟩ s
  · exact coef_block_correct_25 ⟨12, by decide⟩ s
  · exact coef_block_correct_25 ⟨13, by decide⟩ s
  · exact coef_block_correct_25 ⟨14, by decide⟩ s
  · exact coef_block_correct_25 ⟨15, by decide⟩ s
  · exact coef_block_correct_26 ⟨0, by decide⟩ s
  · exact coef_block_correct_26 ⟨1, by decide⟩ s
  · exact coef_block_correct_26 ⟨2, by decide⟩ s
  · exact coef_block_correct_26 ⟨3, by decide⟩ s
  · exact coef_block_correct_26 ⟨4, by decide⟩ s
  · exact coef_block_correct_26 ⟨5, by decide⟩ s
  · exact coef_block_correct_26 ⟨6, by decide⟩ s
  · exact coef_block_correct_26 ⟨7, by decide⟩ s
  · exact coef_block_correct_26 ⟨8, by decide⟩ s
  · exact coef_block_correct_26 ⟨9, by decide⟩ s
  · exact coef_block_correct_26 ⟨10, by decide⟩ s
  · exact coef_block_correct_26 ⟨11, by decide⟩ s
  · exact coef_block_correct_26 ⟨12, by decide⟩ s
  · exact coef_block_correct_26 ⟨13, by decide⟩ s
  · exact coef_block_correct_26 ⟨14, by decide⟩ s
  · exact coef_block_correct_26 ⟨15, by decide⟩ s
  · exact coef_block_correct_27 ⟨0, by decide⟩ s
  · exact coef_block_correct_27 ⟨1, by decide⟩ s
  · exact coef_block_correct_27 ⟨2, by decide⟩ s
  · exact coef_block_correct_27 ⟨3, by decide⟩ s
  · exact coef_block_correct_27 ⟨4, by decide⟩ s
  · exact coef_block_correct_27 ⟨5, by decide⟩ s
  · exact coef_block_correct_27 ⟨6, by decide⟩ s
  · exact coef_block_correct_27 ⟨7, by decide⟩ s
  · exact coef_block_correct_27 ⟨8, by decide⟩ s
  · exact coef_block_correct_27 ⟨9, by decide⟩ s
  · exact coef_block_correct_27 ⟨10, by decide⟩ s
  · exact coef_block_correct_27 ⟨11, by decide⟩ s
  · exact coef_block_correct_27 ⟨12, by decide⟩ s
  · exact coef_block_correct_27 ⟨13, by decide⟩ s
  · exact coef_block_correct_27 ⟨14, by decide⟩ s
  · exact coef_block_correct_27 ⟨15, by decide⟩ s
  · exact coef_block_correct_28 ⟨0, by decide⟩ s
  · exact coef_block_correct_28 ⟨1, by decide⟩ s
  · exact coef_block_correct_28 ⟨2, by decide⟩ s
  · exact coef_block_correct_28 ⟨3, by decide⟩ s
  · exact coef_block_correct_28 ⟨4, by decide⟩ s
  · exact coef_block_correct_28 ⟨5, by decide⟩ s
  · exact coef_block_correct_28 ⟨6, by decide⟩ s
  · exact coef_block_correct_28 ⟨7, by decide⟩ s
  · exact coef_block_correct_28 ⟨8, by decide⟩ s
  · exact coef_block_correct_28 ⟨9, by decide⟩ s
  · exact coef_block_correct_28 ⟨10, by decide⟩ s
  · exact coef_block_correct_28 ⟨11, by decide⟩ s
  · exact coef_block_correct_28 ⟨12, by decide⟩ s
  · exact coef_block_correct_28 ⟨13, by decide⟩ s
  · exact coef_block_correct_28 ⟨14, by decide⟩ s
  · exact coef_block_correct_28 ⟨15, by decide⟩ s
  · exact coef_block_correct_29 ⟨0, by decide⟩ s
  · exact coef_block_correct_29 ⟨1, by decide⟩ s
  · exact coef_block_correct_29 ⟨2, by decide⟩ s
  · exact coef_block_correct_29 ⟨3, by decide⟩ s
  · exact coef_block_correct_29 ⟨4, by decide⟩ s
  · exact coef_block_correct_29 ⟨5, by decide⟩ s
  · exact coef_block_correct_29 ⟨6, by decide⟩ s
  · exact coef_block_correct_29 ⟨7, by decide⟩ s
  · exact coef_block_correct_29 ⟨8, by decide⟩ s
  · exact coef_block_correct_29 ⟨9, by decide⟩ s
  · exact coef_block_correct_29 ⟨10, by decide⟩ s
  · exact coef_block_correct_29 ⟨11, by decide⟩ s
  · exact coef_block_correct_29 ⟨12, by decide⟩ s
  · exact coef_block_correct_29 ⟨13, by decide⟩ s
  · exact coef_block_correct_29 ⟨14, by decide⟩ s
  · exact coef_block_correct_29 ⟨15, by decide⟩ s
  · exact coef_block_correct_30 ⟨0, by decide⟩ s
  · exact coef_block_correct_30 ⟨1, by decide⟩ s
  · exact coef_block_correct_30 ⟨2, by decide⟩ s
  · exact coef_block_correct_30 ⟨3, by decide⟩ s
  · exact coef_block_correct_30 ⟨4, by decide⟩ s
  · exact coef_block_correct_30 ⟨5, by decide⟩ s
  · exact coef_block_correct_30 ⟨6, by decide⟩ s
  · exact coef_block_correct_30 ⟨7, by decide⟩ s
  · exact coef_block_correct_30 ⟨8, by decide⟩ s
  · exact coef_block_correct_30 ⟨9, by decide⟩ s
  · exact coef_block_correct_30 ⟨10, by decide⟩ s
  · exact coef_block_correct_30 ⟨11, by decide⟩ s
  · exact coef_block_correct_30 ⟨12, by decide⟩ s
  · exact coef_block_correct_30 ⟨13, by decide⟩ s
  · exact coef_block_correct_30 ⟨14, by decide⟩ s
  · exact coef_block_correct_30 ⟨15, by decide⟩ s
  · exact coef_block_correct_31 ⟨0, by decide⟩ s
  · exact coef_block_correct_31 ⟨1, by decide⟩ s
  · exact coef_block_correct_31 ⟨2, by decide⟩ s
  · exact coef_block_correct_31 ⟨3, by decide⟩ s
  · exact coef_block_correct_31 ⟨4, by decide⟩ s
  · exact coef_block_correct_31 ⟨5, by decide⟩ s
  · exact coef_block_correct_31 ⟨6, by decide⟩ s
  · exact coef_block_correct_31 ⟨7, by decide⟩ s
  · exact coef_block_correct_31 ⟨8, by decide⟩ s
  · exact coef_block_correct_31 ⟨9, by decide⟩ s
  · exact coef_block_correct_31 ⟨10, by decide⟩ s
  · exact coef_block_correct_31 ⟨11, by decide⟩ s
  · exact coef_block_correct_31 ⟨12, by decide⟩ s
  · exact coef_block_correct_31 ⟨13, by decide⟩ s
  · exact coef_block_correct_31 ⟨14, by decide⟩ s
  · exact coef_block_correct_31 ⟨15, by decide⟩ s
  · exact coef_block_correct_32 ⟨0, by decide⟩ s
  · exact coef_block_correct_32 ⟨1, by decide⟩ s
  · exact coef_block_correct_32 ⟨2, by decide⟩ s
  · exact coef_block_correct_32 ⟨3, by decide⟩ s
  · exact coef_block_correct_32 ⟨4, by decide⟩ s
  · exact coef_block_correct_32 ⟨5, by decide⟩ s
  · exact coef_block_correct_32 ⟨6, by decide⟩ s
  · exact coef_block_correct_32 ⟨7, by decide⟩ s
  · exact coef_block_correct_32 ⟨8, by decide⟩ s
  · exact coef_block_correct_32 ⟨9, by decide⟩ s
  · exact coef_block_correct_32 ⟨10, by decide⟩ s
  · exact coef_block_correct_32 ⟨11, by decide⟩ s
  · exact coef_block_correct_32 ⟨12, by decide⟩ s
  · exact coef_block_correct_32 ⟨13, by decide⟩ s
  · exact coef_block_correct_32 ⟨14, by decide⟩ s
  · exact coef_block_correct_32 ⟨15, by decide⟩ s
  · exact coef_block_correct_33 ⟨0, by decide⟩ s
  · exact coef_block_correct_33 ⟨1, by decide⟩ s
  · exact coef_block_correct_33 ⟨2, by decide⟩ s
  · exact coef_block_correct_33 ⟨3, by decide⟩ s
  · exact coef_block_correct_33 ⟨4, by decide⟩ s
  · exact coef_block_correct_33 ⟨5, by decide⟩ s
  · exact coef_block_correct_33 ⟨6, by decide⟩ s
  · exact coef_block_correct_33 ⟨7, by decide⟩ s
  · exact coef_block_correct_33 ⟨8, by decide⟩ s
  · exact coef_block_correct_33 ⟨9, by decide⟩ s
  · exact coef_block_correct_33 ⟨10, by decide⟩ s
  · exact coef_block_correct_33 ⟨11, by decide⟩ s
  · exact coef_block_correct_33 ⟨12, by decide⟩ s
  · exact coef_block_correct_33 ⟨13, by decide⟩ s
  · exact coef_block_correct_33 ⟨14, by decide⟩ s
  · exact coef_block_correct_33 ⟨15, by decide⟩ s
  · exact coef_block_correct_34 ⟨0, by decide⟩ s
  · exact coef_block_correct_34 ⟨1, by decide⟩ s
  · exact coef_block_correct_34 ⟨2, by decide⟩ s
  · exact coef_block_correct_34 ⟨3, by decide⟩ s
  · exact coef_block_correct_34 ⟨4, by decide⟩ s
  · exact coef_block_correct_34 ⟨5, by decide⟩ s
  · exact coef_block_correct_34 ⟨6, by decide⟩ s
  · exact coef_block_correct_34 ⟨7, by decide⟩ s
  · exact coef_block_correct_34 ⟨8, by decide⟩ s
  · exact coef_block_correct_34 ⟨9, by decide⟩ s
  · exact coef_block_correct_34 ⟨10, by decide⟩ s
  · exact coef_block_correct_34 ⟨11, by decide⟩ s
  · exact coef_block_correct_34 ⟨12, by decide⟩ s
  · exact coef_block_correct_34 ⟨13, by decide⟩ s
  · exact coef_block_correct_34 ⟨14, by decide⟩ s
  · exact coef_block_correct_34 ⟨15, by decide⟩ s
  · exact coef_block_correct_35 ⟨0, by decide⟩ s
  · exact coef_block_correct_35 ⟨1, by decide⟩ s
  · exact coef_block_correct_35 ⟨2, by decide⟩ s
  · exact coef_block_correct_35 ⟨3, by decide⟩ s
  · exact coef_block_correct_35 ⟨4, by decide⟩ s
  · exact coef_block_correct_35 ⟨5, by decide⟩ s
  · exact coef_block_correct_35 ⟨6, by decide⟩ s
  · exact coef_block_correct_35 ⟨7, by decide⟩ s
  · exact coef_block_correct_35 ⟨8, by decide⟩ s
  · exact coef_block_correct_35 ⟨9, by decide⟩ s
  · exact coef_block_correct_35 ⟨10, by decide⟩ s
  · exact coef_block_correct_35 ⟨11, by decide⟩ s
  · exact coef_block_correct_35 ⟨12, by decide⟩ s
  · exact coef_block_correct_35 ⟨13, by decide⟩ s
  · exact coef_block_correct_35 ⟨14, by decide⟩ s
  · exact coef_block_correct_35 ⟨15, by decide⟩ s

end MaxrankRdzAsymptotics.Cert889
