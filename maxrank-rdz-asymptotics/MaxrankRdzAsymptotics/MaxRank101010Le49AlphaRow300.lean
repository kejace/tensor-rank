module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized300 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r490 col / rDen col % 65536) + 1332146429967687897530936 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r500 col / rDen col % 65536) + 1172606933250230902486360 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r510 col / rDen col % 65536) + 1180953699772421003691478 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r520 col / rDen col % 65536) + 1187108551386731399407177 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r530 col / rDen col % 65536) + 1194414746711157561194827 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r540 col / rDen col % 65536) + 1282872714644180187446976 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r550 col / rDen col % 65536) + 1302720169381351759649920 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r560 col / rDen col % 65536) + 1113918848779254395866222 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r570 col / rDen col % 65536) + 1078064075781940073461756 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r580 col / rDen col % 65536) + 1167130012897240347660418 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r590 col / rDen col % 65536) + 1133186296168081979704636 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r600 col / rDen col % 65536) + 1284597250896592461856380 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r610 col / rDen col % 65536) + 1224633231060755730436191 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r620 col / rDen col % 65536) + 1011019138063842900032499 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r630 col / rDen col % 65536) + 1173677592653774588464996 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r640 col / rDen col % 65536) + 1449481812034021914253432 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r650 col / rDen col % 65536) + 1163868471343178254163596 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r660 col / rDen col % 65536) + 1184713690096058099018416 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r670 col / rDen col % 65536) + 1180332098322808414692464 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r680 col / rDen col % 65536) + 1209523778040086496656584 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r690 col / rDen col % 65536) + 1178684649042694996566442 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r700 col / rDen col % 65536) + 1309394982268725307329160 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r710 col / rDen col % 65536) + 1210517827558653629505018 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r720 col / rDen col % 65536) + 1211708525450699204993687 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r730 col / rDen col % 65536) + 1231197566401773626154541 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r740 col / rDen col % 65536) + 1293277188158981278233232 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r750 col / rDen col % 65536) + 1349194554309328607619190 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r760 col / rDen col % 65536) + 1203100941933409543684587 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r770 col / rDen col % 65536) + 1141749769316864222675494 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r780 col / rDen col % 65536) + 1194883166492850822823008 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r790 col / rDen col % 65536) + 1213627716413696779045303 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r800 col / rDen col % 65536) + 1253383412989145606021480 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r810 col / rDen col % 65536) + 1206683681908245141664216 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r820 col / rDen col % 65536) + 1186050137096957309196082 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r830 col / rDen col % 65536) + 1105004027517389080738720 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r840 col / rDen col % 65536) + 1175276602186905090393852 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r850 col / rDen col % 65536) + 1228972283680446755640912 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r860 col / rDen col % 65536) + 1241333276466980201132211 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r870 col / rDen col % 65536) + 1075655055967176160734829 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r880 col / rDen col % 65536) + 1104065648872981662691088 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r890 col / rDen col % 65536) + 1146243242274655043505426 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r900 col / rDen col % 65536) + 1236004691691910171901764 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r910 col / rDen col % 65536) + 1243595487921509171186031 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r920 col / rDen col % 65536) + 1160476031472796097975132 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r930 col / rDen col % 65536) + 1176609991028791229460082 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r940 col / rDen col % 65536) + 1248535292542640617958734 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r950 col / rDen col % 65536) + 1183027412648901820973963 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r960 col / rDen col % 65536) + 1332442829815590190752544 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r970 col / rDen col % 65536) + 1487303420151318906870056 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176599401517397608196965553 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_300 (col : Nat) : specialized300 col = jrNat 300 col := by
  rfl

