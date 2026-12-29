module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized308 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r490 col / rDen col % 65536) + 1332146429967687897530936 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r500 col / rDen col % 65536) + 1172606933250230902486360 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r510 col / rDen col % 65536) + 1180953699772421003691478 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r520 col / rDen col % 65536) + 1187108551386731399407177 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r530 col / rDen col % 65536) + 1194414746711157561194827 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r540 col / rDen col % 65536) + 1282872714644180187446976 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r550 col / rDen col % 65536) + 1302720169381351759649920 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r560 col / rDen col % 65536) + 1113918848779254395866222 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r570 col / rDen col % 65536) + 1078064075781940073461756 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r580 col / rDen col % 65536) + 1167130012897240347660418 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r590 col / rDen col % 65536) + 1133186296168081979704636 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r600 col / rDen col % 65536) + 1284597250896592461856380 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r610 col / rDen col % 65536) + 1224633231060755730436191 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r620 col / rDen col % 65536) + 1011019138063842900032499 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r630 col / rDen col % 65536) + 1173677592653774588464996 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r640 col / rDen col % 65536) + 1449481812034021914253432 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r650 col / rDen col % 65536) + 1163868471343178254163596 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r660 col / rDen col % 65536) + 1184713690096058099018416 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r670 col / rDen col % 65536) + 1180332098322808414692464 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r680 col / rDen col % 65536) + 1209523778040086496656584 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r690 col / rDen col % 65536) + 1178684649042694996566442 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r700 col / rDen col % 65536) + 1309394982268725307329160 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r710 col / rDen col % 65536) + 1210517827558653629505018 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r720 col / rDen col % 65536) + 1211708525450699204993687 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r730 col / rDen col % 65536) + 1231197566401773626154541 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r740 col / rDen col % 65536) + 1293277188158981278233232 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r750 col / rDen col % 65536) + 1349194554309328607619190 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r760 col / rDen col % 65536) + 1203100941933409543684587 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r770 col / rDen col % 65536) + 1141749769316864222675494 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r780 col / rDen col % 65536) + 1194883166492850822823008 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r790 col / rDen col % 65536) + 1213627716413696779045303 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r800 col / rDen col % 65536) + 1253383412989145606021480 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r810 col / rDen col % 65536) + 1206683681908245141664216 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r820 col / rDen col % 65536) + 1186050137096957309196082 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r830 col / rDen col % 65536) + 1105004027517389080738720 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r840 col / rDen col % 65536) + 1175276602186905090393852 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r850 col / rDen col % 65536) + 1228972283680446755640912 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r860 col / rDen col % 65536) + 1241333276466980201132211 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r870 col / rDen col % 65536) + 1075655055967176160734829 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r880 col / rDen col % 65536) + 1104065648872981662691088 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r890 col / rDen col % 65536) + 1146243242274655043505426 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r900 col / rDen col % 65536) + 1236004691691910171901764 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r910 col / rDen col % 65536) + 1243595487921509171186031 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r920 col / rDen col % 65536) + 1160476031472796097975132 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r930 col / rDen col % 65536) + 1176609991028791229460082 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r940 col / rDen col % 65536) + 1248535292542640617958734 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r950 col / rDen col % 65536) + 1183027412648901820973963 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r960 col / rDen col % 65536) + 1332442829815590190752544 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r970 col / rDen col % 65536) + 1487303420151318906870056 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177170161348187277122022240 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_308 (col : Nat) : specialized308 col = jrNat 308 col := by
  rfl

