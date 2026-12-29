module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized235 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 180595520952604070232814829 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_235 (col : Nat) : specialized235 col = jrNat 235 col := by
  rfl

def alphaSpecial235 (b : Nat) : Nat :=
  sumNat (fun j => (specialized235 (20*b+j) - if 235 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_235 (b : Nat) : alphaPart 235 b = alphaSpecial235 b := by
  unfold alphaPart alphaSpecial235
  simp only [specialized_correct_235]

theorem alpha_part_235_0 : alphaPart 235 0 = 5906101592579144070757135 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_1 : alphaPart 235 1 = 6375049028476971711833521 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_2 : alphaPart 235 2 = 5481315781521335745488597 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_3 : alphaPart 235 3 = 7721531337803894748181486 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_4 : alphaPart 235 4 = 7367266394320001807976588 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_5 : alphaPart 235 5 = 6254568209843288657850695 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_6 : alphaPart 235 6 = 5444746470774885662164249 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_7 : alphaPart 235 7 = 6007889768666574359523449 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_8 : alphaPart 235 8 = 7025516200526248086716473 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_9 : alphaPart 235 9 = 7268465870399768848810170 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_10 : alphaPart 235 10 = 6118605217877219591571385 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_11 : alphaPart 235 11 = 5042632047244967026501266 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_12 : alphaPart 235 12 = 4977542994118300734706298 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_13 : alphaPart 235 13 = 6906114446614088461268541 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_14 : alphaPart 235 14 = 5451171509281089183300558 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_15 : alphaPart 235 15 = 5623347505691889024087241 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_16 : alphaPart 235 16 = 6327283919164512475635225 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_17 : alphaPart 235 17 = 5820294444572630629308374 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_18 : alphaPart 235 18 = 7761783366494678938725522 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_19 : alphaPart 235 19 = 6052483635009835841462700 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_20 : alphaPart 235 20 = 6967324969911495374225761 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_21 : alphaPart 235 21 = 6700637120948084734360280 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_22 : alphaPart 235 22 = 6537824920918902168103997 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_23 : alphaPart 235 23 = 5658968879769977688079265 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_24 : alphaPart 235 24 = 5109201106580544643524271 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_25 : alphaPart 235 25 = 4826028679003968337803903 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_26 : alphaPart 235 26 = 4646006046296614082408229 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_27 : alphaPart 235 27 = 8104921808322707528566608 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_28 : alphaPart 235 28 = 7441323474606786592500584 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_29 : alphaPart 235 29 = 6503394978342297272839709 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_30 : alphaPart 235 30 = 4109399744761258211197771 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_31 : alphaPart 235 31 = 5490358030227009880939231 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_32 : alphaPart 235 32 = 7043344749410449971387673 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_33 : alphaPart 235 33 = 5865084866143688196802844 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_34 : alphaPart 235 34 = 7845984838074481323247307 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_35 : alphaPart 235 35 = 5776421083959052550976652 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_36 : alphaPart 235 36 = 5363445923254928384311752 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_37 : alphaPart 235 37 = 6093832850383414831361723 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_38 : alphaPart 235 38 = 5685724826479212073789529 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_39 : alphaPart 235 39 = 4446380966634595414838215 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_40 : alphaPart 235 40 = 6326663797090003594383753 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_41 : alphaPart 235 41 = 5075158292726165261370996 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_42 : alphaPart 235 42 = 6054389958959312754501586 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_43 : alphaPart 235 43 = 8712949399390280692243262 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_44 : alphaPart 235 44 = 5664178583474570289217632 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_45 : alphaPart 235 45 = 6313230910231298472299030 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_46 : alphaPart 235 46 = 7223884622163247642015943 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_47 : alphaPart 235 47 = 6187716626628404913543101 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_48 : alphaPart 235 48 = 6676803533259612406588355 := by
  rw [alpha_special_eq_235]
  decide +kernel
theorem alpha_part_235_49 : alphaPart 235 49 = 8869038711469094230336875 := by
  rw [alpha_special_eq_235]
  decide +kernel

def alphaValues235 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5906101592579144070757135 else (if b < 2 then 6375049028476971711833521 else 5481315781521335745488597)) else (if b < 4 then 7721531337803894748181486 else (if b < 5 then 7367266394320001807976588 else 6254568209843288657850695))) else (if b < 9 then (if b < 7 then 5444746470774885662164249 else (if b < 8 then 6007889768666574359523449 else 7025516200526248086716473)) else (if b < 10 then 7268465870399768848810170 else (if b < 11 then 6118605217877219591571385 else 5042632047244967026501266)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4977542994118300734706298 else (if b < 14 then 6906114446614088461268541 else 5451171509281089183300558)) else (if b < 16 then 5623347505691889024087241 else (if b < 17 then 6327283919164512475635225 else 5820294444572630629308374))) else (if b < 21 then (if b < 19 then 7761783366494678938725522 else (if b < 20 then 6052483635009835841462700 else 6967324969911495374225761)) else (if b < 23 then (if b < 22 then 6700637120948084734360280 else 6537824920918902168103997) else (if b < 24 then 5658968879769977688079265 else 5109201106580544643524271))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4826028679003968337803903 else (if b < 27 then 4646006046296614082408229 else 8104921808322707528566608)) else (if b < 29 then 7441323474606786592500584 else (if b < 30 then 6503394978342297272839709 else 4109399744761258211197771))) else (if b < 34 then (if b < 32 then 5490358030227009880939231 else (if b < 33 then 7043344749410449971387673 else 5865084866143688196802844)) else (if b < 35 then 7845984838074481323247307 else (if b < 36 then 5776421083959052550976652 else 5363445923254928384311752)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6093832850383414831361723 else (if b < 39 then 5685724826479212073789529 else 4446380966634595414838215)) else (if b < 41 then 6326663797090003594383753 else (if b < 42 then 5075158292726165261370996 else 6054389958959312754501586))) else (if b < 46 then (if b < 44 then 8712949399390280692243262 else (if b < 45 then 5664178583474570289217632 else 6313230910231298472299030)) else (if b < 48 then (if b < 47 then 7223884622163247642015943 else 6187716626628404913543101) else (if b < 49 then 6676803533259612406588355 else 8869038711469094230336875))))))

