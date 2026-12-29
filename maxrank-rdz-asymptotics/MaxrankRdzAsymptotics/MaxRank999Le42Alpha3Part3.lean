module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_60_0 : alphaPart 60 0 = 6310268393783558830829483 := by decide +kernel
theorem alpha_part_60_1 : alphaPart 60 1 = 6263056894319393423217065 := by decide +kernel
theorem alpha_part_60_2 : alphaPart 60 2 = 8211268940952184364824066 := by decide +kernel
theorem alpha_part_60_3 : alphaPart 60 3 = 9259603139975862115734958 := by decide +kernel
theorem alpha_part_60_4 : alphaPart 60 4 = 5646498741162438740324173 := by decide +kernel
theorem alpha_part_60_5 : alphaPart 60 5 = 9205194224587098128449786 := by decide +kernel
theorem alpha_part_60_6 : alphaPart 60 6 = 5697047988013648932614902 := by decide +kernel
theorem alpha_part_60_7 : alphaPart 60 7 = 8334479746000003903730030 := by decide +kernel
theorem alpha_part_60_8 : alphaPart 60 8 = 8861178020439220016673527 := by decide +kernel
theorem alpha_part_60_9 : alphaPart 60 9 = 8978812513738814254389146 := by decide +kernel
theorem alpha_part_60_10 : alphaPart 60 10 = 8016193668322191859837393 := by decide +kernel
theorem alpha_part_60_11 : alphaPart 60 11 = 8791557783138668855702530 := by decide +kernel
theorem alpha_part_60_12 : alphaPart 60 12 = 5769302655824954424633702 := by decide +kernel
theorem alpha_part_60_13 : alphaPart 60 13 = 7486978994396225500103637 := by decide +kernel
theorem alpha_part_60_14 : alphaPart 60 14 = 6571361474164946092859721 := by decide +kernel
theorem alpha_part_60_15 : alphaPart 60 15 = 7409370682186010998733174 := by decide +kernel
theorem alpha_part_60_16 : alphaPart 60 16 = 6424310038989254840859050 := by decide +kernel
theorem alpha_part_60_17 : alphaPart 60 17 = 7358097199151405604831069 := by decide +kernel
theorem alpha_part_60_18 : alphaPart 60 18 = 6438434006305534385525043 := by decide +kernel
theorem alpha_part_60_19 : alphaPart 60 19 = 7297485443920085370742078 := by decide +kernel
theorem alpha_part_60_20 : alphaPart 60 20 = 7108577555766765232167435 := by decide +kernel
theorem alpha_part_60_21 : alphaPart 60 21 = 6215303472416243557650619 := by decide +kernel
theorem alpha_part_60_22 : alphaPart 60 22 = 8730945340943047775619312 := by decide +kernel
theorem alpha_part_60_23 : alphaPart 60 23 = 8212767804274059005467011 := by decide +kernel
theorem alpha_part_60_24 : alphaPart 60 24 = 7862108324908634749477164 := by decide +kernel
theorem alpha_part_60_25 : alphaPart 60 25 = 7941521582370127414245946 := by decide +kernel
theorem alpha_part_60_26 : alphaPart 60 26 = 7113631015141570582086687 := by decide +kernel

theorem alpha_row_60 : alphaRow 60 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_60_0, alpha_part_60_1, alpha_part_60_2, alpha_part_60_3, alpha_part_60_4, alpha_part_60_5, alpha_part_60_6, alpha_part_60_7, alpha_part_60_8, alpha_part_60_9, alpha_part_60_10, alpha_part_60_11, alpha_part_60_12, alpha_part_60_13, alpha_part_60_14, alpha_part_60_15, alpha_part_60_16, alpha_part_60_17, alpha_part_60_18, alpha_part_60_19, alpha_part_60_20, alpha_part_60_21, alpha_part_60_22, alpha_part_60_23, alpha_part_60_24, alpha_part_60_25, alpha_part_60_26]
  decide +kernel

