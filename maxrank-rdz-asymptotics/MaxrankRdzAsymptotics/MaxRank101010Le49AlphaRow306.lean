module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized306 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r490 col / rDen col % 65536) + 1332146429967687897530936 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r500 col / rDen col % 65536) + 1172606933250230902486360 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r510 col / rDen col % 65536) + 1180953699772421003691478 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r520 col / rDen col % 65536) + 1187108551386731399407177 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r530 col / rDen col % 65536) + 1194414746711157561194827 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r540 col / rDen col % 65536) + 1282872714644180187446976 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r550 col / rDen col % 65536) + 1302720169381351759649920 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r560 col / rDen col % 65536) + 1113918848779254395866222 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r570 col / rDen col % 65536) + 1078064075781940073461756 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r580 col / rDen col % 65536) + 1167130012897240347660418 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r590 col / rDen col % 65536) + 1133186296168081979704636 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r600 col / rDen col % 65536) + 1284597250896592461856380 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r610 col / rDen col % 65536) + 1224633231060755730436191 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r620 col / rDen col % 65536) + 1011019138063842900032499 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r630 col / rDen col % 65536) + 1173677592653774588464996 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r640 col / rDen col % 65536) + 1449481812034021914253432 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r650 col / rDen col % 65536) + 1163868471343178254163596 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r660 col / rDen col % 65536) + 1184713690096058099018416 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r670 col / rDen col % 65536) + 1180332098322808414692464 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r680 col / rDen col % 65536) + 1209523778040086496656584 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r690 col / rDen col % 65536) + 1178684649042694996566442 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r700 col / rDen col % 65536) + 1309394982268725307329160 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r710 col / rDen col % 65536) + 1210517827558653629505018 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r720 col / rDen col % 65536) + 1211708525450699204993687 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r730 col / rDen col % 65536) + 1231197566401773626154541 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r740 col / rDen col % 65536) + 1293277188158981278233232 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r750 col / rDen col % 65536) + 1349194554309328607619190 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r760 col / rDen col % 65536) + 1203100941933409543684587 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r770 col / rDen col % 65536) + 1141749769316864222675494 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r780 col / rDen col % 65536) + 1194883166492850822823008 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r790 col / rDen col % 65536) + 1213627716413696779045303 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r800 col / rDen col % 65536) + 1253383412989145606021480 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r810 col / rDen col % 65536) + 1206683681908245141664216 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r820 col / rDen col % 65536) + 1186050137096957309196082 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r830 col / rDen col % 65536) + 1105004027517389080738720 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r840 col / rDen col % 65536) + 1175276602186905090393852 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r850 col / rDen col % 65536) + 1228972283680446755640912 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r860 col / rDen col % 65536) + 1241333276466980201132211 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r870 col / rDen col % 65536) + 1075655055967176160734829 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r880 col / rDen col % 65536) + 1104065648872981662691088 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r890 col / rDen col % 65536) + 1146243242274655043505426 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r900 col / rDen col % 65536) + 1236004691691910171901764 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r910 col / rDen col % 65536) + 1243595487921509171186031 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r920 col / rDen col % 65536) + 1160476031472796097975132 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r930 col / rDen col % 65536) + 1176609991028791229460082 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r940 col / rDen col % 65536) + 1248535292542640617958734 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r950 col / rDen col % 65536) + 1183027412648901820973963 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r960 col / rDen col % 65536) + 1332442829815590190752544 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r970 col / rDen col % 65536) + 1487303420151318906870056 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177665987708820966881490633 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_306 (col : Nat) : specialized306 col = jrNat 306 col := by
  rfl

