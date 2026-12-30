module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_0_0 : alphaPart 0 0 = 57490575027242428934306 := by decide +kernel
theorem alpha_part_0_1 : alphaPart 0 1 = 74030148289828147879431 := by decide +kernel
theorem alpha_part_0_2 : alphaPart 0 2 = 71788038398433302564639 := by decide +kernel
theorem alpha_part_0_3 : alphaPart 0 3 = 74981448327387610474228 := by decide +kernel
theorem alpha_part_0_4 : alphaPart 0 4 = 74869680586213616250669 := by decide +kernel
theorem alpha_part_0_5 : alphaPart 0 5 = 87369276338813217133433 := by decide +kernel
theorem alpha_part_0_6 : alphaPart 0 6 = 87490110438849217671244 := by decide +kernel
theorem alpha_part_0_7 : alphaPart 0 7 = 87821174220967180865086 := by decide +kernel
theorem alpha_part_0_8 : alphaPart 0 8 = 77559840880457133339647 := by decide +kernel
theorem alpha_part_0_9 : alphaPart 0 9 = 71886513950053723169404 := by decide +kernel
theorem alpha_part_0_10 : alphaPart 0 10 = 55143755789153778263250 := by decide +kernel
theorem alpha_part_0_11 : alphaPart 0 11 = 86974290338309120360382 := by decide +kernel
theorem alpha_part_0_12 : alphaPart 0 12 = 92993636781035848441326 := by decide +kernel
theorem alpha_part_0_13 : alphaPart 0 13 = 63806653447692294157555 := by decide +kernel
theorem alpha_part_0_14 : alphaPart 0 14 = 68743747145850683455711 := by decide +kernel
theorem alpha_part_0_15 : alphaPart 0 15 = 84680588982861097138884 := by decide +kernel
theorem alpha_part_0_16 : alphaPart 0 16 = 49666037980767197605732 := by decide +kernel
theorem alpha_part_0_17 : alphaPart 0 17 = 79896138644943956495388 := by decide +kernel
theorem alpha_part_0_18 : alphaPart 0 18 = 80895192343846773795421 := by decide +kernel
theorem alpha_part_0_19 : alphaPart 0 19 = 60241588362588467365697 := by decide +kernel
theorem alpha_part_0_20 : alphaPart 0 20 = 84621684741635730009590 := by decide +kernel
theorem alpha_part_0_21 : alphaPart 0 21 = 76264217639081042593123 := by decide +kernel
theorem alpha_part_0_22 : alphaPart 0 22 = 68905194772831632417673 := by decide +kernel
theorem alpha_part_0_23 : alphaPart 0 23 = 88685777200008268514260 := by decide +kernel
theorem alpha_part_0_24 : alphaPart 0 24 = 68737589481494299681161 := by decide +kernel
theorem alpha_part_0_25 : alphaPart 0 25 = 76068414779190067922223 := by decide +kernel
theorem alpha_part_0_26 : alphaPart 0 26 = 75633860450766459794401 := by decide +kernel

theorem alpha_row_0 : alphaRow 0 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_0_0, alpha_part_0_1, alpha_part_0_2, alpha_part_0_3, alpha_part_0_4, alpha_part_0_5, alpha_part_0_6, alpha_part_0_7, alpha_part_0_8, alpha_part_0_9, alpha_part_0_10, alpha_part_0_11, alpha_part_0_12, alpha_part_0_13, alpha_part_0_14, alpha_part_0_15, alpha_part_0_16, alpha_part_0_17, alpha_part_0_18, alpha_part_0_19, alpha_part_0_20, alpha_part_0_21, alpha_part_0_22, alpha_part_0_23, alpha_part_0_24, alpha_part_0_25, alpha_part_0_26]
  decide +kernel