theorem alpha_part_61_0 : alphaPart 61 0 = 9656715009359901123101089 := by decide +kernel
theorem alpha_part_61_1 : alphaPart 61 1 = 9855445928301763428611287 := by decide +kernel
theorem alpha_part_61_2 : alphaPart 61 2 = 8586145877493697815296818 := by decide +kernel
theorem alpha_part_61_3 : alphaPart 61 3 = 9854228375104693269607302 := by decide +kernel
theorem alpha_part_61_4 : alphaPart 61 4 = 10011764992329400620812112 := by decide +kernel
theorem alpha_part_61_5 : alphaPart 61 5 = 9378468784805348395789219 := by decide +kernel
theorem alpha_part_61_6 : alphaPart 61 6 = 10294267145390666122067401 := by decide +kernel
theorem alpha_part_61_7 : alphaPart 61 7 = 7799310022042493615895878 := by decide +kernel
theorem alpha_part_61_8 : alphaPart 61 8 = 8361019739545001928490666 := by decide +kernel
theorem alpha_part_61_9 : alphaPart 61 9 = 8344820128398983557871324 := by decide +kernel
theorem alpha_part_61_10 : alphaPart 61 10 = 8486585055298622831492417 := by decide +kernel
theorem alpha_part_61_11 : alphaPart 61 11 = 9300039011319309221734873 := by decide +kernel
theorem alpha_part_61_12 : alphaPart 61 12 = 8186324180969875794365024 := by decide +kernel
theorem alpha_part_61_13 : alphaPart 61 13 = 9441736617390227722239523 := by decide +kernel
theorem alpha_part_61_14 : alphaPart 61 14 = 7717488665398740791820969 := by decide +kernel
theorem alpha_part_61_15 : alphaPart 61 15 = 7506126545706195203828946 := by decide +kernel
theorem alpha_part_61_16 : alphaPart 61 16 = 9765442883434734615958503 := by decide +kernel
theorem alpha_part_61_17 : alphaPart 61 17 = 7805533967211257732525368 := by decide +kernel
theorem alpha_part_61_18 : alphaPart 61 18 = 8343264525858294294696210 := by decide +kernel
theorem alpha_part_61_19 : alphaPart 61 19 = 9704724814133968915535638 := by decide +kernel
theorem alpha_part_61_20 : alphaPart 61 20 = 6437273345311342789125103 := by decide +kernel
theorem alpha_part_61_21 : alphaPart 61 21 = 8087371358542902750252604 := by decide +kernel
theorem alpha_part_61_22 : alphaPart 61 22 = 8774102732092525107547824 := by decide +kernel
theorem alpha_part_61_23 : alphaPart 61 23 = 8969153211891486080629424 := by decide +kernel
theorem alpha_part_61_24 : alphaPart 61 24 = 8100570841606634842607405 := by decide +kernel
theorem alpha_part_61_25 : alphaPart 61 25 = 7445693906550329827218715 := by decide +kernel
theorem alpha_part_61_26 : alphaPart 61 26 = 8543837027793157472129463 := by decide +kernel

theorem alpha_row_61 : alphaRow 61 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_61_0, alpha_part_61_1, alpha_part_61_2, alpha_part_61_3, alpha_part_61_4, alpha_part_61_5, alpha_part_61_6, alpha_part_61_7, alpha_part_61_8, alpha_part_61_9, alpha_part_61_10, alpha_part_61_11, alpha_part_61_12, alpha_part_61_13, alpha_part_61_14, alpha_part_61_15, alpha_part_61_16, alpha_part_61_17, alpha_part_61_18, alpha_part_61_19, alpha_part_61_20, alpha_part_61_21, alpha_part_61_22, alpha_part_61_23, alpha_part_61_24, alpha_part_61_25, alpha_part_61_26]
  decide +kernel

theorem alpha_part_62_0 : alphaPart 62 0 = 7472310730215861060716012 := by decide +kernel
theorem alpha_part_62_1 : alphaPart 62 1 = 8669930931434147945475981 := by decide +kernel
theorem alpha_part_62_2 : alphaPart 62 2 = 8523770730806336895698415 := by decide +kernel
theorem alpha_part_62_3 : alphaPart 62 3 = 8867653044965041202838113 := by decide +kernel
theorem alpha_part_62_4 : alphaPart 62 4 = 8353050802838203394418622 := by decide +kernel
theorem alpha_part_62_5 : alphaPart 62 5 = 7689386598764850655253453 := by decide +kernel
theorem alpha_part_62_6 : alphaPart 62 6 = 7928861478156029216350104 := by decide +kernel
theorem alpha_part_62_7 : alphaPart 62 7 = 6530488286955878320826627 := by decide +kernel
theorem alpha_part_62_8 : alphaPart 62 8 = 8986537371321788741578695 := by decide +kernel
theorem alpha_part_62_9 : alphaPart 62 9 = 5353742901634633149656674 := by decide +kernel
theorem alpha_part_62_10 : alphaPart 62 10 = 9138558371386958293974033 := by decide +kernel
theorem alpha_part_62_11 : alphaPart 62 11 = 8115136456835040305992216 := by decide +kernel
theorem alpha_part_62_12 : alphaPart 62 12 = 8944761223813336555263857 := by decide +kernel
theorem alpha_part_62_13 : alphaPart 62 13 = 7242939729687956034215577 := by decide +kernel
theorem alpha_part_62_14 : alphaPart 62 14 = 7130441398510037358852346 := by decide +kernel
theorem alpha_part_62_15 : alphaPart 62 15 = 5941137332187302721304733 := by decide +kernel
theorem alpha_part_62_16 : alphaPart 62 16 = 8116812520963349036692479 := by decide +kernel
theorem alpha_part_62_17 : alphaPart 62 17 = 7524186947655891336739463 := by decide +kernel
theorem alpha_part_62_18 : alphaPart 62 18 = 7676348680394033432351452 := by decide +kernel
theorem alpha_part_62_19 : alphaPart 62 19 = 7496232770930163727218312 := by decide +kernel
theorem alpha_part_62_20 : alphaPart 62 20 = 8053412184099807904262157 := by decide +kernel
theorem alpha_part_62_21 : alphaPart 62 21 = 6593582929574572399596429 := by decide +kernel
theorem alpha_part_62_22 : alphaPart 62 22 = 7833667348223465077309049 := by decide +kernel
theorem alpha_part_62_23 : alphaPart 62 23 = 7629880541595383128449088 := by decide +kernel
theorem alpha_part_62_24 : alphaPart 62 24 = 8181542343907540996232134 := by decide +kernel
theorem alpha_part_62_25 : alphaPart 62 25 = 7399007804997785381936686 := by decide +kernel
theorem alpha_part_62_26 : alphaPart 62 26 = 6640024664627827524452723 := by decide +kernel

