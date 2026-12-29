module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_4_0 : alphaPart 4 0 = 9672514416930770614377304 := by decide +kernel
theorem alpha_part_4_1 : alphaPart 4 1 = 7999833989254664938984113 := by decide +kernel
theorem alpha_part_4_2 : alphaPart 4 2 = 8350749751208313924868363 := by decide +kernel
theorem alpha_part_4_3 : alphaPart 4 3 = 9423474744812231396455258 := by decide +kernel
theorem alpha_part_4_4 : alphaPart 4 4 = 8124973320902145541674149 := by decide +kernel
theorem alpha_part_4_5 : alphaPart 4 5 = 8180929336996927124709401 := by decide +kernel
theorem alpha_part_4_6 : alphaPart 4 6 = 8155840409999592945173859 := by decide +kernel
theorem alpha_part_4_7 : alphaPart 4 7 = 8011121066943303823150441 := by decide +kernel
theorem alpha_part_4_8 : alphaPart 4 8 = 8197098048008728315968275 := by decide +kernel
theorem alpha_part_4_9 : alphaPart 4 9 = 8552595170892634506823902 := by decide +kernel
theorem alpha_part_4_10 : alphaPart 4 10 = 5481801319966578544859355 := by decide +kernel
theorem alpha_part_4_11 : alphaPart 4 11 = 8258533821096916303786151 := by decide +kernel
theorem alpha_part_4_12 : alphaPart 4 12 = 10490638478622401405881805 := by decide +kernel
theorem alpha_part_4_13 : alphaPart 4 13 = 8891654591299752190573378 := by decide +kernel
theorem alpha_part_4_14 : alphaPart 4 14 = 6592188071848815332608885 := by decide +kernel
theorem alpha_part_4_15 : alphaPart 4 15 = 6845973211973381482346183 := by decide +kernel
theorem alpha_part_4_16 : alphaPart 4 16 = 9108407232571666776488616 := by decide +kernel
theorem alpha_part_4_17 : alphaPart 4 17 = 7395208385385515365093841 := by decide +kernel
theorem alpha_part_4_18 : alphaPart 4 18 = 8215276344033776440771930 := by decide +kernel
theorem alpha_part_4_19 : alphaPart 4 19 = 7832951581280037827242483 := by decide +kernel
theorem alpha_part_4_20 : alphaPart 4 20 = 9790521131860878734633248 := by decide +kernel
theorem alpha_part_4_21 : alphaPart 4 21 = 8185953830455826442778487 := by decide +kernel
theorem alpha_part_4_22 : alphaPart 4 22 = 9448898831125855082124062 := by decide +kernel
theorem alpha_part_4_23 : alphaPart 4 23 = 7624920464995119008264752 := by decide +kernel
theorem alpha_part_4_24 : alphaPart 4 24 = 6549844368182888097448006 := by decide +kernel
theorem alpha_part_4_25 : alphaPart 4 25 = 10557894801447299012603608 := by decide +kernel
theorem alpha_part_4_26 : alphaPart 4 26 = 8599660282960649088327178 := by decide +kernel

theorem alpha_row_4 : alphaRow 4 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_4_0, alpha_part_4_1, alpha_part_4_2, alpha_part_4_3, alpha_part_4_4, alpha_part_4_5, alpha_part_4_6, alpha_part_4_7, alpha_part_4_8, alpha_part_4_9, alpha_part_4_10, alpha_part_4_11, alpha_part_4_12, alpha_part_4_13, alpha_part_4_14, alpha_part_4_15, alpha_part_4_16, alpha_part_4_17, alpha_part_4_18, alpha_part_4_19, alpha_part_4_20, alpha_part_4_21, alpha_part_4_22, alpha_part_4_23, alpha_part_4_24, alpha_part_4_25, alpha_part_4_26]
  decide +kernel