theorem alpha_part_1_0 : alphaPart 1 0 = 80453853764920449245151 := by decide +kernel
theorem alpha_part_1_1 : alphaPart 1 1 = 59752731106718684423424 := by decide +kernel
theorem alpha_part_1_2 : alphaPart 1 2 = 65186003852812650784715 := by decide +kernel
theorem alpha_part_1_3 : alphaPart 1 3 = 77155371314720264243211 := by decide +kernel
theorem alpha_part_1_4 : alphaPart 1 4 = 60874906916951851708649 := by decide +kernel
theorem alpha_part_1_5 : alphaPart 1 5 = 69258060323966397004857 := by decide +kernel
theorem alpha_part_1_6 : alphaPart 1 6 = 74127034749283941858040 := by decide +kernel
theorem alpha_part_1_7 : alphaPart 1 7 = 77197715778264217035588 := by decide +kernel
theorem alpha_part_1_8 : alphaPart 1 8 = 59927755146561164182283 := by decide +kernel
theorem alpha_part_1_9 : alphaPart 1 9 = 66967546237469674005096 := by decide +kernel
theorem alpha_part_1_10 : alphaPart 1 10 = 77937477543683823556674 := by decide +kernel
theorem alpha_part_1_11 : alphaPart 1 11 = 52445762587657972315740 := by decide +kernel
theorem alpha_part_1_12 : alphaPart 1 12 = 67524758341303750412415 := by decide +kernel
theorem alpha_part_1_13 : alphaPart 1 13 = 80162016311958737336985 := by decide +kernel
theorem alpha_part_1_14 : alphaPart 1 14 = 53390122436861748081147 := by decide +kernel
theorem alpha_part_1_15 : alphaPart 1 15 = 78104811401733585283813 := by decide +kernel
theorem alpha_part_1_16 : alphaPart 1 16 = 69509526736950460478351 := by decide +kernel
theorem alpha_part_1_17 : alphaPart 1 17 = 72771442622600064653383 := by decide +kernel
theorem alpha_part_1_18 : alphaPart 1 18 = 71520243873999857850416 := by decide +kernel
theorem alpha_part_1_19 : alphaPart 1 19 = 62543147819783659520038 := by decide +kernel
theorem alpha_part_1_20 : alphaPart 1 20 = 50592039630434754294670 := by decide +kernel
theorem alpha_part_1_21 : alphaPart 1 21 = 81769540259752667512531 := by decide +kernel
theorem alpha_part_1_22 : alphaPart 1 22 = 76504429720571844790788 := by decide +kernel
theorem alpha_part_1_23 : alphaPart 1 23 = 78552465094309458131583 := by decide +kernel
theorem alpha_part_1_24 : alphaPart 1 24 = 54017911394805399869705 := by decide +kernel
theorem alpha_part_1_25 : alphaPart 1 25 = 62891857277117054533995 := by decide +kernel
theorem alpha_part_1_26 : alphaPart 1 26 = 73614469609575042438348 := by decide +kernel

theorem alpha_row_1 : alphaRow 1 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_1_0, alpha_part_1_1, alpha_part_1_2, alpha_part_1_3, alpha_part_1_4, alpha_part_1_5, alpha_part_1_6, alpha_part_1_7, alpha_part_1_8, alpha_part_1_9, alpha_part_1_10, alpha_part_1_11, alpha_part_1_12, alpha_part_1_13, alpha_part_1_14, alpha_part_1_15, alpha_part_1_16, alpha_part_1_17, alpha_part_1_18, alpha_part_1_19, alpha_part_1_20, alpha_part_1_21, alpha_part_1_22, alpha_part_1_23, alpha_part_1_24, alpha_part_1_25, alpha_part_1_26]
  decide +kernel

