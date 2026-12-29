module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized846 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177396672020146972673920442 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_846 (col : Nat) : specialized846 col = jrNat 846 col := by
  rfl

def alphaSpecial846 (b : Nat) : Nat :=
  sumNat (fun j => (specialized846 (20*b+j) - if 846 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_846 (b : Nat) : alphaPart 846 b = alphaSpecial846 b := by
  unfold alphaPart alphaSpecial846
  simp only [specialized_correct_846]

theorem alpha_part_846_0 : alphaPart 846 0 = 4868420861316939354544726 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_1 : alphaPart 846 1 = 3849624157419242027252438 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_2 : alphaPart 846 2 = 4266238876574952169711616 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_3 : alphaPart 846 3 = 4699505253763037210936431 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_4 : alphaPart 846 4 = 5034738765499007818592537 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_5 : alphaPart 846 5 = 5104980548782604586611363 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_6 : alphaPart 846 6 = 5678130046385259670656062 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_7 : alphaPart 846 7 = 5126524079725305037123126 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_8 : alphaPart 846 8 = 5377759812006437885736220 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_9 : alphaPart 846 9 = 4948860100146413931328071 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_10 : alphaPart 846 10 = 4611962986713225675550397 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_11 : alphaPart 846 11 = 3476825175710939926955229 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_12 : alphaPart 846 12 = 3092533907797854551855254 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_13 : alphaPart 846 13 = 4137654248759186047044304 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_14 : alphaPart 846 14 = 4774660673101703199190976 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_15 : alphaPart 846 15 = 5205678902795336991357185 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_16 : alphaPart 846 16 = 3937658954942691343088702 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_17 : alphaPart 846 17 = 5342254017840663896685450 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_18 : alphaPart 846 18 = 4892767827391335730712975 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_19 : alphaPart 846 19 = 4979282991174063924183510 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_20 : alphaPart 846 20 = 4101668975141217393192627 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_21 : alphaPart 846 21 = 5906293122264212703029143 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_22 : alphaPart 846 22 = 5052643689509860143260317 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_23 : alphaPart 846 23 = 6136749721896110469968733 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_24 : alphaPart 846 24 = 5464861843866931819180509 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_25 : alphaPart 846 25 = 5110669729057818294420427 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_26 : alphaPart 846 26 = 5006578825291047798562223 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_27 : alphaPart 846 27 = 5534498510550319700721028 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_28 : alphaPart 846 28 = 5661734257298584535037275 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_29 : alphaPart 846 29 = 4096548529555302163497497 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_30 : alphaPart 846 30 = 5163415874963472387498881 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_31 : alphaPart 846 31 = 4417521056609763926190468 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_32 : alphaPart 846 32 = 6576255365793574511110193 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_33 : alphaPart 846 33 = 3720814766071168629680833 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_34 : alphaPart 846 34 = 4238526027254387201175324 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_35 : alphaPart 846 35 = 5099839575893610896526305 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_36 : alphaPart 846 36 = 5949774382402697201791562 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_37 : alphaPart 846 37 = 5614117412463952973890134 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_38 : alphaPart 846 38 = 6063128971334534431810417 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_39 : alphaPart 846 39 = 4379169816036015937085046 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_40 : alphaPart 846 40 = 5614798873209669539794190 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_41 : alphaPart 846 41 = 3877266123147609066910681 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_42 : alphaPart 846 42 = 4148327134975101143245491 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_43 : alphaPart 846 43 = 4246905171357691297775667 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_44 : alphaPart 846 44 = 4263694860622758865289689 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_45 : alphaPart 846 45 = 5466518189596439867389615 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_46 : alphaPart 846 46 = 6174496462668047337796950 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_47 : alphaPart 846 47 = 5225352965625616607386351 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_48 : alphaPart 846 48 = 4864165689876326572371275 := by
  rw [alpha_special_eq_846]
  decide +kernel
theorem alpha_part_846_49 : alphaPart 846 49 = 5529586617368960017655644 := by
  rw [alpha_special_eq_846]
  decide +kernel

def alphaValues846 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4868420861316939354544726 else (if b < 2 then 3849624157419242027252438 else 4266238876574952169711616)) else (if b < 4 then 4699505253763037210936431 else (if b < 5 then 5034738765499007818592537 else 5104980548782604586611363))) else (if b < 9 then (if b < 7 then 5678130046385259670656062 else (if b < 8 then 5126524079725305037123126 else 5377759812006437885736220)) else (if b < 10 then 4948860100146413931328071 else (if b < 11 then 4611962986713225675550397 else 3476825175710939926955229)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3092533907797854551855254 else (if b < 14 then 4137654248759186047044304 else 4774660673101703199190976)) else (if b < 16 then 5205678902795336991357185 else (if b < 17 then 3937658954942691343088702 else 5342254017840663896685450))) else (if b < 21 then (if b < 19 then 4892767827391335730712975 else (if b < 20 then 4979282991174063924183510 else 4101668975141217393192627)) else (if b < 23 then (if b < 22 then 5906293122264212703029143 else 5052643689509860143260317) else (if b < 24 then 6136749721896110469968733 else 5464861843866931819180509))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5110669729057818294420427 else (if b < 27 then 5006578825291047798562223 else 5534498510550319700721028)) else (if b < 29 then 5661734257298584535037275 else (if b < 30 then 4096548529555302163497497 else 5163415874963472387498881))) else (if b < 34 then (if b < 32 then 4417521056609763926190468 else (if b < 33 then 6576255365793574511110193 else 3720814766071168629680833)) else (if b < 35 then 4238526027254387201175324 else (if b < 36 then 5099839575893610896526305 else 5949774382402697201791562)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5614117412463952973890134 else (if b < 39 then 6063128971334534431810417 else 4379169816036015937085046)) else (if b < 41 then 5614798873209669539794190 else (if b < 42 then 3877266123147609066910681 else 4148327134975101143245491))) else (if b < 46 then (if b < 44 then 4246905171357691297775667 else (if b < 45 then 4263694860622758865289689 else 5466518189596439867389615)) else (if b < 48 then (if b < 47 then 6174496462668047337796950 else 5225352965625616607386351) else (if b < 49 then 4864165689876326572371275 else 5529586617368960017655644))))))

