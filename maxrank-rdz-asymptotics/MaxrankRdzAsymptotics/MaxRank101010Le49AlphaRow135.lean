module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized135 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178583579893960969914657591 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_135 (col : Nat) : specialized135 col = jrNat 135 col := by
  rfl

def alphaSpecial135 (b : Nat) : Nat :=
  sumNat (fun j => (specialized135 (20*b+j) - if 135 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_135 (b : Nat) : alphaPart 135 b = alphaSpecial135 b := by
  unfold alphaPart alphaSpecial135
  simp only [specialized_correct_135]

theorem alpha_part_135_0 : alphaPart 135 0 = 5112732797997408055303389 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_1 : alphaPart 135 1 = 4548203578043140458494509 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_2 : alphaPart 135 2 = 4677289990861989776384587 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_3 : alphaPart 135 3 = 6953357326567919158231021 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_4 : alphaPart 135 4 = 4289598917429328488151416 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_5 : alphaPart 135 5 = 5034033330485432674095199 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_6 : alphaPart 135 6 = 5231949791528662919801309 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_7 : alphaPart 135 7 = 7619477607066154178938876 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_8 : alphaPart 135 8 = 6318718395291280698492449 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_9 : alphaPart 135 9 = 5370128623745832918220529 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_10 : alphaPart 135 10 = 7354482703559741711301039 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_11 : alphaPart 135 11 = 5391851672763253241106798 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_12 : alphaPart 135 12 = 5471790482586435813305127 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_13 : alphaPart 135 13 = 6007104316216854281815620 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_14 : alphaPart 135 14 = 6716959991044737807230472 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_15 : alphaPart 135 15 = 5831100278818185506493161 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_16 : alphaPart 135 16 = 5940343967304544601183428 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_17 : alphaPart 135 17 = 5437687536338606368913316 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_18 : alphaPart 135 18 = 6947758099410959483483171 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_19 : alphaPart 135 19 = 5212424502449724955765654 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_20 : alphaPart 135 20 = 3705447982723818036724511 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_21 : alphaPart 135 21 = 5776913355950756324963138 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_22 : alphaPart 135 22 = 6359162035390729779694275 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_23 : alphaPart 135 23 = 7097590206136505003494696 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_24 : alphaPart 135 24 = 4472601824229534449821259 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_25 : alphaPart 135 25 = 5021805910734731125989231 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_26 : alphaPart 135 26 = 4930169906073509710849889 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_27 : alphaPart 135 27 = 5213820071816253421188968 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_28 : alphaPart 135 28 = 6676867179974026768255795 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_29 : alphaPart 135 29 = 6211178673552651977103133 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_30 : alphaPart 135 30 = 4762434764216198219876232 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_31 : alphaPart 135 31 = 4819887721157372026547050 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_32 : alphaPart 135 32 = 5126543191727857320234030 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_33 : alphaPart 135 33 = 5821307600111206109133143 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_34 : alphaPart 135 34 = 5439201644632731354661666 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_35 : alphaPart 135 35 = 5483577213979076636101505 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_36 : alphaPart 135 36 = 4467237557133236851704354 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_37 : alphaPart 135 37 = 6050537136008412052338058 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_38 : alphaPart 135 38 = 3914525474762770431599375 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_39 : alphaPart 135 39 = 4189289369871821563594322 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_40 : alphaPart 135 40 = 4782196419222280257725225 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_41 : alphaPart 135 41 = 5316845194076317066778888 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_42 : alphaPart 135 42 = 5134837912754997171019556 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_43 : alphaPart 135 43 = 5967055815305467216208817 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_44 : alphaPart 135 44 = 6926148423901027869682988 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_45 : alphaPart 135 45 = 7503965820799371621429846 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_46 : alphaPart 135 46 = 4874491579215745101961576 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_47 : alphaPart 135 47 = 3478224657807195118960076 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_48 : alphaPart 135 48 = 5893106752064860200254871 := by
  rw [alpha_special_eq_135]
  decide +kernel
theorem alpha_part_135_49 : alphaPart 135 49 = 5195764497036451508016745 := by
  rw [alpha_special_eq_135]
  decide +kernel

def alphaValues135 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5112732797997408055303389 else (if b < 2 then 4548203578043140458494509 else 4677289990861989776384587)) else (if b < 4 then 6953357326567919158231021 else (if b < 5 then 4289598917429328488151416 else 5034033330485432674095199))) else (if b < 9 then (if b < 7 then 5231949791528662919801309 else (if b < 8 then 7619477607066154178938876 else 6318718395291280698492449)) else (if b < 10 then 5370128623745832918220529 else (if b < 11 then 7354482703559741711301039 else 5391851672763253241106798)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5471790482586435813305127 else (if b < 14 then 6007104316216854281815620 else 6716959991044737807230472)) else (if b < 16 then 5831100278818185506493161 else (if b < 17 then 5940343967304544601183428 else 5437687536338606368913316))) else (if b < 21 then (if b < 19 then 6947758099410959483483171 else (if b < 20 then 5212424502449724955765654 else 3705447982723818036724511)) else (if b < 23 then (if b < 22 then 5776913355950756324963138 else 6359162035390729779694275) else (if b < 24 then 7097590206136505003494696 else 4472601824229534449821259))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5021805910734731125989231 else (if b < 27 then 4930169906073509710849889 else 5213820071816253421188968)) else (if b < 29 then 6676867179974026768255795 else (if b < 30 then 6211178673552651977103133 else 4762434764216198219876232))) else (if b < 34 then (if b < 32 then 4819887721157372026547050 else (if b < 33 then 5126543191727857320234030 else 5821307600111206109133143)) else (if b < 35 then 5439201644632731354661666 else (if b < 36 then 5483577213979076636101505 else 4467237557133236851704354)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6050537136008412052338058 else (if b < 39 then 3914525474762770431599375 else 4189289369871821563594322)) else (if b < 41 then 4782196419222280257725225 else (if b < 42 then 5316845194076317066778888 else 5134837912754997171019556))) else (if b < 46 then (if b < 44 then 5967055815305467216208817 else (if b < 45 then 6926148423901027869682988 else 7503965820799371621429846)) else (if b < 48 then (if b < 47 then 4874491579215745101961576 else 3478224657807195118960076) else (if b < 49 then 5893106752064860200254871 else 5195764497036451508016745))))))