theorem alpha_part_2_0 : alphaPart 2 0 = 61933525199078674901880 := by decide +kernel
theorem alpha_part_2_1 : alphaPart 2 1 = 75587864547516746841254 := by decide +kernel
theorem alpha_part_2_2 : alphaPart 2 2 = 83082951338470758234441 := by decide +kernel
theorem alpha_part_2_3 : alphaPart 2 3 = 85033356807413390747671 := by decide +kernel
theorem alpha_part_2_4 : alphaPart 2 4 = 82097474662268519920944 := by decide +kernel
theorem alpha_part_2_5 : alphaPart 2 5 = 83101585598557242192304 := by decide +kernel
theorem alpha_part_2_6 : alphaPart 2 6 = 65653529852386768781224 := by decide +kernel
theorem alpha_part_2_7 : alphaPart 2 7 = 63055921541676169583247 := by decide +kernel
theorem alpha_part_2_8 : alphaPart 2 8 = 64543189762866394324443 := by decide +kernel
theorem alpha_part_2_9 : alphaPart 2 9 = 70613725185298818468881 := by decide +kernel
theorem alpha_part_2_10 : alphaPart 2 10 = 82744108161955884468718 := by decide +kernel
theorem alpha_part_2_11 : alphaPart 2 11 = 70602875337639745470135 := by decide +kernel
theorem alpha_part_2_12 : alphaPart 2 12 = 76226077363074426263519 := by decide +kernel
theorem alpha_part_2_13 : alphaPart 2 13 = 79030130826224087248856 := by decide +kernel
theorem alpha_part_2_14 : alphaPart 2 14 = 72850414600416470672607 := by decide +kernel
theorem alpha_part_2_15 : alphaPart 2 15 = 85899582671843686737449 := by decide +kernel
theorem alpha_part_2_16 : alphaPart 2 16 = 69309931279868743461549 := by decide +kernel
theorem alpha_part_2_17 : alphaPart 2 17 = 85926285369935934882231 := by decide +kernel
theorem alpha_part_2_18 : alphaPart 2 18 = 82505097466202843572550 := by decide +kernel
theorem alpha_part_2_19 : alphaPart 2 19 = 70031530548630074047270 := by decide +kernel
theorem alpha_part_2_20 : alphaPart 2 20 = 81523800735424361838369 := by decide +kernel
theorem alpha_part_2_21 : alphaPart 2 21 = 75407080847720207660966 := by decide +kernel
theorem alpha_part_2_22 : alphaPart 2 22 = 68462294211721050210351 := by decide +kernel
theorem alpha_part_2_23 : alphaPart 2 23 = 72578135092799888321800 := by decide +kernel
theorem alpha_part_2_24 : alphaPart 2 24 = 105737381366332592959029 := by decide +kernel
theorem alpha_part_2_25 : alphaPart 2 25 = 85798462614971680269694 := by decide +kernel
theorem alpha_part_2_26 : alphaPart 2 26 = 71901668903164881996530 := by decide +kernel

theorem alpha_row_2 : alphaRow 2 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_2_0, alpha_part_2_1, alpha_part_2_2, alpha_part_2_3, alpha_part_2_4, alpha_part_2_5, alpha_part_2_6, alpha_part_2_7, alpha_part_2_8, alpha_part_2_9, alpha_part_2_10, alpha_part_2_11, alpha_part_2_12, alpha_part_2_13, alpha_part_2_14, alpha_part_2_15, alpha_part_2_16, alpha_part_2_17, alpha_part_2_18, alpha_part_2_19, alpha_part_2_20, alpha_part_2_21, alpha_part_2_22, alpha_part_2_23, alpha_part_2_24, alpha_part_2_25, alpha_part_2_26]
  decide +kernel

theorem alpha_part_3_0 : alphaPart 3 0 = 81500859242723905417118 := by decide +kernel
theorem alpha_part_3_1 : alphaPart 3 1 = 72328023466519828178725 := by decide +kernel
theorem alpha_part_3_2 : alphaPart 3 2 = 71974264366099527322092 := by decide +kernel
theorem alpha_part_3_3 : alphaPart 3 3 = 82774233913347977177907 := by decide +kernel
theorem alpha_part_3_4 : alphaPart 3 4 = 66100816561489820857667 := by decide +kernel
theorem alpha_part_3_5 : alphaPart 3 5 = 84926120595030881492660 := by decide +kernel
theorem alpha_part_3_6 : alphaPart 3 6 = 81709033545850054100206 := by decide +kernel
theorem alpha_part_3_7 : alphaPart 3 7 = 76061576397804571750980 := by decide +kernel
theorem alpha_part_3_8 : alphaPart 3 8 = 74461637934353698347286 := by decide +kernel
theorem alpha_part_3_9 : alphaPart 3 9 = 75458464651517455697160 := by decide +kernel
theorem alpha_part_3_10 : alphaPart 3 10 = 68921227252685897133522 := by decide +kernel
theorem alpha_part_3_11 : alphaPart 3 11 = 70456728776241698256708 := by decide +kernel
theorem alpha_part_3_12 : alphaPart 3 12 = 82501820218764133996112 := by decide +kernel
theorem alpha_part_3_13 : alphaPart 3 13 = 69692637178299133356838 := by decide +kernel
theorem alpha_part_3_14 : alphaPart 3 14 = 96076202749102462723713 := by decide +kernel
theorem alpha_part_3_15 : alphaPart 3 15 = 74442435834777441042079 := by decide +kernel
theorem alpha_part_3_16 : alphaPart 3 16 = 79229790013116801896541 := by decide +kernel
theorem alpha_part_3_17 : alphaPart 3 17 = 82065815183702496706453 := by decide +kernel
theorem alpha_part_3_18 : alphaPart 3 18 = 81361893728459180593191 := by decide +kernel
theorem alpha_part_3_19 : alphaPart 3 19 = 72240996432030213707393 := by decide +kernel
theorem alpha_part_3_20 : alphaPart 3 20 = 57699475422525429497173 := by decide +kernel
theorem alpha_part_3_21 : alphaPart 3 21 = 89700151366955034829406 := by decide +kernel
theorem alpha_part_3_22 : alphaPart 3 22 = 85441845788412091212508 := by decide +kernel
theorem alpha_part_3_23 : alphaPart 3 23 = 79656066938171598409370 := by decide +kernel
theorem alpha_part_3_24 : alphaPart 3 24 = 62092796203914958578450 := by decide +kernel
theorem alpha_part_3_25 : alphaPart 3 25 = 78431490852922392732001 := by decide +kernel
theorem alpha_part_3_26 : alphaPart 3 26 = 64916468298176894132766 := by decide +kernel

