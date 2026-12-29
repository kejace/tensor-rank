module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_32_0 : alphaPart 32 0 = 6936150717259608181642350 := by decide +kernel
theorem alpha_part_32_1 : alphaPart 32 1 = 7631843074189253462890259 := by decide +kernel
theorem alpha_part_32_2 : alphaPart 32 2 = 7127465656579383403401647 := by decide +kernel
theorem alpha_part_32_3 : alphaPart 32 3 = 7880681692023120064320792 := by decide +kernel
theorem alpha_part_32_4 : alphaPart 32 4 = 9292216211517953986499775 := by decide +kernel
theorem alpha_part_32_5 : alphaPart 32 5 = 6509518395100201423748579 := by decide +kernel
theorem alpha_part_32_6 : alphaPart 32 6 = 7890179146666843501981508 := by decide +kernel
theorem alpha_part_32_7 : alphaPart 32 7 = 7271362466880434164377330 := by decide +kernel
theorem alpha_part_32_8 : alphaPart 32 8 = 6922160608228670140319080 := by decide +kernel
theorem alpha_part_32_9 : alphaPart 32 9 = 9563338925939518155177170 := by decide +kernel
theorem alpha_part_32_10 : alphaPart 32 10 = 8601495024645311553782964 := by decide +kernel
theorem alpha_part_32_11 : alphaPart 32 11 = 6836968659239626611153587 := by decide +kernel
theorem alpha_part_32_12 : alphaPart 32 12 = 6201745251197654091879926 := by decide +kernel
theorem alpha_part_32_13 : alphaPart 32 13 = 6181684286387765660656166 := by decide +kernel
theorem alpha_part_32_14 : alphaPart 32 14 = 7999002553534521253651519 := by decide +kernel
theorem alpha_part_32_15 : alphaPart 32 15 = 8043806128377078366139882 := by decide +kernel
theorem alpha_part_32_16 : alphaPart 32 16 = 6771214196035449779338299 := by decide +kernel
theorem alpha_part_32_17 : alphaPart 32 17 = 8351620863229178942331458 := by decide +kernel
theorem alpha_part_32_18 : alphaPart 32 18 = 7673935990243507265443016 := by decide +kernel
theorem alpha_part_32_19 : alphaPart 32 19 = 9528598325016142753767072 := by decide +kernel
theorem alpha_part_32_20 : alphaPart 32 20 = 7311851573844832854889538 := by decide +kernel
theorem alpha_part_32_21 : alphaPart 32 21 = 7016697947823488989203453 := by decide +kernel
theorem alpha_part_32_22 : alphaPart 32 22 = 7027927617305421099754392 := by decide +kernel
theorem alpha_part_32_23 : alphaPart 32 23 = 4801492886275182809686575 := by decide +kernel
theorem alpha_part_32_24 : alphaPart 32 24 = 8030162139903251474204678 := by decide +kernel
theorem alpha_part_32_25 : alphaPart 32 25 = 7989164134724482299621139 := by decide +kernel
theorem alpha_part_32_26 : alphaPart 32 26 = 6781947533327287079644508 := by decide +kernel

theorem alpha_row_32 : alphaRow 32 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_32_0, alpha_part_32_1, alpha_part_32_2, alpha_part_32_3, alpha_part_32_4, alpha_part_32_5, alpha_part_32_6, alpha_part_32_7, alpha_part_32_8, alpha_part_32_9, alpha_part_32_10, alpha_part_32_11, alpha_part_32_12, alpha_part_32_13, alpha_part_32_14, alpha_part_32_15, alpha_part_32_16, alpha_part_32_17, alpha_part_32_18, alpha_part_32_19, alpha_part_32_20, alpha_part_32_21, alpha_part_32_22, alpha_part_32_23, alpha_part_32_24, alpha_part_32_25, alpha_part_32_26]
  decide +kernel

