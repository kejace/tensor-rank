module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized245 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 180152027719291220645251741 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_245 (col : Nat) : specialized245 col = jrNat 245 col := by
  rfl

def alphaSpecial245 (b : Nat) : Nat :=
  sumNat (fun j => (specialized245 (20*b+j) - if 245 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_245 (b : Nat) : alphaPart 245 b = alphaSpecial245 b := by
  unfold alphaPart alphaSpecial245
  simp only [specialized_correct_245]

theorem alpha_part_245_0 : alphaPart 245 0 = 6130397370519260527993636 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_1 : alphaPart 245 1 = 5451700910935728393692948 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_2 : alphaPart 245 2 = 5439907310610306405035827 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_3 : alphaPart 245 3 = 6919053911416424553991592 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_4 : alphaPart 245 4 = 7205540463698998449387295 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_5 : alphaPart 245 5 = 5099328723319836243308484 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_6 : alphaPart 245 6 = 4500268339848864897638126 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_7 : alphaPart 245 7 = 7168067976397372473853446 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_8 : alphaPart 245 8 = 5652546254862253278940573 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_9 : alphaPart 245 9 = 5102986167093458773343834 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_10 : alphaPart 245 10 = 6858250811771901763404786 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_11 : alphaPart 245 11 = 5978965074959044995312521 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_12 : alphaPart 245 12 = 6516796615467672089338337 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_13 : alphaPart 245 13 = 6703639636894737608919819 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_14 : alphaPart 245 14 = 5798749813937570826895370 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_15 : alphaPart 245 15 = 4957252176227347978925097 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_16 : alphaPart 245 16 = 4493177757890433199545113 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_17 : alphaPart 245 17 = 6337866001847325963991493 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_18 : alphaPart 245 18 = 4681625942808621691734001 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_19 : alphaPart 245 19 = 6177651561365601075859370 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_20 : alphaPart 245 20 = 5811716963384979994578158 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_21 : alphaPart 245 21 = 5809145495057374840915501 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_22 : alphaPart 245 22 = 4668806868354306448471779 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_23 : alphaPart 245 23 = 6082632006382577062537423 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_24 : alphaPart 245 24 = 4578714852946217254983127 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_25 : alphaPart 245 25 = 6719431733641462719093863 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_26 : alphaPart 245 26 = 7835211024755578701248999 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_27 : alphaPart 245 27 = 5022722891741132533311970 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_28 : alphaPart 245 28 = 6759904982678666768993074 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_29 : alphaPart 245 29 = 6642992477570577728584520 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_30 : alphaPart 245 30 = 3882542843993402078755458 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_31 : alphaPart 245 31 = 7520873278087606652413961 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_32 : alphaPart 245 32 = 6537069738007753265268428 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_33 : alphaPart 245 33 = 5104096409002274699228051 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_34 : alphaPart 245 34 = 5566237423251284619000051 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_35 : alphaPart 245 35 = 6694595424117258050247393 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_36 : alphaPart 245 36 = 5674788205917556803153571 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_37 : alphaPart 245 37 = 5471357908598254426116457 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_38 : alphaPart 245 38 = 4648267623190769619215958 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_39 : alphaPart 245 39 = 5717325790306992644885951 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_40 : alphaPart 245 40 = 4570957007412437513348670 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_41 : alphaPart 245 41 = 6299064379911953981057599 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_42 : alphaPart 245 42 = 4336772458587210138984325 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_43 : alphaPart 245 43 = 6116336789022927271894107 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_44 : alphaPart 245 44 = 6659530868256752939791127 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_45 : alphaPart 245 45 = 4378511141932742051109585 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_46 : alphaPart 245 46 = 6158166097940827951524579 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_47 : alphaPart 245 47 = 6800840183350006596167261 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_48 : alphaPart 245 48 = 6223617365693655251298367 := by
  rw [alpha_special_eq_245]
  decide +kernel
theorem alpha_part_245_49 : alphaPart 245 49 = 7303759590710613651905713 := by
  rw [alpha_special_eq_245]
  decide +kernel

def alphaValues245 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6130397370519260527993636 else (if b < 2 then 5451700910935728393692948 else 5439907310610306405035827)) else (if b < 4 then 6919053911416424553991592 else (if b < 5 then 7205540463698998449387295 else 5099328723319836243308484))) else (if b < 9 then (if b < 7 then 4500268339848864897638126 else (if b < 8 then 7168067976397372473853446 else 5652546254862253278940573)) else (if b < 10 then 5102986167093458773343834 else (if b < 11 then 6858250811771901763404786 else 5978965074959044995312521)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6516796615467672089338337 else (if b < 14 then 6703639636894737608919819 else 5798749813937570826895370)) else (if b < 16 then 4957252176227347978925097 else (if b < 17 then 4493177757890433199545113 else 6337866001847325963991493))) else (if b < 21 then (if b < 19 then 4681625942808621691734001 else (if b < 20 then 6177651561365601075859370 else 5811716963384979994578158)) else (if b < 23 then (if b < 22 then 5809145495057374840915501 else 4668806868354306448471779) else (if b < 24 then 6082632006382577062537423 else 4578714852946217254983127))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6719431733641462719093863 else (if b < 27 then 7835211024755578701248999 else 5022722891741132533311970)) else (if b < 29 then 6759904982678666768993074 else (if b < 30 then 6642992477570577728584520 else 3882542843993402078755458))) else (if b < 34 then (if b < 32 then 7520873278087606652413961 else (if b < 33 then 6537069738007753265268428 else 5104096409002274699228051)) else (if b < 35 then 5566237423251284619000051 else (if b < 36 then 6694595424117258050247393 else 5674788205917556803153571)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5471357908598254426116457 else (if b < 39 then 4648267623190769619215958 else 5717325790306992644885951)) else (if b < 41 then 4570957007412437513348670 else (if b < 42 then 6299064379911953981057599 else 4336772458587210138984325))) else (if b < 46 then (if b < 44 then 6116336789022927271894107 else (if b < 45 then 6659530868256752939791127 else 4378511141932742051109585)) else (if b < 48 then (if b < 47 then 6158166097940827951524579 else 6800840183350006596167261) else (if b < 49 then 6223617365693655251298367 else 7303759590710613651905713))))))

