module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized303 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r490 col / rDen col % 65536) + 1332146429967687897530936 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r500 col / rDen col % 65536) + 1172606933250230902486360 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r510 col / rDen col % 65536) + 1180953699772421003691478 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r520 col / rDen col % 65536) + 1187108551386731399407177 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r530 col / rDen col % 65536) + 1194414746711157561194827 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r540 col / rDen col % 65536) + 1282872714644180187446976 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r550 col / rDen col % 65536) + 1302720169381351759649920 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r560 col / rDen col % 65536) + 1113918848779254395866222 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r570 col / rDen col % 65536) + 1078064075781940073461756 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r580 col / rDen col % 65536) + 1167130012897240347660418 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r590 col / rDen col % 65536) + 1133186296168081979704636 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r600 col / rDen col % 65536) + 1284597250896592461856380 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r610 col / rDen col % 65536) + 1224633231060755730436191 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r620 col / rDen col % 65536) + 1011019138063842900032499 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r630 col / rDen col % 65536) + 1173677592653774588464996 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r640 col / rDen col % 65536) + 1449481812034021914253432 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r650 col / rDen col % 65536) + 1163868471343178254163596 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r660 col / rDen col % 65536) + 1184713690096058099018416 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r670 col / rDen col % 65536) + 1180332098322808414692464 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r680 col / rDen col % 65536) + 1209523778040086496656584 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r690 col / rDen col % 65536) + 1178684649042694996566442 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r700 col / rDen col % 65536) + 1309394982268725307329160 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r710 col / rDen col % 65536) + 1210517827558653629505018 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r720 col / rDen col % 65536) + 1211708525450699204993687 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r730 col / rDen col % 65536) + 1231197566401773626154541 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r740 col / rDen col % 65536) + 1293277188158981278233232 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r750 col / rDen col % 65536) + 1349194554309328607619190 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r760 col / rDen col % 65536) + 1203100941933409543684587 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r770 col / rDen col % 65536) + 1141749769316864222675494 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r780 col / rDen col % 65536) + 1194883166492850822823008 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r790 col / rDen col % 65536) + 1213627716413696779045303 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r800 col / rDen col % 65536) + 1253383412989145606021480 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r810 col / rDen col % 65536) + 1206683681908245141664216 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r820 col / rDen col % 65536) + 1186050137096957309196082 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r830 col / rDen col % 65536) + 1105004027517389080738720 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r840 col / rDen col % 65536) + 1175276602186905090393852 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r850 col / rDen col % 65536) + 1228972283680446755640912 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r860 col / rDen col % 65536) + 1241333276466980201132211 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r870 col / rDen col % 65536) + 1075655055967176160734829 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r880 col / rDen col % 65536) + 1104065648872981662691088 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r890 col / rDen col % 65536) + 1146243242274655043505426 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r900 col / rDen col % 65536) + 1236004691691910171901764 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r910 col / rDen col % 65536) + 1243595487921509171186031 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r920 col / rDen col % 65536) + 1160476031472796097975132 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r930 col / rDen col % 65536) + 1176609991028791229460082 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r940 col / rDen col % 65536) + 1248535292542640617958734 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r950 col / rDen col % 65536) + 1183027412648901820973963 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r960 col / rDen col % 65536) + 1332442829815590190752544 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r970 col / rDen col % 65536) + 1487303420151318906870056 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177024371723435609484401208 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_303 (col : Nat) : specialized303 col = jrNat 303 col := by
  rfl