def alphaSpecial308 (b : Nat) : Nat :=
  sumNat (fun j => (specialized308 (20*b+j) - if 308 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_308 (b : Nat) : alphaPart 308 b = alphaSpecial308 b := by
  unfold alphaPart alphaSpecial308
  simp only [specialized_correct_308]

theorem alpha_part_308_0 : alphaPart 308 0 = 8042524734786474783913330 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_1 : alphaPart 308 1 = 4836577261186997032110103 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_2 : alphaPart 308 2 = 7918560926660314021941869 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_3 : alphaPart 308 3 = 5994725740303629886212298 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_4 : alphaPart 308 4 = 6297099956551051049145878 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_5 : alphaPart 308 5 = 5522008888538053893472223 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_6 : alphaPart 308 6 = 6008488414705947813850241 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_7 : alphaPart 308 7 = 5241946605716842731433792 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_8 : alphaPart 308 8 = 6511780018102447520537859 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_9 : alphaPart 308 9 = 6156646738348648356928051 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_10 : alphaPart 308 10 = 7875556561310694876003429 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_11 : alphaPart 308 11 = 6932047565975949093422419 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_12 : alphaPart 308 12 = 4863931027370078544842109 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_13 : alphaPart 308 13 = 5623171848976477661833763 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_14 : alphaPart 308 14 = 5520975177994609029391373 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_15 : alphaPart 308 15 = 6536968025316563849688714 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_16 : alphaPart 308 16 = 4804735647559783648978540 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_17 : alphaPart 308 17 = 5113007254079933273992971 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_18 : alphaPart 308 18 = 6643130992787740913977542 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_19 : alphaPart 308 19 = 6590659637459813918074878 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_20 : alphaPart 308 20 = 7549505121612343288412817 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_21 : alphaPart 308 21 = 4274579618819949034947245 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_22 : alphaPart 308 22 = 5969068315986943190692113 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_23 : alphaPart 308 23 = 5186837477812385234368962 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_24 : alphaPart 308 24 = 6234628167803784839246561 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_25 : alphaPart 308 25 = 7211001834045305528854876 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_26 : alphaPart 308 26 = 6424662284003184810633869 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_27 : alphaPart 308 27 = 5131038794644248171989969 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_28 : alphaPart 308 28 = 7228747492049338036787617 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_29 : alphaPart 308 29 = 5738065699121336582158125 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_30 : alphaPart 308 30 = 4614075612587708704840950 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_31 : alphaPart 308 31 = 7382588721161429383149941 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_32 : alphaPart 308 32 = 5681065657744401454178791 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_33 : alphaPart 308 33 = 6846746796407618369339659 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_34 : alphaPart 308 34 = 5478815761472419913108509 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_35 : alphaPart 308 35 = 7502703293368095479767147 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_36 : alphaPart 308 36 = 4946398390000395961834110 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_37 : alphaPart 308 37 = 5588346428106946799073209 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_38 : alphaPart 308 38 = 5807034727363480331349297 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_39 : alphaPart 308 39 = 5193149293482956829609608 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_40 : alphaPart 308 40 = 5690986470970524041703350 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_41 : alphaPart 308 41 = 7074072124137550738629947 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_42 : alphaPart 308 42 = 4570323899963947102218616 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_43 : alphaPart 308 43 = 7800396289489630766867450 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_44 : alphaPart 308 44 = 4253043738240082412537216 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_45 : alphaPart 308 45 = 6893393489026807193963714 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_46 : alphaPart 308 46 = 7850231947085127997348880 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_47 : alphaPart 308 47 = 4984298299341690217504262 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_48 : alphaPart 308 48 = 5631410368917035781351148 := by
  rw [alpha_special_eq_308]
  decide +kernel
theorem alpha_part_308_49 : alphaPart 308 49 = 7740736822389009068448479 := by
  rw [alpha_special_eq_308]
  decide +kernel

def alphaValues308 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8042524734786474783913330 else (if b < 2 then 4836577261186997032110103 else 7918560926660314021941869)) else (if b < 4 then 5994725740303629886212298 else (if b < 5 then 6297099956551051049145878 else 5522008888538053893472223))) else (if b < 9 then (if b < 7 then 6008488414705947813850241 else (if b < 8 then 5241946605716842731433792 else 6511780018102447520537859)) else (if b < 10 then 6156646738348648356928051 else (if b < 11 then 7875556561310694876003429 else 6932047565975949093422419)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4863931027370078544842109 else (if b < 14 then 5623171848976477661833763 else 5520975177994609029391373)) else (if b < 16 then 6536968025316563849688714 else (if b < 17 then 4804735647559783648978540 else 5113007254079933273992971))) else (if b < 21 then (if b < 19 then 6643130992787740913977542 else (if b < 20 then 6590659637459813918074878 else 7549505121612343288412817)) else (if b < 23 then (if b < 22 then 4274579618819949034947245 else 5969068315986943190692113) else (if b < 24 then 5186837477812385234368962 else 6234628167803784839246561))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7211001834045305528854876 else (if b < 27 then 6424662284003184810633869 else 5131038794644248171989969)) else (if b < 29 then 7228747492049338036787617 else (if b < 30 then 5738065699121336582158125 else 4614075612587708704840950))) else (if b < 34 then (if b < 32 then 7382588721161429383149941 else (if b < 33 then 5681065657744401454178791 else 6846746796407618369339659)) else (if b < 35 then 5478815761472419913108509 else (if b < 36 then 7502703293368095479767147 else 4946398390000395961834110)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5588346428106946799073209 else (if b < 39 then 5807034727363480331349297 else 5193149293482956829609608)) else (if b < 41 then 5690986470970524041703350 else (if b < 42 then 7074072124137550738629947 else 4570323899963947102218616))) else (if b < 46 then (if b < 44 then 7800396289489630766867450 else (if b < 45 then 4253043738240082412537216 else 6893393489026807193963714)) else (if b < 48 then (if b < 47 then 7850231947085127997348880 else 4984298299341690217504262) else (if b < 49 then 5631410368917035781351148 else 7740736822389009068448479))))))

theorem alpha_row_308 : alphaRow 308 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 308 380000000000000000000000000 alphaValues308
  · intro b
    fin_cases b
    · exact alpha_part_308_0
    · exact alpha_part_308_1
    · exact alpha_part_308_2
    · exact alpha_part_308_3
    · exact alpha_part_308_4
    · exact alpha_part_308_5
    · exact alpha_part_308_6
    · exact alpha_part_308_7
    · exact alpha_part_308_8
    · exact alpha_part_308_9
    · exact alpha_part_308_10
    · exact alpha_part_308_11
    · exact alpha_part_308_12
    · exact alpha_part_308_13
    · exact alpha_part_308_14
    · exact alpha_part_308_15
    · exact alpha_part_308_16
    · exact alpha_part_308_17
    · exact alpha_part_308_18
    · exact alpha_part_308_19
    · exact alpha_part_308_20
    · exact alpha_part_308_21
    · exact alpha_part_308_22
    · exact alpha_part_308_23
    · exact alpha_part_308_24
    · exact alpha_part_308_25
    · exact alpha_part_308_26
    · exact alpha_part_308_27
    · exact alpha_part_308_28
    · exact alpha_part_308_29
    · exact alpha_part_308_30
    · exact alpha_part_308_31
    · exact alpha_part_308_32
    · exact alpha_part_308_33
    · exact alpha_part_308_34
    · exact alpha_part_308_35
    · exact alpha_part_308_36
    · exact alpha_part_308_37
    · exact alpha_part_308_38
    · exact alpha_part_308_39
    · exact alpha_part_308_40
    · exact alpha_part_308_41
    · exact alpha_part_308_42
    · exact alpha_part_308_43
    · exact alpha_part_308_44
    · exact alpha_part_308_45
    · exact alpha_part_308_46
    · exact alpha_part_308_47
    · exact alpha_part_308_48
    · exact alpha_part_308_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
