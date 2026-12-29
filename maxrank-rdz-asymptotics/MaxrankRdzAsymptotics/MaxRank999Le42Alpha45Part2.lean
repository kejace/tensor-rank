module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_728_0 : alphaPart 728 0 = 6174112185624469668556930 := by decide +kernel
theorem alpha_part_728_1 : alphaPart 728 1 = 9153075876691215672033560 := by decide +kernel
theorem alpha_part_728_2 : alphaPart 728 2 = 4875635182608427235723239 := by decide +kernel
theorem alpha_part_728_3 : alphaPart 728 3 = 5556349849055712753472234 := by decide +kernel
theorem alpha_part_728_4 : alphaPart 728 4 = 6954947439298562715351010 := by decide +kernel
theorem alpha_part_728_5 : alphaPart 728 5 = 7047838393793657731956134 := by decide +kernel
theorem alpha_part_728_6 : alphaPart 728 6 = 6936075947622111289751145 := by decide +kernel
theorem alpha_part_728_7 : alphaPart 728 7 = 7651645566687009722436873 := by decide +kernel
theorem alpha_part_728_8 : alphaPart 728 8 = 6006614701253714590330220 := by decide +kernel
theorem alpha_part_728_9 : alphaPart 728 9 = 5478152250589617924727484 := by decide +kernel
theorem alpha_part_728_10 : alphaPart 728 10 = 7288867487655243143342550 := by decide +kernel
theorem alpha_part_728_11 : alphaPart 728 11 = 5752958506612346342762380 := by decide +kernel
theorem alpha_part_728_12 : alphaPart 728 12 = 4847518276767349097663386 := by decide +kernel
theorem alpha_part_728_13 : alphaPart 728 13 = 6926286837272015630261010 := by decide +kernel
theorem alpha_part_728_14 : alphaPart 728 14 = 7200754872729205256988621 := by decide +kernel
theorem alpha_part_728_15 : alphaPart 728 15 = 7804936864293565927835620 := by decide +kernel
theorem alpha_part_728_16 : alphaPart 728 16 = 6502203218014585768231854 := by decide +kernel
theorem alpha_part_728_17 : alphaPart 728 17 = 6331566136621523141535613 := by decide +kernel
theorem alpha_part_728_18 : alphaPart 728 18 = 7071419705465079907776260 := by decide +kernel
theorem alpha_part_728_19 : alphaPart 728 19 = 6653442268506782359050285 := by decide +kernel
theorem alpha_part_728_20 : alphaPart 728 20 = 9246528236010205310470452 := by decide +kernel
theorem alpha_part_728_21 : alphaPart 728 21 = 7173314488470211969615294 := by decide +kernel
theorem alpha_part_728_22 : alphaPart 728 22 = 6066203916010177864857568 := by decide +kernel
theorem alpha_part_728_23 : alphaPart 728 23 = 6022095384698736532173429 := by decide +kernel
theorem alpha_part_728_24 : alphaPart 728 24 = 6677359837812315978539784 := by decide +kernel
theorem alpha_part_728_25 : alphaPart 728 25 = 6151815251058707737370958 := by decide +kernel
theorem alpha_part_728_26 : alphaPart 728 26 = 5623904663087288802993234 := by decide +kernel

theorem alpha_row_728 : alphaRow 728 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_728_0, alpha_part_728_1, alpha_part_728_2, alpha_part_728_3, alpha_part_728_4, alpha_part_728_5, alpha_part_728_6, alpha_part_728_7, alpha_part_728_8, alpha_part_728_9, alpha_part_728_10, alpha_part_728_11, alpha_part_728_12, alpha_part_728_13, alpha_part_728_14, alpha_part_728_15, alpha_part_728_16, alpha_part_728_17, alpha_part_728_18, alpha_part_728_19, alpha_part_728_20, alpha_part_728_21, alpha_part_728_22, alpha_part_728_23, alpha_part_728_24, alpha_part_728_25, alpha_part_728_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