theorem alpha_row_62 : alphaRow 62 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_62_0, alpha_part_62_1, alpha_part_62_2, alpha_part_62_3, alpha_part_62_4, alpha_part_62_5, alpha_part_62_6, alpha_part_62_7, alpha_part_62_8, alpha_part_62_9, alpha_part_62_10, alpha_part_62_11, alpha_part_62_12, alpha_part_62_13, alpha_part_62_14, alpha_part_62_15, alpha_part_62_16, alpha_part_62_17, alpha_part_62_18, alpha_part_62_19, alpha_part_62_20, alpha_part_62_21, alpha_part_62_22, alpha_part_62_23, alpha_part_62_24, alpha_part_62_25, alpha_part_62_26]
  decide +kernel

theorem alpha_part_63_0 : alphaPart 63 0 = 9743710177556165512328152 := by decide +kernel
theorem alpha_part_63_1 : alphaPart 63 1 = 7790329867978208474952595 := by decide +kernel
theorem alpha_part_63_2 : alphaPart 63 2 = 5681203328889784587626125 := by decide +kernel
theorem alpha_part_63_3 : alphaPart 63 3 = 5886553434419090552300953 := by decide +kernel
theorem alpha_part_63_4 : alphaPart 63 4 = 6679786162639160829024551 := by decide +kernel
theorem alpha_part_63_5 : alphaPart 63 5 = 7198825241514261410693576 := by decide +kernel
theorem alpha_part_63_6 : alphaPart 63 6 = 5842716970014917377332768 := by decide +kernel
theorem alpha_part_63_7 : alphaPart 63 7 = 7458532514673309493796835 := by decide +kernel
theorem alpha_part_63_8 : alphaPart 63 8 = 7505567897650805805171310 := by decide +kernel
theorem alpha_part_63_9 : alphaPart 63 9 = 6443318866865694127245386 := by decide +kernel
theorem alpha_part_63_10 : alphaPart 63 10 = 7171124043762634563917590 := by decide +kernel
theorem alpha_part_63_11 : alphaPart 63 11 = 8128369458855718757695770 := by decide +kernel
theorem alpha_part_63_12 : alphaPart 63 12 = 5438582386449102992334552 := by decide +kernel
theorem alpha_part_63_13 : alphaPart 63 13 = 5867427965502169747587196 := by decide +kernel
theorem alpha_part_63_14 : alphaPart 63 14 = 6384265140636693172009450 := by decide +kernel
theorem alpha_part_63_15 : alphaPart 63 15 = 5416924493680748129660515 := by decide +kernel
theorem alpha_part_63_16 : alphaPart 63 16 = 6796546752558138342042706 := by decide +kernel
theorem alpha_part_63_17 : alphaPart 63 17 = 7758350633748445494360666 := by decide +kernel
theorem alpha_part_63_18 : alphaPart 63 18 = 8549774388804253975028586 := by decide +kernel
theorem alpha_part_63_19 : alphaPart 63 19 = 6422931466261856488390948 := by decide +kernel
theorem alpha_part_63_20 : alphaPart 63 20 = 7429378822385725727126276 := by decide +kernel
theorem alpha_part_63_21 : alphaPart 63 21 = 6656654275762981393477418 := by decide +kernel
theorem alpha_part_63_22 : alphaPart 63 22 = 7586965707066932056561254 := by decide +kernel
theorem alpha_part_63_23 : alphaPart 63 23 = 7544516052090496808250085 := by decide +kernel
theorem alpha_part_63_24 : alphaPart 63 24 = 8607327193688625029006477 := by decide +kernel
theorem alpha_part_63_25 : alphaPart 63 25 = 7511409150368988908909834 := by decide +kernel
theorem alpha_part_63_26 : alphaPart 63 26 = 7756278696083778090208920 := by decide +kernel

theorem alpha_row_63 : alphaRow 63 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_63_0, alpha_part_63_1, alpha_part_63_2, alpha_part_63_3, alpha_part_63_4, alpha_part_63_5, alpha_part_63_6, alpha_part_63_7, alpha_part_63_8, alpha_part_63_9, alpha_part_63_10, alpha_part_63_11, alpha_part_63_12, alpha_part_63_13, alpha_part_63_14, alpha_part_63_15, alpha_part_63_16, alpha_part_63_17, alpha_part_63_18, alpha_part_63_19, alpha_part_63_20, alpha_part_63_21, alpha_part_63_22, alpha_part_63_23, alpha_part_63_24, alpha_part_63_25, alpha_part_63_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