def alphaSpecial306 (b : Nat) : Nat :=
  sumNat (fun j => (specialized306 (20*b+j) - if 306 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_306 (b : Nat) : alphaPart 306 b = alphaSpecial306 b := by
  unfold alphaPart alphaSpecial306
  simp only [specialized_correct_306]

theorem alpha_part_306_0 : alphaPart 306 0 = 5213559860770860361994970 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_1 : alphaPart 306 1 = 5529636413723929038532606 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_2 : alphaPart 306 2 = 6391460303989552855076244 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_3 : alphaPart 306 3 = 5981938414501087211844730 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_4 : alphaPart 306 4 = 7013283914844069348420484 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_5 : alphaPart 306 5 = 5066413334059533577493599 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_6 : alphaPart 306 6 = 3960056125917042262898081 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_7 : alphaPart 306 7 = 5839040048821952514837276 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_8 : alphaPart 306 8 = 5796217287673377599057731 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_9 : alphaPart 306 9 = 5282923319838034572742415 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_10 : alphaPart 306 10 = 5155236407349871127282170 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_11 : alphaPart 306 11 = 4654125961614681889619810 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_12 : alphaPart 306 12 = 5985244269182853565376862 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_13 : alphaPart 306 13 = 6914282757665782456839450 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_14 : alphaPart 306 14 = 5654553350698285181506744 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_15 : alphaPart 306 15 = 5570272790544664777304945 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_16 : alphaPart 306 16 = 4064489388014669400289295 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_17 : alphaPart 306 17 = 4351282092369637866719544 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_18 : alphaPart 306 18 = 5095289785480207189702496 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_19 : alphaPart 306 19 = 6666166239339569190833711 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_20 : alphaPart 306 20 = 4762273356906235237631916 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_21 : alphaPart 306 21 = 4057275664208676086535565 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_22 : alphaPart 306 22 = 5490981824686302746779300 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_23 : alphaPart 306 23 = 6171319491710808411093167 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_24 : alphaPart 306 24 = 4035270491513453442831412 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_25 : alphaPart 306 25 = 5235748058641766910078853 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_26 : alphaPart 306 26 = 5756965264338795403265024 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_27 : alphaPart 306 27 = 6316477675281181914330770 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_28 : alphaPart 306 28 = 4635036535594523914757185 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_29 : alphaPart 306 29 = 4284428605928879858811115 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_30 : alphaPart 306 30 = 4662607520181906454750236 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_31 : alphaPart 306 31 = 5424902326508491967671412 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_32 : alphaPart 306 32 = 5880947025612069169477819 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_33 : alphaPart 306 33 = 5078196335521144373747398 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_34 : alphaPart 306 34 = 4480585031654836012967859 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_35 : alphaPart 306 35 = 5877793282566499107388055 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_36 : alphaPart 306 36 = 5194831353039891770607095 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_37 : alphaPart 306 37 = 4732588818940403875294174 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_38 : alphaPart 306 38 = 7397505482585390387568975 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_39 : alphaPart 306 39 = 5442626818289574520372830 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_40 : alphaPart 306 40 = 6191572801415243809837321 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_41 : alphaPart 306 41 = 6245640040373238189318942 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_42 : alphaPart 306 42 = 4447516522226586067103698 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_43 : alphaPart 306 43 = 6332498828927257581149294 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_44 : alphaPart 306 44 = 4005239986982519902215739 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_45 : alphaPart 306 45 = 4784662363211939218814218 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_46 : alphaPart 306 46 = 5648936511664767640321746 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_47 : alphaPart 306 47 = 6671530026601280767571863 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_48 : alphaPart 306 48 = 3889892596747623347352143 := by
  rw [alpha_special_eq_306]
  decide +kernel
theorem alpha_part_306_49 : alphaPart 306 49 = 5788842478514063393624952 := by
  rw [alpha_special_eq_306]
  decide +kernel

def alphaValues306 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5213559860770860361994970 else (if b < 2 then 5529636413723929038532606 else 6391460303989552855076244)) else (if b < 4 then 5981938414501087211844730 else (if b < 5 then 7013283914844069348420484 else 5066413334059533577493599))) else (if b < 9 then (if b < 7 then 3960056125917042262898081 else (if b < 8 then 5839040048821952514837276 else 5796217287673377599057731)) else (if b < 10 then 5282923319838034572742415 else (if b < 11 then 5155236407349871127282170 else 4654125961614681889619810)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5985244269182853565376862 else (if b < 14 then 6914282757665782456839450 else 5654553350698285181506744)) else (if b < 16 then 5570272790544664777304945 else (if b < 17 then 4064489388014669400289295 else 4351282092369637866719544))) else (if b < 21 then (if b < 19 then 5095289785480207189702496 else (if b < 20 then 6666166239339569190833711 else 4762273356906235237631916)) else (if b < 23 then (if b < 22 then 4057275664208676086535565 else 5490981824686302746779300) else (if b < 24 then 6171319491710808411093167 else 4035270491513453442831412))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5235748058641766910078853 else (if b < 27 then 5756965264338795403265024 else 6316477675281181914330770)) else (if b < 29 then 4635036535594523914757185 else (if b < 30 then 4284428605928879858811115 else 4662607520181906454750236))) else (if b < 34 then (if b < 32 then 5424902326508491967671412 else (if b < 33 then 5880947025612069169477819 else 5078196335521144373747398)) else (if b < 35 then 4480585031654836012967859 else (if b < 36 then 5877793282566499107388055 else 5194831353039891770607095)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4732588818940403875294174 else (if b < 39 then 7397505482585390387568975 else 5442626818289574520372830)) else (if b < 41 then 6191572801415243809837321 else (if b < 42 then 6245640040373238189318942 else 4447516522226586067103698))) else (if b < 46 then (if b < 44 then 6332498828927257581149294 else (if b < 45 then 4005239986982519902215739 else 4784662363211939218814218)) else (if b < 48 then (if b < 47 then 5648936511664767640321746 else 6671530026601280767571863) else (if b < 49 then 3889892596747623347352143 else 5788842478514063393624952))))))