theorem alpha_row_235 : alphaRow 235 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 235 380000000000000000000000000 alphaValues235
  · intro b
    fin_cases b
    · exact alpha_part_235_0
    · exact alpha_part_235_1
    · exact alpha_part_235_2
    · exact alpha_part_235_3
    · exact alpha_part_235_4
    · exact alpha_part_235_5
    · exact alpha_part_235_6
    · exact alpha_part_235_7
    · exact alpha_part_235_8
    · exact alpha_part_235_9
    · exact alpha_part_235_10
    · exact alpha_part_235_11
    · exact alpha_part_235_12
    · exact alpha_part_235_13
    · exact alpha_part_235_14
    · exact alpha_part_235_15
    · exact alpha_part_235_16
    · exact alpha_part_235_17
    · exact alpha_part_235_18
    · exact alpha_part_235_19
    · exact alpha_part_235_20
    · exact alpha_part_235_21
    · exact alpha_part_235_22
    · exact alpha_part_235_23
    · exact alpha_part_235_24
    · exact alpha_part_235_25
    · exact alpha_part_235_26
    · exact alpha_part_235_27
    · exact alpha_part_235_28
    · exact alpha_part_235_29
    · exact alpha_part_235_30
    · exact alpha_part_235_31
    · exact alpha_part_235_32
    · exact alpha_part_235_33
    · exact alpha_part_235_34
    · exact alpha_part_235_35
    · exact alpha_part_235_36
    · exact alpha_part_235_37
    · exact alpha_part_235_38
    · exact alpha_part_235_39
    · exact alpha_part_235_40
    · exact alpha_part_235_41
    · exact alpha_part_235_42
    · exact alpha_part_235_43
    · exact alpha_part_235_44
    · exact alpha_part_235_45
    · exact alpha_part_235_46
    · exact alpha_part_235_47
    · exact alpha_part_235_48
    · exact alpha_part_235_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