theorem alpha_part_33_0 : alphaPart 33 0 = 8358702419900031958583452 := by decide +kernel
theorem alpha_part_33_1 : alphaPart 33 1 = 7153625608408885830982868 := by decide +kernel
theorem alpha_part_33_2 : alphaPart 33 2 = 9759696812673147957853908 := by decide +kernel
theorem alpha_part_33_3 : alphaPart 33 3 = 6035175883280330199114783 := by decide +kernel
theorem alpha_part_33_4 : alphaPart 33 4 = 7775182821328338923232618 := by decide +kernel
theorem alpha_part_33_5 : alphaPart 33 5 = 9085198772595237467511701 := by decide +kernel
theorem alpha_part_33_6 : alphaPart 33 6 = 9762587323418199641162317 := by decide +kernel
theorem alpha_part_33_7 : alphaPart 33 7 = 8355368136382645348456746 := by decide +kernel
theorem alpha_part_33_8 : alphaPart 33 8 = 7948054033720604382943305 := by decide +kernel
theorem alpha_part_33_9 : alphaPart 33 9 = 8538917873564929557967992 := by decide +kernel
theorem alpha_part_33_10 : alphaPart 33 10 = 7028077551709969819609645 := by decide +kernel
theorem alpha_part_33_11 : alphaPart 33 11 = 8977972348145660661758016 := by decide +kernel
theorem alpha_part_33_12 : alphaPart 33 12 = 8084102718125914297944033 := by decide +kernel
theorem alpha_part_33_13 : alphaPart 33 13 = 10679579785055091084933765 := by decide +kernel
theorem alpha_part_33_14 : alphaPart 33 14 = 7368278570527803391070574 := by decide +kernel
theorem alpha_part_33_15 : alphaPart 33 15 = 6276698249114819434649302 := by decide +kernel
theorem alpha_part_33_16 : alphaPart 33 16 = 7620149024242738560224034 := by decide +kernel
theorem alpha_part_33_17 : alphaPart 33 17 = 8569873474996839898391776 := by decide +kernel
theorem alpha_part_33_18 : alphaPart 33 18 = 8563895151316701899169287 := by decide +kernel
theorem alpha_part_33_19 : alphaPart 33 19 = 5964026495757946911124020 := by decide +kernel
theorem alpha_part_33_20 : alphaPart 33 20 = 7830607824574248861692312 := by decide +kernel
theorem alpha_part_33_21 : alphaPart 33 21 = 8319184712068165207771673 := by decide +kernel
theorem alpha_part_33_22 : alphaPart 33 22 = 6746244185147641286888411 := by decide +kernel
theorem alpha_part_33_23 : alphaPart 33 23 = 6272981280986058933288116 := by decide +kernel
theorem alpha_part_33_24 : alphaPart 33 24 = 6586359680497558739795150 := by decide +kernel
theorem alpha_part_33_25 : alphaPart 33 25 = 10717222279554882515014037 := by decide +kernel
theorem alpha_part_33_26 : alphaPart 33 26 = 9524637734625577486493939 := by decide +kernel

theorem alpha_row_33 : alphaRow 33 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_33_0, alpha_part_33_1, alpha_part_33_2, alpha_part_33_3, alpha_part_33_4, alpha_part_33_5, alpha_part_33_6, alpha_part_33_7, alpha_part_33_8, alpha_part_33_9, alpha_part_33_10, alpha_part_33_11, alpha_part_33_12, alpha_part_33_13, alpha_part_33_14, alpha_part_33_15, alpha_part_33_16, alpha_part_33_17, alpha_part_33_18, alpha_part_33_19, alpha_part_33_20, alpha_part_33_21, alpha_part_33_22, alpha_part_33_23, alpha_part_33_24, alpha_part_33_25, alpha_part_33_26]
  decide +kernel

theorem alpha_part_34_0 : alphaPart 34 0 = 12849659675845900983780743 := by decide +kernel
theorem alpha_part_34_1 : alphaPart 34 1 = 9848234065238488678904217 := by decide +kernel
theorem alpha_part_34_2 : alphaPart 34 2 = 7765505974451037538303039 := by decide +kernel
theorem alpha_part_34_3 : alphaPart 34 3 = 7698330079415521387192924 := by decide +kernel
theorem alpha_part_34_4 : alphaPart 34 4 = 9240809378158135058777016 := by decide +kernel
theorem alpha_part_34_5 : alphaPart 34 5 = 10182281547053979493164265 := by decide +kernel
theorem alpha_part_34_6 : alphaPart 34 6 = 10959413695223544353803767 := by decide +kernel
theorem alpha_part_34_7 : alphaPart 34 7 = 10735595086945355427019493 := by decide +kernel
theorem alpha_part_34_8 : alphaPart 34 8 = 9524011247736562273353602 := by decide +kernel
theorem alpha_part_34_9 : alphaPart 34 9 = 10949664552942984577269861 := by decide +kernel
theorem alpha_part_34_10 : alphaPart 34 10 = 9259049483237705758481026 := by decide +kernel
theorem alpha_part_34_11 : alphaPart 34 11 = 8162971145779666658562102 := by decide +kernel
theorem alpha_part_34_12 : alphaPart 34 12 = 9172844156764274339193329 := by decide +kernel
theorem alpha_part_34_13 : alphaPart 34 13 = 7042094431933501511624170 := by decide +kernel
theorem alpha_part_34_14 : alphaPart 34 14 = 10045173094726697356080154 := by decide +kernel
theorem alpha_part_34_15 : alphaPart 34 15 = 8750371770386687608400521 := by decide +kernel
theorem alpha_part_34_16 : alphaPart 34 16 = 7801950408334654284007864 := by decide +kernel
theorem alpha_part_34_17 : alphaPart 34 17 = 8021807318199505296850946 := by decide +kernel
theorem alpha_part_34_18 : alphaPart 34 18 = 9937787308318785009523554 := by decide +kernel
theorem alpha_part_34_19 : alphaPart 34 19 = 10135749535209029249733504 := by decide +kernel
theorem alpha_part_34_20 : alphaPart 34 20 = 7716207677389679689577327 := by decide +kernel
theorem alpha_part_34_21 : alphaPart 34 21 = 12564993593736133442279271 := by decide +kernel
theorem alpha_part_34_22 : alphaPart 34 22 = 7317390307708935759784369 := by decide +kernel
theorem alpha_part_34_23 : alphaPart 34 23 = 9365695203924445477200553 := by decide +kernel
theorem alpha_part_34_24 : alphaPart 34 24 = 10188025846087128850035130 := by decide +kernel
theorem alpha_part_34_25 : alphaPart 34 25 = 8238436360870610005627783 := by decide +kernel
theorem alpha_part_34_26 : alphaPart 34 26 = 10376788157315345511699624 := by decide +kernel

