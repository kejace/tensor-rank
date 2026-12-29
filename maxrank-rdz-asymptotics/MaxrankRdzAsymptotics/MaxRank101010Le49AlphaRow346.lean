module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized346 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r494 col / rDen col % 65536) + 1255194742930247604383880 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r504 col / rDen col % 65536) + 1227156839469556065525746 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r514 col / rDen col % 65536) + 1294946170906719861392674 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r524 col / rDen col % 65536) + 1248172814723527521136690 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r534 col / rDen col % 65536) + 1218371908984807276623715 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r544 col / rDen col % 65536) + 1425640516390062391125351 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r554 col / rDen col % 65536) + 1291440431201404568875264 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r564 col / rDen col % 65536) + 1070206262323242511966748 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r574 col / rDen col % 65536) + 1130697308582933422443976 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r584 col / rDen col % 65536) + 1145716280307229214596432 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r594 col / rDen col % 65536) + 1267088350253398112396812 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r604 col / rDen col % 65536) + 1627628752658099773925314 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r614 col / rDen col % 65536) + 1177975287753796582384641 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r624 col / rDen col % 65536) + 1165857047835201818233078 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r634 col / rDen col % 65536) + 1236670557582155652838651 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r644 col / rDen col % 65536) + 1195129378725185663942791 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r654 col / rDen col % 65536) + 1164258426566785349316496 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r664 col / rDen col % 65536) + 1261564480930528210111091 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r674 col / rDen col % 65536) + 1167151165153194112016718 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r684 col / rDen col % 65536) + 1204830891280858486919176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r694 col / rDen col % 65536) + 1761251964063468529096786 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r704 col / rDen col % 65536) + 1157966512392538988662135 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r714 col / rDen col % 65536) + 1211647818155199941064770 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r724 col / rDen col % 65536) + 1208205697167736505524025 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r734 col / rDen col % 65536) + 1235719072762110614413744 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r744 col / rDen col % 65536) + 1287321785436228936402352 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r754 col / rDen col % 65536) + 1191806835490956595008298 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r764 col / rDen col % 65536) + 1225083674923981899392555 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r774 col / rDen col % 65536) + 1238673247097851665734383 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r784 col / rDen col % 65536) + 575695561345271569260072 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r794 col / rDen col % 65536) + 1186979787336271144182412 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r804 col / rDen col % 65536) + 1352238624496485650997224 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r814 col / rDen col % 65536) + 1197029961618973246292056 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r824 col / rDen col % 65536) + 1239922129696042028370470 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r834 col / rDen col % 65536) + 1235513695569597852800783 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r844 col / rDen col % 65536) + 1193778432703495301375175 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r854 col / rDen col % 65536) + 1182492876480109609434260 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r864 col / rDen col % 65536) + 1273590396931856222903036 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r874 col / rDen col % 65536) + 1184315318323626524873548 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r884 col / rDen col % 65536) + 1205023334815336145856570 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r894 col / rDen col % 65536) + 1185646204008309478234051 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r904 col / rDen col % 65536) + 1187788443145774754720549 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r914 col / rDen col % 65536) + 1188124106119013969634086 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r924 col / rDen col % 65536) + 1263757098395142381735844 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r934 col / rDen col % 65536) + 1236488067776066637540628 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r944 col / rDen col % 65536) + 1210081607596910598272608 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r954 col / rDen col % 65536) + 1430078823330426886703010 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r964 col / rDen col % 65536) + 1234578086580989843524984 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r974 col / rDen col % 65536) + 1205570237838487255862894 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178778643292890101694785808 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_346 (col : Nat) : specialized346 col = jrNat 346 col := by
  rfl