theorem alpha_row_245 : alphaRow 245 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 245 380000000000000000000000000 alphaValues245
  · intro b
    fin_cases b
    · exact alpha_part_245_0
    · exact alpha_part_245_1
    · exact alpha_part_245_2
    · exact alpha_part_245_3
    · exact alpha_part_245_4
    · exact alpha_part_245_5
    · exact alpha_part_245_6
    · exact alpha_part_245_7
    · exact alpha_part_245_8
    · exact alpha_part_245_9
    · exact alpha_part_245_10
    · exact alpha_part_245_11
    · exact alpha_part_245_12
    · exact alpha_part_245_13
    · exact alpha_part_245_14
    · exact alpha_part_245_15
    · exact alpha_part_245_16
    · exact alpha_part_245_17
    · exact alpha_part_245_18
    · exact alpha_part_245_19
    · exact alpha_part_245_20
    · exact alpha_part_245_21
    · exact alpha_part_245_22
    · exact alpha_part_245_23
    · exact alpha_part_245_24
    · exact alpha_part_245_25
    · exact alpha_part_245_26
    · exact alpha_part_245_27
    · exact alpha_part_245_28
    · exact alpha_part_245_29
    · exact alpha_part_245_30
    · exact alpha_part_245_31
    · exact alpha_part_245_32
    · exact alpha_part_245_33
    · exact alpha_part_245_34
    · exact alpha_part_245_35
    · exact alpha_part_245_36
    · exact alpha_part_245_37
    · exact alpha_part_245_38
    · exact alpha_part_245_39
    · exact alpha_part_245_40
    · exact alpha_part_245_41
    · exact alpha_part_245_42
    · exact alpha_part_245_43
    · exact alpha_part_245_44
    · exact alpha_part_245_45
    · exact alpha_part_245_46
    · exact alpha_part_245_47
    · exact alpha_part_245_48
    · exact alpha_part_245_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
