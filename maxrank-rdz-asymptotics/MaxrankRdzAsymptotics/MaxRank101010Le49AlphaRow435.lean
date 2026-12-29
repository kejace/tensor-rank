module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized435 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r4 col / rDen col % 65536) + 1170873957400475781090126 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r14 col / rDen col % 65536) + 1194585290362536783870520 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r24 col / rDen col % 65536) + 1303190796025771743891472 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r34 col / rDen col % 65536) + 1268990215772446542433426 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r44 col / rDen col % 65536) + 1160159454025661557231979 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r54 col / rDen col % 65536) + 1145579550550003717670764 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r64 col / rDen col % 65536) + 1131977946958401457385608 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r74 col / rDen col % 65536) + 1209480918103745968916518 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r84 col / rDen col % 65536) + 1211222764364294915474705 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r94 col / rDen col % 65536) + 1010442179313984706435390 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r104 col / rDen col % 65536) + 1240403005701136092132232 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r114 col / rDen col % 65536) + 1216330378798496148293376 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r124 col / rDen col % 65536) + 1042423345721061526890431 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r134 col / rDen col % 65536) + 1422794899329589666368832 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r144 col / rDen col % 65536) + 1185681175264493542736176 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r154 col / rDen col % 65536) + 1257875771197362107860332 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r164 col / rDen col % 65536) + 1180869228380818490209016 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r174 col / rDen col % 65536) + 1365028440363220504646056 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r184 col / rDen col % 65536) + 1226946986775394554041896 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r194 col / rDen col % 65536) + 1293317269662206679481676 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r204 col / rDen col % 65536) + 1188983689759460085402528 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r214 col / rDen col % 65536) + 1077807289658542733157968 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r224 col / rDen col % 65536) + 1225448030441850219940308 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r234 col / rDen col % 65536) + 1268859219915270088158472 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r244 col / rDen col % 65536) + 1236538382019845992056011 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r254 col / rDen col % 65536) + 1218816384552521280469969 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r264 col / rDen col % 65536) + 1328607225117235578347536 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r274 col / rDen col % 65536) + 1135278151182629675285526 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r284 col / rDen col % 65536) + 1281369604142515841403376 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r294 col / rDen col % 65536) + 1205036492822849827259604 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r304 col / rDen col % 65536) + 1257357391535081907829096 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r314 col / rDen col % 65536) + 1117955171219790008937748 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r324 col / rDen col % 65536) + 1173564698241752006745536 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r334 col / rDen col % 65536) + 1240478833856843195466496 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r344 col / rDen col % 65536) + 1188492101591839599587776 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r354 col / rDen col % 65536) + 1171669327767216904401932 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r364 col / rDen col % 65536) + 1238781689010854263961932 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r374 col / rDen col % 65536) + 1245164144377856514375877 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r384 col / rDen col % 65536) + 1068982416408406594676129 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r394 col / rDen col % 65536) + 1223247692948890184360704 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r404 col / rDen col % 65536) + 1312462373659774407591232 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r414 col / rDen col % 65536) + 1269799134120815890934932 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r424 col / rDen col % 65536) + 1134321023073707942667290 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r434 col / rDen col % 65536) + 1139613373355322621565091 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r444 col / rDen col % 65536) + 1147725315376752136252357 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r454 col / rDen col % 65536) + 903736881519744731982877 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r464 col / rDen col % 65536) + 1214697361036711912260354 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r474 col / rDen col % 65536) + 1350926235945274322061232 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r484 col / rDen col % 65536) + 1153540017335323206439456 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178146436229412746312540104 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_435 (col : Nat) : specialized435 col = jrNat 435 col := by
  rfl