theorem alpha_row_135 : alphaRow 135 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 135 380000000000000000000000000 alphaValues135
  · intro b
    fin_cases b
    · exact alpha_part_135_0
    · exact alpha_part_135_1
    · exact alpha_part_135_2
    · exact alpha_part_135_3
    · exact alpha_part_135_4
    · exact alpha_part_135_5
    · exact alpha_part_135_6
    · exact alpha_part_135_7
    · exact alpha_part_135_8
    · exact alpha_part_135_9
    · exact alpha_part_135_10
    · exact alpha_part_135_11
    · exact alpha_part_135_12
    · exact alpha_part_135_13
    · exact alpha_part_135_14
    · exact alpha_part_135_15
    · exact alpha_part_135_16
    · exact alpha_part_135_17
    · exact alpha_part_135_18
    · exact alpha_part_135_19
    · exact alpha_part_135_20
    · exact alpha_part_135_21
    · exact alpha_part_135_22
    · exact alpha_part_135_23
    · exact alpha_part_135_24
    · exact alpha_part_135_25
    · exact alpha_part_135_26
    · exact alpha_part_135_27
    · exact alpha_part_135_28
    · exact alpha_part_135_29
    · exact alpha_part_135_30
    · exact alpha_part_135_31
    · exact alpha_part_135_32
    · exact alpha_part_135_33
    · exact alpha_part_135_34
    · exact alpha_part_135_35
    · exact alpha_part_135_36
    · exact alpha_part_135_37
    · exact alpha_part_135_38
    · exact alpha_part_135_39
    · exact alpha_part_135_40
    · exact alpha_part_135_41
    · exact alpha_part_135_42
    · exact alpha_part_135_43
    · exact alpha_part_135_44
    · exact alpha_part_135_45
    · exact alpha_part_135_46
    · exact alpha_part_135_47
    · exact alpha_part_135_48
    · exact alpha_part_135_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