def alphaSpecial300 (b : Nat) : Nat :=
  sumNat (fun j => (specialized300 (20*b+j) - if 300 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_300 (b : Nat) : alphaPart 300 b = alphaSpecial300 b := by
  unfold alphaPart alphaSpecial300
  simp only [specialized_correct_300]

theorem alpha_part_300_0 : alphaPart 300 0 = 4471702594030159384293742 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_1 : alphaPart 300 1 = 6077824936031829979955753 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_2 : alphaPart 300 2 = 4991666810367220046914666 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_3 : alphaPart 300 3 = 4834356103870886214193773 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_4 : alphaPart 300 4 = 6506003219642281397650605 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_5 : alphaPart 300 5 = 6336872928941172213735699 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_6 : alphaPart 300 6 = 5821472248531094707491216 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_7 : alphaPart 300 7 = 5682756296284161163615574 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_8 : alphaPart 300 8 = 5276485535937521008113511 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_9 : alphaPart 300 9 = 7601189572248974638766351 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_10 : alphaPart 300 10 = 4291582289614567215877381 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_11 : alphaPart 300 11 = 6861162555311143525670235 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_12 : alphaPart 300 12 = 4670459046582084275343535 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_13 : alphaPart 300 13 = 5455573374923090817913934 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_14 : alphaPart 300 14 = 5528907383112344567250344 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_15 : alphaPart 300 15 = 5578590616867008154620459 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_16 : alphaPart 300 16 = 4210906114024849311448634 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_17 : alphaPart 300 17 = 6459230693736076198447332 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_18 : alphaPart 300 18 = 5634676448347035619351533 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_19 : alphaPart 300 19 = 4414602844698423865909825 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_20 : alphaPart 300 20 = 6862301029838301760918233 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_21 : alphaPart 300 21 = 5064423838509686884247288 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_22 : alphaPart 300 22 = 5446480611551108461819717 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_23 : alphaPart 300 23 = 4105845896952109322386273 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_24 : alphaPart 300 24 = 5385785247768894181231423 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_25 : alphaPart 300 25 = 5320325254737210440228690 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_26 : alphaPart 300 26 = 5209766407130021056892553 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_27 : alphaPart 300 27 = 5717993688373465965708335 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_28 : alphaPart 300 28 = 5259323301054485457967507 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_29 : alphaPart 300 29 = 5742499097409770629334174 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_30 : alphaPart 300 30 = 5545162604553325118298309 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_31 : alphaPart 300 31 = 5489069144767626616001953 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_32 : alphaPart 300 32 = 4258830166432193068009786 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_33 : alphaPart 300 33 = 5091291866690103344323476 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_34 : alphaPart 300 34 = 5770049980648876496505102 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_35 : alphaPart 300 35 = 5865728353707203423852640 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_36 : alphaPart 300 36 = 8391568349165826609091302 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_37 : alphaPart 300 37 = 5508675950712147081537152 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_38 : alphaPart 300 38 = 5764200166384405497214720 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_39 : alphaPart 300 39 = 4802907593055944331765198 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_40 : alphaPart 300 40 = 4344017494267138745757183 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_41 : alphaPart 300 41 = 5102766025645651123008616 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_42 : alphaPart 300 42 = 5173123254370086742880769 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_43 : alphaPart 300 43 = 5479034401775981219060763 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_44 : alphaPart 300 44 = 5587804146220597016214061 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_45 : alphaPart 300 45 = 6317663043123785160794579 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_46 : alphaPart 300 46 = 6160670853310079791171668 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_47 : alphaPart 300 47 = 6210943373585004372079251 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_48 : alphaPart 300 48 = 4592968999834833097342072 := by
  rw [alpha_special_eq_300]
  decide +kernel
theorem alpha_part_300_49 : alphaPart 300 49 = 5342279657629011721236001 := by
  rw [alpha_special_eq_300]
  decide +kernel

def alphaValues300 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4471702594030159384293742 else (if b < 2 then 6077824936031829979955753 else 4991666810367220046914666)) else (if b < 4 then 4834356103870886214193773 else (if b < 5 then 6506003219642281397650605 else 6336872928941172213735699))) else (if b < 9 then (if b < 7 then 5821472248531094707491216 else (if b < 8 then 5682756296284161163615574 else 5276485535937521008113511)) else (if b < 10 then 7601189572248974638766351 else (if b < 11 then 4291582289614567215877381 else 6861162555311143525670235)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4670459046582084275343535 else (if b < 14 then 5455573374923090817913934 else 5528907383112344567250344)) else (if b < 16 then 5578590616867008154620459 else (if b < 17 then 4210906114024849311448634 else 6459230693736076198447332))) else (if b < 21 then (if b < 19 then 5634676448347035619351533 else (if b < 20 then 4414602844698423865909825 else 6862301029838301760918233)) else (if b < 23 then (if b < 22 then 5064423838509686884247288 else 5446480611551108461819717) else (if b < 24 then 4105845896952109322386273 else 5385785247768894181231423))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5320325254737210440228690 else (if b < 27 then 5209766407130021056892553 else 5717993688373465965708335)) else (if b < 29 then 5259323301054485457967507 else (if b < 30 then 5742499097409770629334174 else 5545162604553325118298309))) else (if b < 34 then (if b < 32 then 5489069144767626616001953 else (if b < 33 then 4258830166432193068009786 else 5091291866690103344323476)) else (if b < 35 then 5770049980648876496505102 else (if b < 36 then 5865728353707203423852640 else 8391568349165826609091302)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5508675950712147081537152 else (if b < 39 then 5764200166384405497214720 else 4802907593055944331765198)) else (if b < 41 then 4344017494267138745757183 else (if b < 42 then 5102766025645651123008616 else 5173123254370086742880769))) else (if b < 46 then (if b < 44 then 5479034401775981219060763 else (if b < 45 then 5587804146220597016214061 else 6317663043123785160794579)) else (if b < 48 then (if b < 47 then 6160670853310079791171668 else 6210943373585004372079251) else (if b < 49 then 4592968999834833097342072 else 5342279657629011721236001))))))