theorem alpha_row_306 : alphaRow 306 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 306 380000000000000000000000000 alphaValues306
  · intro b
    fin_cases b
    · exact alpha_part_306_0
    · exact alpha_part_306_1
    · exact alpha_part_306_2
    · exact alpha_part_306_3
    · exact alpha_part_306_4
    · exact alpha_part_306_5
    · exact alpha_part_306_6
    · exact alpha_part_306_7
    · exact alpha_part_306_8
    · exact alpha_part_306_9
    · exact alpha_part_306_10
    · exact alpha_part_306_11
    · exact alpha_part_306_12
    · exact alpha_part_306_13
    · exact alpha_part_306_14
    · exact alpha_part_306_15
    · exact alpha_part_306_16
    · exact alpha_part_306_17
    · exact alpha_part_306_18
    · exact alpha_part_306_19
    · exact alpha_part_306_20
    · exact alpha_part_306_21
    · exact alpha_part_306_22
    · exact alpha_part_306_23
    · exact alpha_part_306_24
    · exact alpha_part_306_25
    · exact alpha_part_306_26
    · exact alpha_part_306_27
    · exact alpha_part_306_28
    · exact alpha_part_306_29
    · exact alpha_part_306_30
    · exact alpha_part_306_31
    · exact alpha_part_306_32
    · exact alpha_part_306_33
    · exact alpha_part_306_34
    · exact alpha_part_306_35
    · exact alpha_part_306_36
    · exact alpha_part_306_37
    · exact alpha_part_306_38
    · exact alpha_part_306_39
    · exact alpha_part_306_40
    · exact alpha_part_306_41
    · exact alpha_part_306_42
    · exact alpha_part_306_43
    · exact alpha_part_306_44
    · exact alpha_part_306_45
    · exact alpha_part_306_46
    · exact alpha_part_306_47
    · exact alpha_part_306_48
    · exact alpha_part_306_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