def alphaSpecial303 (b : Nat) : Nat :=
  sumNat (fun j => (specialized303 (20*b+j) - if 303 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_303 (b : Nat) : alphaPart 303 b = alphaSpecial303 b := by
  unfold alphaPart alphaSpecial303
  simp only [specialized_correct_303]

theorem alpha_part_303_0 : alphaPart 303 0 = 6076885214230358381840421 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_1 : alphaPart 303 1 = 6724240561260324661544183 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_2 : alphaPart 303 2 = 5813664225824599197827796 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_3 : alphaPart 303 3 = 4575640967083188786258731 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_4 : alphaPart 303 4 = 5761400524811465362797069 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_5 : alphaPart 303 5 = 5111799125505081982212462 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_6 : alphaPart 303 6 = 5462334509471827980732934 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_7 : alphaPart 303 7 = 5376950065362397746879767 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_8 : alphaPart 303 8 = 6359506427167076826243129 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_9 : alphaPart 303 9 = 6686175298387420260950481 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_10 : alphaPart 303 10 = 6773713502356287747270418 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_11 : alphaPart 303 11 = 4776545423015586895150947 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_12 : alphaPart 303 12 = 6081773141003638445932627 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_13 : alphaPart 303 13 = 4225559401858568250054722 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_14 : alphaPart 303 14 = 5538656847872654627210215 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_15 : alphaPart 303 15 = 5858675071046580415946069 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_16 : alphaPart 303 16 = 5186522634469040233847612 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_17 : alphaPart 303 17 = 5669238680683312564439673 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_18 : alphaPart 303 18 = 7116294504313423040203736 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_19 : alphaPart 303 19 = 5917959909754426888631073 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_20 : alphaPart 303 20 = 5313680527165247995844700 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_21 : alphaPart 303 21 = 5754235977258691248340878 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_22 : alphaPart 303 22 = 5996381525345693191711214 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_23 : alphaPart 303 23 = 5212806205023047440926757 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_24 : alphaPart 303 24 = 4821356922531004660505007 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_25 : alphaPart 303 25 = 8571332692220481830003074 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_26 : alphaPart 303 26 = 5842932370916873581220660 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_27 : alphaPart 303 27 = 6519015958822889632865565 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_28 : alphaPart 303 28 = 5714146975922582406299717 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_29 : alphaPart 303 29 = 5122180249392505353145157 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_30 : alphaPart 303 30 = 6197730520718752347871715 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_31 : alphaPart 303 31 = 6364093017240144613962294 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_32 : alphaPart 303 32 = 8414093802659172811709388 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_33 : alphaPart 303 33 = 6225463052506048703931555 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_34 : alphaPart 303 34 = 6258153426871206977607259 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_35 : alphaPart 303 35 = 6633093969745987642114083 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_36 : alphaPart 303 36 = 4172943788090348803952194 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_37 : alphaPart 303 37 = 7499637925487142041062234 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_38 : alphaPart 303 38 = 4419505089995578429336151 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_39 : alphaPart 303 39 = 4194962494204786326461523 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_40 : alphaPart 303 40 = 5193691572371279224513856 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_41 : alphaPart 303 41 = 5892948991581327932726773 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_42 : alphaPart 303 42 = 6627619792425952396341544 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_43 : alphaPart 303 43 = 6492838475496777983531280 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_44 : alphaPart 303 44 = 7766564580238568651762671 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_45 : alphaPart 303 45 = 5549694091616982845017658 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_46 : alphaPart 303 46 = 6105288298008027642787989 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_47 : alphaPart 303 47 = 6740610152235809517808989 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_48 : alphaPart 303 48 = 4545557656101265362674859 := by
  rw [alpha_special_eq_303]
  decide +kernel
theorem alpha_part_303_49 : alphaPart 303 49 = 7166979215924701637433762 := by
  rw [alpha_special_eq_303]
  decide +kernel

def alphaValues303 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6076885214230358381840421 else (if b < 2 then 6724240561260324661544183 else 5813664225824599197827796)) else (if b < 4 then 4575640967083188786258731 else (if b < 5 then 5761400524811465362797069 else 5111799125505081982212462))) else (if b < 9 then (if b < 7 then 5462334509471827980732934 else (if b < 8 then 5376950065362397746879767 else 6359506427167076826243129)) else (if b < 10 then 6686175298387420260950481 else (if b < 11 then 6773713502356287747270418 else 4776545423015586895150947)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6081773141003638445932627 else (if b < 14 then 4225559401858568250054722 else 5538656847872654627210215)) else (if b < 16 then 5858675071046580415946069 else (if b < 17 then 5186522634469040233847612 else 5669238680683312564439673))) else (if b < 21 then (if b < 19 then 7116294504313423040203736 else (if b < 20 then 5917959909754426888631073 else 5313680527165247995844700)) else (if b < 23 then (if b < 22 then 5754235977258691248340878 else 5996381525345693191711214) else (if b < 24 then 5212806205023047440926757 else 4821356922531004660505007))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8571332692220481830003074 else (if b < 27 then 5842932370916873581220660 else 6519015958822889632865565)) else (if b < 29 then 5714146975922582406299717 else (if b < 30 then 5122180249392505353145157 else 6197730520718752347871715))) else (if b < 34 then (if b < 32 then 6364093017240144613962294 else (if b < 33 then 8414093802659172811709388 else 6225463052506048703931555)) else (if b < 35 then 6258153426871206977607259 else (if b < 36 then 6633093969745987642114083 else 4172943788090348803952194)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7499637925487142041062234 else (if b < 39 then 4419505089995578429336151 else 4194962494204786326461523)) else (if b < 41 then 5193691572371279224513856 else (if b < 42 then 5892948991581327932726773 else 6627619792425952396341544))) else (if b < 46 then (if b < 44 then 6492838475496777983531280 else (if b < 45 then 7766564580238568651762671 else 5549694091616982845017658)) else (if b < 48 then (if b < 47 then 6105288298008027642787989 else 6740610152235809517808989) else (if b < 49 then 4545557656101265362674859 else 7166979215924701637433762))))))

theorem alpha_row_303 : alphaRow 303 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 303 380000000000000000000000000 alphaValues303
  · intro b
    fin_cases b
    · exact alpha_part_303_0
    · exact alpha_part_303_1
    · exact alpha_part_303_2
    · exact alpha_part_303_3
    · exact alpha_part_303_4
    · exact alpha_part_303_5
    · exact alpha_part_303_6
    · exact alpha_part_303_7
    · exact alpha_part_303_8
    · exact alpha_part_303_9
    · exact alpha_part_303_10
    · exact alpha_part_303_11
    · exact alpha_part_303_12
    · exact alpha_part_303_13
    · exact alpha_part_303_14
    · exact alpha_part_303_15
    · exact alpha_part_303_16
    · exact alpha_part_303_17
    · exact alpha_part_303_18
    · exact alpha_part_303_19
    · exact alpha_part_303_20
    · exact alpha_part_303_21
    · exact alpha_part_303_22
    · exact alpha_part_303_23
    · exact alpha_part_303_24
    · exact alpha_part_303_25
    · exact alpha_part_303_26
    · exact alpha_part_303_27
    · exact alpha_part_303_28
    · exact alpha_part_303_29
    · exact alpha_part_303_30
    · exact alpha_part_303_31
    · exact alpha_part_303_32
    · exact alpha_part_303_33
    · exact alpha_part_303_34
    · exact alpha_part_303_35
    · exact alpha_part_303_36
    · exact alpha_part_303_37
    · exact alpha_part_303_38
    · exact alpha_part_303_39
    · exact alpha_part_303_40
    · exact alpha_part_303_41
    · exact alpha_part_303_42
    · exact alpha_part_303_43
    · exact alpha_part_303_44
    · exact alpha_part_303_45
    · exact alpha_part_303_46
    · exact alpha_part_303_47
    · exact alpha_part_303_48
    · exact alpha_part_303_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