def alphaSpecial435 (b : Nat) : Nat :=
  sumNat (fun j => (specialized435 (20*b+j) - if 435 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_435 (b : Nat) : alphaPart 435 b = alphaSpecial435 b := by
  unfold alphaPart alphaSpecial435
  simp only [specialized_correct_435]

theorem alpha_part_435_0 : alphaPart 435 0 = 4836983170675816670766113 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_1 : alphaPart 435 1 = 4628554749526701079489197 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_2 : alphaPart 435 2 = 6575623184521992032823028 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_3 : alphaPart 435 3 = 6655557150947927137771817 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_4 : alphaPart 435 4 = 5454786274654049472766389 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_5 : alphaPart 435 5 = 4464414642337802846696744 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_6 : alphaPart 435 6 = 6664149880604376675474017 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_7 : alphaPart 435 7 = 6136139082551222082354895 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_8 : alphaPart 435 8 = 5891349779756229413493139 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_9 : alphaPart 435 9 = 5527082269718465373087775 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_10 : alphaPart 435 10 = 5088955040679736300694313 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_11 : alphaPart 435 11 = 4834551060376149504161816 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_12 : alphaPart 435 12 = 5852386818648267073968732 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_13 : alphaPart 435 13 = 4454295300926978099924024 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_14 : alphaPart 435 14 = 6162367976994478600933446 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_15 : alphaPart 435 15 = 4991072874607179137279982 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_16 : alphaPart 435 16 = 5809216194283695812229331 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_17 : alphaPart 435 17 = 5468120491637532271654448 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_18 : alphaPart 435 18 = 3199488202947312097828484 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_19 : alphaPart 435 19 = 6231157814757237203735928 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_20 : alphaPart 435 20 = 5030757173143600461413161 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_21 : alphaPart 435 21 = 3192044790596280069096866 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_22 : alphaPart 435 22 = 5703045509290980320334719 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_23 : alphaPart 435 23 = 3743084926369602194447002 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_24 : alphaPart 435 24 = 5102146873726797147661817 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_25 : alphaPart 435 25 = 6220971944365386451523470 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_26 : alphaPart 435 26 = 3761614874174369206728748 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_27 : alphaPart 435 27 = 5505515512229624933414040 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_28 : alphaPart 435 28 = 5637169718584702767087858 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_29 : alphaPart 435 29 = 4667202284678481085297822 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_30 : alphaPart 435 30 = 4896363302706970614431148 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_31 : alphaPart 435 31 = 5900531172400711637267959 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_32 : alphaPart 435 32 = 6785334665791730078916368 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_33 : alphaPart 435 33 = 5617775206275413791743094 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_34 : alphaPart 435 34 = 4868104244516627953215764 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_35 : alphaPart 435 35 = 4254664423805667792183792 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_36 : alphaPart 435 36 = 6660146188183822786274126 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_37 : alphaPart 435 37 = 6694150491887992920693402 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_38 : alphaPart 435 38 = 6517448651737415372115084 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_39 : alphaPart 435 39 = 4950156389255780596365233 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_40 : alphaPart 435 40 = 5737973686627686362532571 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_41 : alphaPart 435 41 = 4486063663897587587820415 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_42 : alphaPart 435 42 = 5226059699534446318914314 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_43 : alphaPart 435 43 = 3655551227687661418947897 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_44 : alphaPart 435 44 = 5907729626586262306574455 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_45 : alphaPart 435 45 = 4026623838200179122369248 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_46 : alphaPart 435 46 = 5848922189819128022880558 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_47 : alphaPart 435 47 = 4958004800942948579901989 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_48 : alphaPart 435 48 = 5043687554227223552793573 := by
  rw [alpha_special_eq_435]
  decide +kernel
theorem alpha_part_435_49 : alphaPart 435 49 = 5676132229957208066074961 := by
  rw [alpha_special_eq_435]
  decide +kernel

def alphaValues435 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4836983170675816670766113 else (if b < 2 then 4628554749526701079489197 else 6575623184521992032823028)) else (if b < 4 then 6655557150947927137771817 else (if b < 5 then 5454786274654049472766389 else 4464414642337802846696744))) else (if b < 9 then (if b < 7 then 6664149880604376675474017 else (if b < 8 then 6136139082551222082354895 else 5891349779756229413493139)) else (if b < 10 then 5527082269718465373087775 else (if b < 11 then 5088955040679736300694313 else 4834551060376149504161816)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5852386818648267073968732 else (if b < 14 then 4454295300926978099924024 else 6162367976994478600933446)) else (if b < 16 then 4991072874607179137279982 else (if b < 17 then 5809216194283695812229331 else 5468120491637532271654448))) else (if b < 21 then (if b < 19 then 3199488202947312097828484 else (if b < 20 then 6231157814757237203735928 else 5030757173143600461413161)) else (if b < 23 then (if b < 22 then 3192044790596280069096866 else 5703045509290980320334719) else (if b < 24 then 3743084926369602194447002 else 5102146873726797147661817))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6220971944365386451523470 else (if b < 27 then 3761614874174369206728748 else 5505515512229624933414040)) else (if b < 29 then 5637169718584702767087858 else (if b < 30 then 4667202284678481085297822 else 4896363302706970614431148))) else (if b < 34 then (if b < 32 then 5900531172400711637267959 else (if b < 33 then 6785334665791730078916368 else 5617775206275413791743094)) else (if b < 35 then 4868104244516627953215764 else (if b < 36 then 4254664423805667792183792 else 6660146188183822786274126)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6694150491887992920693402 else (if b < 39 then 6517448651737415372115084 else 4950156389255780596365233)) else (if b < 41 then 5737973686627686362532571 else (if b < 42 then 4486063663897587587820415 else 5226059699534446318914314))) else (if b < 46 then (if b < 44 then 3655551227687661418947897 else (if b < 45 then 5907729626586262306574455 else 4026623838200179122369248)) else (if b < 48 then (if b < 47 then 5848922189819128022880558 else 4958004800942948579901989) else (if b < 49 then 5043687554227223552793573 else 5676132229957208066074961))))))