theorem alpha_row_846 : alphaRow 846 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 846 380000000000000000000000000 alphaValues846
  · intro b
    fin_cases b
    · exact alpha_part_846_0
    · exact alpha_part_846_1
    · exact alpha_part_846_2
    · exact alpha_part_846_3
    · exact alpha_part_846_4
    · exact alpha_part_846_5
    · exact alpha_part_846_6
    · exact alpha_part_846_7
    · exact alpha_part_846_8
    · exact alpha_part_846_9
    · exact alpha_part_846_10
    · exact alpha_part_846_11
    · exact alpha_part_846_12
    · exact alpha_part_846_13
    · exact alpha_part_846_14
    · exact alpha_part_846_15
    · exact alpha_part_846_16
    · exact alpha_part_846_17
    · exact alpha_part_846_18
    · exact alpha_part_846_19
    · exact alpha_part_846_20
    · exact alpha_part_846_21
    · exact alpha_part_846_22
    · exact alpha_part_846_23
    · exact alpha_part_846_24
    · exact alpha_part_846_25
    · exact alpha_part_846_26
    · exact alpha_part_846_27
    · exact alpha_part_846_28
    · exact alpha_part_846_29
    · exact alpha_part_846_30
    · exact alpha_part_846_31
    · exact alpha_part_846_32
    · exact alpha_part_846_33
    · exact alpha_part_846_34
    · exact alpha_part_846_35
    · exact alpha_part_846_36
    · exact alpha_part_846_37
    · exact alpha_part_846_38
    · exact alpha_part_846_39
    · exact alpha_part_846_40
    · exact alpha_part_846_41
    · exact alpha_part_846_42
    · exact alpha_part_846_43
    · exact alpha_part_846_44
    · exact alpha_part_846_45
    · exact alpha_part_846_46
    · exact alpha_part_846_47
    · exact alpha_part_846_48
    · exact alpha_part_846_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