theorem alpha_row_34 : alphaRow 34 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_34_0, alpha_part_34_1, alpha_part_34_2, alpha_part_34_3, alpha_part_34_4, alpha_part_34_5, alpha_part_34_6, alpha_part_34_7, alpha_part_34_8, alpha_part_34_9, alpha_part_34_10, alpha_part_34_11, alpha_part_34_12, alpha_part_34_13, alpha_part_34_14, alpha_part_34_15, alpha_part_34_16, alpha_part_34_17, alpha_part_34_18, alpha_part_34_19, alpha_part_34_20, alpha_part_34_21, alpha_part_34_22, alpha_part_34_23, alpha_part_34_24, alpha_part_34_25, alpha_part_34_26]
  decide +kernel

theorem alpha_part_35_0 : alphaPart 35 0 = 6558960033266322910695934 := by decide +kernel
theorem alpha_part_35_1 : alphaPart 35 1 = 5504811712454049331502287 := by decide +kernel
theorem alpha_part_35_2 : alphaPart 35 2 = 7370297052420084658146920 := by decide +kernel
theorem alpha_part_35_3 : alphaPart 35 3 = 9088694706407607118086860 := by decide +kernel
theorem alpha_part_35_4 : alphaPart 35 4 = 8702833406655192115387426 := by decide +kernel
theorem alpha_part_35_5 : alphaPart 35 5 = 6587621338666144862126471 := by decide +kernel
theorem alpha_part_35_6 : alphaPart 35 6 = 6134645413073781161319764 := by decide +kernel
theorem alpha_part_35_7 : alphaPart 35 7 = 7613955177069147201189099 := by decide +kernel
theorem alpha_part_35_8 : alphaPart 35 8 = 8518423355355980873365505 := by decide +kernel
theorem alpha_part_35_9 : alphaPart 35 9 = 7892946574947860593171600 := by decide +kernel
theorem alpha_part_35_10 : alphaPart 35 10 = 5056135332011757545110850 := by decide +kernel
theorem alpha_part_35_11 : alphaPart 35 11 = 6757867945121951296778924 := by decide +kernel
theorem alpha_part_35_12 : alphaPart 35 12 = 8030171968182059921711603 := by decide +kernel
theorem alpha_part_35_13 : alphaPart 35 13 = 6212598357717564179993892 := by decide +kernel
theorem alpha_part_35_14 : alphaPart 35 14 = 5749445261351756407731653 := by decide +kernel
theorem alpha_part_35_15 : alphaPart 35 15 = 6685683959602150457779112 := by decide +kernel
theorem alpha_part_35_16 : alphaPart 35 16 = 6450483568588139655301543 := by decide +kernel
theorem alpha_part_35_17 : alphaPart 35 17 = 7477968769257755323066340 := by decide +kernel
theorem alpha_part_35_18 : alphaPart 35 18 = 8317111365944905880277000 := by decide +kernel
theorem alpha_part_35_19 : alphaPart 35 19 = 7142018018019518121790673 := by decide +kernel
theorem alpha_part_35_20 : alphaPart 35 20 = 8558716432521048364633928 := by decide +kernel
theorem alpha_part_35_21 : alphaPart 35 21 = 6556640763428299959262781 := by decide +kernel
theorem alpha_part_35_22 : alphaPart 35 22 = 6141586752488285322408995 := by decide +kernel
theorem alpha_part_35_23 : alphaPart 35 23 = 7523867282662529307543293 := by decide +kernel
theorem alpha_part_35_24 : alphaPart 35 24 = 6355618578932062025071446 := by decide +kernel
theorem alpha_part_35_25 : alphaPart 35 25 = 6942536547660012297968550 := by decide +kernel
theorem alpha_part_35_26 : alphaPart 35 26 = 6674040905695828577310486 := by decide +kernel

theorem alpha_row_35 : alphaRow 35 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_35_0, alpha_part_35_1, alpha_part_35_2, alpha_part_35_3, alpha_part_35_4, alpha_part_35_5, alpha_part_35_6, alpha_part_35_7, alpha_part_35_8, alpha_part_35_9, alpha_part_35_10, alpha_part_35_11, alpha_part_35_12, alpha_part_35_13, alpha_part_35_14, alpha_part_35_15, alpha_part_35_16, alpha_part_35_17, alpha_part_35_18, alpha_part_35_19, alpha_part_35_20, alpha_part_35_21, alpha_part_35_22, alpha_part_35_23, alpha_part_35_24, alpha_part_35_25, alpha_part_35_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