theorem alpha_row_3 : alphaRow 3 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_3_0, alpha_part_3_1, alpha_part_3_2, alpha_part_3_3, alpha_part_3_4, alpha_part_3_5, alpha_part_3_6, alpha_part_3_7, alpha_part_3_8, alpha_part_3_9, alpha_part_3_10, alpha_part_3_11, alpha_part_3_12, alpha_part_3_13, alpha_part_3_14, alpha_part_3_15, alpha_part_3_16, alpha_part_3_17, alpha_part_3_18, alpha_part_3_19, alpha_part_3_20, alpha_part_3_21, alpha_part_3_22, alpha_part_3_23, alpha_part_3_24, alpha_part_3_25, alpha_part_3_26]
  decide +kernel

theorem alpha_part_4_0 : alphaPart 4 0 = 60966218881771479025200 := by decide +kernel
theorem alpha_part_4_1 : alphaPart 4 1 = 64079060430238732854538 := by decide +kernel
theorem alpha_part_4_2 : alphaPart 4 2 = 69778907748216393036010 := by decide +kernel
theorem alpha_part_4_3 : alphaPart 4 3 = 77403723994112417231286 := by decide +kernel
theorem alpha_part_4_4 : alphaPart 4 4 = 63889011409052665942360 := by decide +kernel
theorem alpha_part_4_5 : alphaPart 4 5 = 56151531211839851433542 := by decide +kernel
theorem alpha_part_4_6 : alphaPart 4 6 = 89191765910429350402437 := by decide +kernel
theorem alpha_part_4_7 : alphaPart 4 7 = 83427365550395375349034 := by decide +kernel
theorem alpha_part_4_8 : alphaPart 4 8 = 72571021931579285846530 := by decide +kernel
theorem alpha_part_4_9 : alphaPart 4 9 = 71563901862524423830058 := by decide +kernel
theorem alpha_part_4_10 : alphaPart 4 10 = 61534872740617182825840 := by decide +kernel
theorem alpha_part_4_11 : alphaPart 4 11 = 61744472977077673329993 := by decide +kernel
theorem alpha_part_4_12 : alphaPart 4 12 = 64536587599722972649674 := by decide +kernel
theorem alpha_part_4_13 : alphaPart 4 13 = 69616432079887708274386 := by decide +kernel
theorem alpha_part_4_14 : alphaPart 4 14 = 67383591469346900792202 := by decide +kernel
theorem alpha_part_4_15 : alphaPart 4 15 = 63720593752004000694153 := by decide +kernel
theorem alpha_part_4_16 : alphaPart 4 16 = 66799445457580767425530 := by decide +kernel
theorem alpha_part_4_17 : alphaPart 4 17 = 75514347433244819839383 := by decide +kernel
theorem alpha_part_4_18 : alphaPart 4 18 = 78467971757524229166521 := by decide +kernel
theorem alpha_part_4_19 : alphaPart 4 19 = 62014706948890665324476 := by decide +kernel
theorem alpha_part_4_20 : alphaPart 4 20 = 98215988940055420953123 := by decide +kernel
theorem alpha_part_4_21 : alphaPart 4 21 = 62027143844253380625726 := by decide +kernel
theorem alpha_part_4_22 : alphaPart 4 22 = 52321508084597759720786 := by decide +kernel
theorem alpha_part_4_23 : alphaPart 4 23 = 79335367361617116317029 := by decide +kernel
theorem alpha_part_4_24 : alphaPart 4 24 = 73954551629365662129119 := by decide +kernel
theorem alpha_part_4_25 : alphaPart 4 25 = 60933279926623410373958 := by decide +kernel
theorem alpha_part_4_26 : alphaPart 4 26 = 54752097712736962829405 := by decide +kernel