def alphaSpecial346 (b : Nat) : Nat :=
  sumNat (fun j => (specialized346 (20*b+j) - if 346 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_346 (b : Nat) : alphaPart 346 b = alphaSpecial346 b := by
  unfold alphaPart alphaSpecial346
  simp only [specialized_correct_346]

theorem alpha_part_346_0 : alphaPart 346 0 = 8730264705132621358099086 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_1 : alphaPart 346 1 = 8602607137597205167651632 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_2 : alphaPart 346 2 = 7363152485649013422467340 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_3 : alphaPart 346 3 = 8072907360851674837646280 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_4 : alphaPart 346 4 = 5675955419594569642515679 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_5 : alphaPart 346 5 = 6825212412932606695861170 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_6 : alphaPart 346 6 = 7824328649891296915829914 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_7 : alphaPart 346 7 = 7268840556493378786114751 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_8 : alphaPart 346 8 = 7341879328817741449462207 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_9 : alphaPart 346 9 = 6624665072027439258236053 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_10 : alphaPart 346 10 = 7919762177438996387186992 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_11 : alphaPart 346 11 = 7465676448945934042173213 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_12 : alphaPart 346 12 = 8307620459920217289705625 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_13 : alphaPart 346 13 = 6981974953733604331201453 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_14 : alphaPart 346 14 = 5876573506563538248604653 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_15 : alphaPart 346 15 = 7665086328422372431538512 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_16 : alphaPart 346 16 = 5648645902300641475676356 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_17 : alphaPart 346 17 = 8149852372567087347709028 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_18 : alphaPart 346 18 = 7516310823021729223905944 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_19 : alphaPart 346 19 = 7547614662047793109485683 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_20 : alphaPart 346 20 = 6235136852637209486338708 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_21 : alphaPart 346 21 = 5871640268740852138977556 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_22 : alphaPart 346 22 = 5736243779741575908042181 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_23 : alphaPart 346 23 = 5516374450668449286006482 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_24 : alphaPart 346 24 = 5005697064609310470012478 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_25 : alphaPart 346 25 = 6714668590266255588367788 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_26 : alphaPart 346 26 = 7628111010977817162298841 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_27 : alphaPart 346 27 = 7197700207466106143837558 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_28 : alphaPart 346 28 = 5127040601404167772765127 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_29 : alphaPart 346 29 = 6230075475585770500486674 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_30 : alphaPart 346 30 = 6246881660398724563432576 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_31 : alphaPart 346 31 = 8296185411824534578577965 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_32 : alphaPart 346 32 = 9146648721722173793148597 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_33 : alphaPart 346 33 = 5616569636511745007879498 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_34 : alphaPart 346 34 = 8108588437204290509117190 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_35 : alphaPart 346 35 = 5865165330565774025605313 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_36 : alphaPart 346 36 = 6317869291212825461047404 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_37 : alphaPart 346 37 = 8495500346386763234945729 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_38 : alphaPart 346 38 = 6907399486238208063211093 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_39 : alphaPart 346 39 = 5430950006223229205953161 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_40 : alphaPart 346 40 = 7331056707856229200346105 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_41 : alphaPart 346 41 = 7406496905538017081629004 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_42 : alphaPart 346 42 = 8082188840786502492063601 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_43 : alphaPart 346 43 = 8523058123644645587118637 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_44 : alphaPart 346 44 = 7170960889993798569536260 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_45 : alphaPart 346 45 = 7399949295269749215707382 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_46 : alphaPart 346 46 = 6037790648846768303591602 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_47 : alphaPart 346 47 = 7760359896693842491999485 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_48 : alphaPart 346 48 = 5294703394693424762034892 := by
  rw [alpha_special_eq_346]
  decide +kernel
theorem alpha_part_346_49 : alphaPart 346 49 = 7411391290551096354902339 := by
  rw [alpha_special_eq_346]
  decide +kernel

def alphaValues346 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8730264705132621358099086 else (if b < 2 then 8602607137597205167651632 else 7363152485649013422467340)) else (if b < 4 then 8072907360851674837646280 else (if b < 5 then 5675955419594569642515679 else 6825212412932606695861170))) else (if b < 9 then (if b < 7 then 7824328649891296915829914 else (if b < 8 then 7268840556493378786114751 else 7341879328817741449462207)) else (if b < 10 then 6624665072027439258236053 else (if b < 11 then 7919762177438996387186992 else 7465676448945934042173213)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8307620459920217289705625 else (if b < 14 then 6981974953733604331201453 else 5876573506563538248604653)) else (if b < 16 then 7665086328422372431538512 else (if b < 17 then 5648645902300641475676356 else 8149852372567087347709028))) else (if b < 21 then (if b < 19 then 7516310823021729223905944 else (if b < 20 then 7547614662047793109485683 else 6235136852637209486338708)) else (if b < 23 then (if b < 22 then 5871640268740852138977556 else 5736243779741575908042181) else (if b < 24 then 5516374450668449286006482 else 5005697064609310470012478))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6714668590266255588367788 else (if b < 27 then 7628111010977817162298841 else 7197700207466106143837558)) else (if b < 29 then 5127040601404167772765127 else (if b < 30 then 6230075475585770500486674 else 6246881660398724563432576))) else (if b < 34 then (if b < 32 then 8296185411824534578577965 else (if b < 33 then 9146648721722173793148597 else 5616569636511745007879498)) else (if b < 35 then 8108588437204290509117190 else (if b < 36 then 5865165330565774025605313 else 6317869291212825461047404)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8495500346386763234945729 else (if b < 39 then 6907399486238208063211093 else 5430950006223229205953161)) else (if b < 41 then 7331056707856229200346105 else (if b < 42 then 7406496905538017081629004 else 8082188840786502492063601))) else (if b < 46 then (if b < 44 then 8523058123644645587118637 else (if b < 45 then 7170960889993798569536260 else 7399949295269749215707382)) else (if b < 48 then (if b < 47 then 6037790648846768303591602 else 7760359896693842491999485) else (if b < 49 then 5294703394693424762034892 else 7411391290551096354902339))))))