theorem alpha_part_5_0 : alphaPart 5 0 = 9360472490092134134024177 := by decide +kernel
theorem alpha_part_5_1 : alphaPart 5 1 = 7158330267134245707889882 := by decide +kernel
theorem alpha_part_5_2 : alphaPart 5 2 = 7884845079661972466214988 := by decide +kernel
theorem alpha_part_5_3 : alphaPart 5 3 = 9145828118591312691868625 := by decide +kernel
theorem alpha_part_5_4 : alphaPart 5 4 = 6474307448118429233606955 := by decide +kernel
theorem alpha_part_5_5 : alphaPart 5 5 = 8285991659235965524830017 := by decide +kernel
theorem alpha_part_5_6 : alphaPart 5 6 = 6684992983205997095037116 := by decide +kernel
theorem alpha_part_5_7 : alphaPart 5 7 = 7846605633684080426082579 := by decide +kernel
theorem alpha_part_5_8 : alphaPart 5 8 = 8720508394854209783857395 := by decide +kernel
theorem alpha_part_5_9 : alphaPart 5 9 = 6761507872750374387084687 := by decide +kernel
theorem alpha_part_5_10 : alphaPart 5 10 = 8534520157915718594816945 := by decide +kernel
theorem alpha_part_5_11 : alphaPart 5 11 = 9861886809155936831933990 := by decide +kernel
theorem alpha_part_5_12 : alphaPart 5 12 = 7874571041027214486271684 := by decide +kernel
theorem alpha_part_5_13 : alphaPart 5 13 = 8372893987026559753480045 := by decide +kernel
theorem alpha_part_5_14 : alphaPart 5 14 = 9082361789891241234683052 := by decide +kernel
theorem alpha_part_5_15 : alphaPart 5 15 = 8110227158675944357424116 := by decide +kernel
theorem alpha_part_5_16 : alphaPart 5 16 = 7685059068506708415378592 := by decide +kernel
theorem alpha_part_5_17 : alphaPart 5 17 = 8654480199526303772349033 := by decide +kernel
theorem alpha_part_5_18 : alphaPart 5 18 = 6681511886795441931824903 := by decide +kernel
theorem alpha_part_5_19 : alphaPart 5 19 = 8267212329864591815087378 := by decide +kernel
theorem alpha_part_5_20 : alphaPart 5 20 = 8179569103375793566090339 := by decide +kernel
theorem alpha_part_5_21 : alphaPart 5 21 = 9350380053255835022746060 := by decide +kernel
theorem alpha_part_5_22 : alphaPart 5 22 = 6406492755043647318306885 := by decide +kernel
theorem alpha_part_5_23 : alphaPart 5 23 = 8023211772686851568895239 := by decide +kernel
theorem alpha_part_5_24 : alphaPart 5 24 = 6403387428939488565862904 := by decide +kernel
theorem alpha_part_5_25 : alphaPart 5 25 = 7569605431435559110514240 := by decide +kernel
theorem alpha_part_5_26 : alphaPart 5 26 = 8328048968629374301527794 := by decide +kernel

theorem alpha_row_5 : alphaRow 5 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_5_0, alpha_part_5_1, alpha_part_5_2, alpha_part_5_3, alpha_part_5_4, alpha_part_5_5, alpha_part_5_6, alpha_part_5_7, alpha_part_5_8, alpha_part_5_9, alpha_part_5_10, alpha_part_5_11, alpha_part_5_12, alpha_part_5_13, alpha_part_5_14, alpha_part_5_15, alpha_part_5_16, alpha_part_5_17, alpha_part_5_18, alpha_part_5_19, alpha_part_5_20, alpha_part_5_21, alpha_part_5_22, alpha_part_5_23, alpha_part_5_24, alpha_part_5_25, alpha_part_5_26]
  decide +kernel

theorem alpha_part_6_0 : alphaPart 6 0 = 8367061901173743864974782 := by decide +kernel
theorem alpha_part_6_1 : alphaPart 6 1 = 13495914697801411290290946 := by decide +kernel
theorem alpha_part_6_2 : alphaPart 6 2 = 9842008908448056614970281 := by decide +kernel
theorem alpha_part_6_3 : alphaPart 6 3 = 11555947401754715571642756 := by decide +kernel
theorem alpha_part_6_4 : alphaPart 6 4 = 9492038374583061396345014 := by decide +kernel
theorem alpha_part_6_5 : alphaPart 6 5 = 7833018681256367615219061 := by decide +kernel
theorem alpha_part_6_6 : alphaPart 6 6 = 10883840516662832117649744 := by decide +kernel
theorem alpha_part_6_7 : alphaPart 6 7 = 9936448674727846914789514 := by decide +kernel
theorem alpha_part_6_8 : alphaPart 6 8 = 6179745308845960161431724 := by decide +kernel
theorem alpha_part_6_9 : alphaPart 6 9 = 8266445288467372968540095 := by decide +kernel
theorem alpha_part_6_10 : alphaPart 6 10 = 6813789211049269130662479 := by decide +kernel
theorem alpha_part_6_11 : alphaPart 6 11 = 8267865114478301897053408 := by decide +kernel
theorem alpha_part_6_12 : alphaPart 6 12 = 9254998641096071338158415 := by decide +kernel
theorem alpha_part_6_13 : alphaPart 6 13 = 8363620027587892790179966 := by decide +kernel
theorem alpha_part_6_14 : alphaPart 6 14 = 9118357987336301510406919 := by decide +kernel
theorem alpha_part_6_15 : alphaPart 6 15 = 8784839772161368295293237 := by decide +kernel
theorem alpha_part_6_16 : alphaPart 6 16 = 10192201030428119206326793 := by decide +kernel
theorem alpha_part_6_17 : alphaPart 6 17 = 7663288031924558486731662 := by decide +kernel
theorem alpha_part_6_18 : alphaPart 6 18 = 9456396331996866217995281 := by decide +kernel
theorem alpha_part_6_19 : alphaPart 6 19 = 9516919299399011155240413 := by decide +kernel
theorem alpha_part_6_20 : alphaPart 6 20 = 8050554584395678669033971 := by decide +kernel
theorem alpha_part_6_21 : alphaPart 6 21 = 9385984129708234897975045 := by decide +kernel
theorem alpha_part_6_22 : alphaPart 6 22 = 9709211939241725606696617 := by decide +kernel
theorem alpha_part_6_23 : alphaPart 6 23 = 9938746126660971718526853 := by decide +kernel
theorem alpha_part_6_24 : alphaPart 6 24 = 8941840421546774485108989 := by decide +kernel
theorem alpha_part_6_25 : alphaPart 6 25 = 8675672613867982299163289 := by decide +kernel
theorem alpha_part_6_26 : alphaPart 6 26 = 8437063091675554473425391 := by decide +kernel