theorem alpha_row_4 : alphaRow 4 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_4_0, alpha_part_4_1, alpha_part_4_2, alpha_part_4_3, alpha_part_4_4, alpha_part_4_5, alpha_part_4_6, alpha_part_4_7, alpha_part_4_8, alpha_part_4_9, alpha_part_4_10, alpha_part_4_11, alpha_part_4_12, alpha_part_4_13, alpha_part_4_14, alpha_part_4_15, alpha_part_4_16, alpha_part_4_17, alpha_part_4_18, alpha_part_4_19, alpha_part_4_20, alpha_part_4_21, alpha_part_4_22, alpha_part_4_23, alpha_part_4_24, alpha_part_4_25, alpha_part_4_26]
  decide +kernel

theorem alpha_part_5_0 : alphaPart 5 0 = 72975403323561980450359 := by decide +kernel
theorem alpha_part_5_1 : alphaPart 5 1 = 66112925202815097040831 := by decide +kernel
theorem alpha_part_5_2 : alphaPart 5 2 = 78101703705328136000144 := by decide +kernel
theorem alpha_part_5_3 : alphaPart 5 3 = 59016395121631019311261 := by decide +kernel
theorem alpha_part_5_4 : alphaPart 5 4 = 73242617893713992224146 := by decide +kernel
theorem alpha_part_5_5 : alphaPart 5 5 = 90246981949187497044034 := by decide +kernel
theorem alpha_part_5_6 : alphaPart 5 6 = 67695902231690147595535 := by decide +kernel
theorem alpha_part_5_7 : alphaPart 5 7 = 80725320243001029290388 := by decide +kernel
theorem alpha_part_5_8 : alphaPart 5 8 = 91004269956776876060738 := by decide +kernel
theorem alpha_part_5_9 : alphaPart 5 9 = 69511489423713846264149 := by decide +kernel
theorem alpha_part_5_10 : alphaPart 5 10 = 75044136022080296287290 := by decide +kernel
theorem alpha_part_5_11 : alphaPart 5 11 = 75133061045828707082859 := by decide +kernel
theorem alpha_part_5_12 : alphaPart 5 12 = 67264583026860880472847 := by decide +kernel
theorem alpha_part_5_13 : alphaPart 5 13 = 77126652814599817291822 := by decide +kernel
theorem alpha_part_5_14 : alphaPart 5 14 = 73432377347021105498578 := by decide +kernel
theorem alpha_part_5_15 : alphaPart 5 15 = 68890397190693981102687 := by decide +kernel
theorem alpha_part_5_16 : alphaPart 5 16 = 54176332967133848545649 := by decide +kernel
theorem alpha_part_5_17 : alphaPart 5 17 = 58341211534637313192661 := by decide +kernel
theorem alpha_part_5_18 : alphaPart 5 18 = 72238462921641669550295 := by decide +kernel
theorem alpha_part_5_19 : alphaPart 5 19 = 91262973767535844001648 := by decide +kernel
theorem alpha_part_5_20 : alphaPart 5 20 = 60813465297919524546167 := by decide +kernel
theorem alpha_part_5_21 : alphaPart 5 21 = 67393624228730314169851 := by decide +kernel
theorem alpha_part_5_22 : alphaPart 5 22 = 75831143470654619043398 := by decide +kernel
theorem alpha_part_5_23 : alphaPart 5 23 = 65764265667696294664288 := by decide +kernel
theorem alpha_part_5_24 : alphaPart 5 24 = 67707441958760768567917 := by decide +kernel
theorem alpha_part_5_25 : alphaPart 5 25 = 86226203946372600155079 := by decide +kernel
theorem alpha_part_5_26 : alphaPart 5 26 = 74658119512057171120838 := by decide +kernel