theorem alpha_row_346 : alphaRow 346 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 346 380000000000000000000000000 alphaValues346
  · intro b
    fin_cases b
    · exact alpha_part_346_0
    · exact alpha_part_346_1
    · exact alpha_part_346_2
    · exact alpha_part_346_3
    · exact alpha_part_346_4
    · exact alpha_part_346_5
    · exact alpha_part_346_6
    · exact alpha_part_346_7
    · exact alpha_part_346_8
    · exact alpha_part_346_9
    · exact alpha_part_346_10
    · exact alpha_part_346_11
    · exact alpha_part_346_12
    · exact alpha_part_346_13
    · exact alpha_part_346_14
    · exact alpha_part_346_15
    · exact alpha_part_346_16
    · exact alpha_part_346_17
    · exact alpha_part_346_18
    · exact alpha_part_346_19
    · exact alpha_part_346_20
    · exact alpha_part_346_21
    · exact alpha_part_346_22
    · exact alpha_part_346_23
    · exact alpha_part_346_24
    · exact alpha_part_346_25
    · exact alpha_part_346_26
    · exact alpha_part_346_27
    · exact alpha_part_346_28
    · exact alpha_part_346_29
    · exact alpha_part_346_30
    · exact alpha_part_346_31
    · exact alpha_part_346_32
    · exact alpha_part_346_33
    · exact alpha_part_346_34
    · exact alpha_part_346_35
    · exact alpha_part_346_36
    · exact alpha_part_346_37
    · exact alpha_part_346_38
    · exact alpha_part_346_39
    · exact alpha_part_346_40
    · exact alpha_part_346_41
    · exact alpha_part_346_42
    · exact alpha_part_346_43
    · exact alpha_part_346_44
    · exact alpha_part_346_45
    · exact alpha_part_346_46
    · exact alpha_part_346_47
    · exact alpha_part_346_48
    · exact alpha_part_346_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