theorem alpha_row_6 : alphaRow 6 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_6_0, alpha_part_6_1, alpha_part_6_2, alpha_part_6_3, alpha_part_6_4, alpha_part_6_5, alpha_part_6_6, alpha_part_6_7, alpha_part_6_8, alpha_part_6_9, alpha_part_6_10, alpha_part_6_11, alpha_part_6_12, alpha_part_6_13, alpha_part_6_14, alpha_part_6_15, alpha_part_6_16, alpha_part_6_17, alpha_part_6_18, alpha_part_6_19, alpha_part_6_20, alpha_part_6_21, alpha_part_6_22, alpha_part_6_23, alpha_part_6_24, alpha_part_6_25, alpha_part_6_26]
  decide +kernel

theorem alpha_part_7_0 : alphaPart 7 0 = 11179156955156722242813484 := by decide +kernel
theorem alpha_part_7_1 : alphaPart 7 1 = 10385739099717704230121296 := by decide +kernel
theorem alpha_part_7_2 : alphaPart 7 2 = 10014496870612019442536454 := by decide +kernel
theorem alpha_part_7_3 : alphaPart 7 3 = 9608597267938120835477836 := by decide +kernel
theorem alpha_part_7_4 : alphaPart 7 4 = 10624776109229718753772974 := by decide +kernel
theorem alpha_part_7_5 : alphaPart 7 5 = 8133503289786739266171459 := by decide +kernel
theorem alpha_part_7_6 : alphaPart 7 6 = 10920727646066934127713701 := by decide +kernel
theorem alpha_part_7_7 : alphaPart 7 7 = 8127579674966533285415710 := by decide +kernel
theorem alpha_part_7_8 : alphaPart 7 8 = 7805613111046976330817199 := by decide +kernel
theorem alpha_part_7_9 : alphaPart 7 9 = 9771057766362209278447414 := by decide +kernel
theorem alpha_part_7_10 : alphaPart 7 10 = 11350277208821922803288600 := by decide +kernel
theorem alpha_part_7_11 : alphaPart 7 11 = 11148975237401023810009551 := by decide +kernel
theorem alpha_part_7_12 : alphaPart 7 12 = 11845190506837374054561272 := by decide +kernel
theorem alpha_part_7_13 : alphaPart 7 13 = 7797528079332162141797463 := by decide +kernel
theorem alpha_part_7_14 : alphaPart 7 14 = 8278577376105976714197132 := by decide +kernel
theorem alpha_part_7_15 : alphaPart 7 15 = 8435965740767222592128421 := by decide +kernel
theorem alpha_part_7_16 : alphaPart 7 16 = 11494523971885143106808423 := by decide +kernel
theorem alpha_part_7_17 : alphaPart 7 17 = 11654038245108390034631704 := by decide +kernel
theorem alpha_part_7_18 : alphaPart 7 18 = 8099292011232003460111517 := by decide +kernel
theorem alpha_part_7_19 : alphaPart 7 19 = 11104745486697539534189715 := by decide +kernel
theorem alpha_part_7_20 : alphaPart 7 20 = 9851150292164025437628787 := by decide +kernel
theorem alpha_part_7_21 : alphaPart 7 21 = 11140356519249404236712855 := by decide +kernel
theorem alpha_part_7_22 : alphaPart 7 22 = 9683101933314805904684650 := by decide +kernel
theorem alpha_part_7_23 : alphaPart 7 23 = 10625481837315330354821584 := by decide +kernel
theorem alpha_part_7_24 : alphaPart 7 24 = 11223968806428860660788465 := by decide +kernel
theorem alpha_part_7_25 : alphaPart 7 25 = 9937935194610885616256980 := by decide +kernel
theorem alpha_part_7_26 : alphaPart 7 26 = 8450512856347427609487162 := by decide +kernel

theorem alpha_row_7 : alphaRow 7 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_7_0, alpha_part_7_1, alpha_part_7_2, alpha_part_7_3, alpha_part_7_4, alpha_part_7_5, alpha_part_7_6, alpha_part_7_7, alpha_part_7_8, alpha_part_7_9, alpha_part_7_10, alpha_part_7_11, alpha_part_7_12, alpha_part_7_13, alpha_part_7_14, alpha_part_7_15, alpha_part_7_16, alpha_part_7_17, alpha_part_7_18, alpha_part_7_19, alpha_part_7_20, alpha_part_7_21, alpha_part_7_22, alpha_part_7_23, alpha_part_7_24, alpha_part_7_25, alpha_part_7_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