theorem alpha_row_5 : alphaRow 5 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_5_0, alpha_part_5_1, alpha_part_5_2, alpha_part_5_3, alpha_part_5_4, alpha_part_5_5, alpha_part_5_6, alpha_part_5_7, alpha_part_5_8, alpha_part_5_9, alpha_part_5_10, alpha_part_5_11, alpha_part_5_12, alpha_part_5_13, alpha_part_5_14, alpha_part_5_15, alpha_part_5_16, alpha_part_5_17, alpha_part_5_18, alpha_part_5_19, alpha_part_5_20, alpha_part_5_21, alpha_part_5_22, alpha_part_5_23, alpha_part_5_24, alpha_part_5_25, alpha_part_5_26]
  decide +kernel

theorem alpha_part_6_0 : alphaPart 6 0 = 82745430916423974299375 := by decide +kernel
theorem alpha_part_6_1 : alphaPart 6 1 = 72926129025417450756905 := by decide +kernel
theorem alpha_part_6_2 : alphaPart 6 2 = 76252921482770972197152 := by decide +kernel
theorem alpha_part_6_3 : alphaPart 6 3 = 73933320417439806799366 := by decide +kernel
theorem alpha_part_6_4 : alphaPart 6 4 = 78665812588057464376805 := by decide +kernel
theorem alpha_part_6_5 : alphaPart 6 5 = 61864300923248054242674 := by decide +kernel
theorem alpha_part_6_6 : alphaPart 6 6 = 81808072747903670125456 := by decide +kernel
theorem alpha_part_6_7 : alphaPart 6 7 = 59077171013047097695142 := by decide +kernel
theorem alpha_part_6_8 : alphaPart 6 8 = 64917590031333151383759 := by decide +kernel
theorem alpha_part_6_9 : alphaPart 6 9 = 63584088192144575495514 := by decide +kernel
theorem alpha_part_6_10 : alphaPart 6 10 = 78462189811469936124982 := by decide +kernel
theorem alpha_part_6_11 : alphaPart 6 11 = 81776321498259811960120 := by decide +kernel
theorem alpha_part_6_12 : alphaPart 6 12 = 82727722716685076130297 := by decide +kernel
theorem alpha_part_6_13 : alphaPart 6 13 = 90305520245166480867572 := by decide +kernel
theorem alpha_part_6_14 : alphaPart 6 14 = 75258129675357465913628 := by decide +kernel
theorem alpha_part_6_15 : alphaPart 6 15 = 75177589813099375764961 := by decide +kernel
theorem alpha_part_6_16 : alphaPart 6 16 = 74872633556090292071133 := by decide +kernel
theorem alpha_part_6_17 : alphaPart 6 17 = 85290647129767299489145 := by decide +kernel
theorem alpha_part_6_18 : alphaPart 6 18 = 78198059175712933924253 := by decide +kernel
theorem alpha_part_6_19 : alphaPart 6 19 = 87278308549755238383706 := by decide +kernel
theorem alpha_part_6_20 : alphaPart 6 20 = 74422214495204284282279 := by decide +kernel
theorem alpha_part_6_21 : alphaPart 6 21 = 79445783309687135217326 := by decide +kernel
theorem alpha_part_6_22 : alphaPart 6 22 = 111061928789244433736391 := by decide +kernel
theorem alpha_part_6_23 : alphaPart 6 23 = 60715880120661066325534 := by decide +kernel
theorem alpha_part_6_24 : alphaPart 6 24 = 80071814025134045775446 := by decide +kernel
theorem alpha_part_6_25 : alphaPart 6 25 = 72756627533968117053907 := by decide +kernel
theorem alpha_part_6_26 : alphaPart 6 26 = 89778591599287663335495 := by decide +kernel

theorem alpha_row_6 : alphaRow 6 ≤ 2700000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_6_0, alpha_part_6_1, alpha_part_6_2, alpha_part_6_3, alpha_part_6_4, alpha_part_6_5, alpha_part_6_6, alpha_part_6_7, alpha_part_6_8, alpha_part_6_9, alpha_part_6_10, alpha_part_6_11, alpha_part_6_12, alpha_part_6_13, alpha_part_6_14, alpha_part_6_15, alpha_part_6_16, alpha_part_6_17, alpha_part_6_18, alpha_part_6_19, alpha_part_6_20, alpha_part_6_21, alpha_part_6_22, alpha_part_6_23, alpha_part_6_24, alpha_part_6_25, alpha_part_6_26]
  decide +kernel

end MaxrankRdzAsymptotics.Cert999Le40