theorem alpha_row_435 : alphaRow 435 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 435 380000000000000000000000000 alphaValues435
  · intro b
    fin_cases b
    · exact alpha_part_435_0
    · exact alpha_part_435_1
    · exact alpha_part_435_2
    · exact alpha_part_435_3
    · exact alpha_part_435_4
    · exact alpha_part_435_5
    · exact alpha_part_435_6
    · exact alpha_part_435_7
    · exact alpha_part_435_8
    · exact alpha_part_435_9
    · exact alpha_part_435_10
    · exact alpha_part_435_11
    · exact alpha_part_435_12
    · exact alpha_part_435_13
    · exact alpha_part_435_14
    · exact alpha_part_435_15
    · exact alpha_part_435_16
    · exact alpha_part_435_17
    · exact alpha_part_435_18
    · exact alpha_part_435_19
    · exact alpha_part_435_20
    · exact alpha_part_435_21
    · exact alpha_part_435_22
    · exact alpha_part_435_23
    · exact alpha_part_435_24
    · exact alpha_part_435_25
    · exact alpha_part_435_26
    · exact alpha_part_435_27
    · exact alpha_part_435_28
    · exact alpha_part_435_29
    · exact alpha_part_435_30
    · exact alpha_part_435_31
    · exact alpha_part_435_32
    · exact alpha_part_435_33
    · exact alpha_part_435_34
    · exact alpha_part_435_35
    · exact alpha_part_435_36
    · exact alpha_part_435_37
    · exact alpha_part_435_38
    · exact alpha_part_435_39
    · exact alpha_part_435_40
    · exact alpha_part_435_41
    · exact alpha_part_435_42
    · exact alpha_part_435_43
    · exact alpha_part_435_44
    · exact alpha_part_435_45
    · exact alpha_part_435_46
    · exact alpha_part_435_47
    · exact alpha_part_435_48
    · exact alpha_part_435_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