theorem alpha_row_300 : alphaRow 300 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 300 380000000000000000000000000 alphaValues300
  · intro b
    fin_cases b
    · exact alpha_part_300_0
    · exact alpha_part_300_1
    · exact alpha_part_300_2
    · exact alpha_part_300_3
    · exact alpha_part_300_4
    · exact alpha_part_300_5
    · exact alpha_part_300_6
    · exact alpha_part_300_7
    · exact alpha_part_300_8
    · exact alpha_part_300_9
    · exact alpha_part_300_10
    · exact alpha_part_300_11
    · exact alpha_part_300_12
    · exact alpha_part_300_13
    · exact alpha_part_300_14
    · exact alpha_part_300_15
    · exact alpha_part_300_16
    · exact alpha_part_300_17
    · exact alpha_part_300_18
    · exact alpha_part_300_19
    · exact alpha_part_300_20
    · exact alpha_part_300_21
    · exact alpha_part_300_22
    · exact alpha_part_300_23
    · exact alpha_part_300_24
    · exact alpha_part_300_25
    · exact alpha_part_300_26
    · exact alpha_part_300_27
    · exact alpha_part_300_28
    · exact alpha_part_300_29
    · exact alpha_part_300_30
    · exact alpha_part_300_31
    · exact alpha_part_300_32
    · exact alpha_part_300_33
    · exact alpha_part_300_34
    · exact alpha_part_300_35
    · exact alpha_part_300_36
    · exact alpha_part_300_37
    · exact alpha_part_300_38
    · exact alpha_part_300_39
    · exact alpha_part_300_40
    · exact alpha_part_300_41
    · exact alpha_part_300_42
    · exact alpha_part_300_43
    · exact alpha_part_300_44
    · exact alpha_part_300_45
    · exact alpha_part_300_46
    · exact alpha_part_300_47
    · exact alpha_part_300_48
    · exact alpha_part_300_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
