module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized185 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179458965978566224545688801 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_185 (col : Nat) : specialized185 col = jrNat 185 col := by
  rfl

def alphaSpecial185 (b : Nat) : Nat :=
  sumNat (fun j => (specialized185 (20*b+j) - if 185 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_185 (b : Nat) : alphaPart 185 b = alphaSpecial185 b := by
  unfold alphaPart alphaSpecial185
  simp only [specialized_correct_185]

theorem alpha_part_185_0 : alphaPart 185 0 = 6238464183197256475837525 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_1 : alphaPart 185 1 = 4754853101948773534100106 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_2 : alphaPart 185 2 = 6412299148488318038048739 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_3 : alphaPart 185 3 = 5188588693879959788411321 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_4 : alphaPart 185 4 = 5894073596641259337034808 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_5 : alphaPart 185 5 = 4982503615096635563948123 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_6 : alphaPart 185 6 = 5775262714566652493739831 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_7 : alphaPart 185 7 = 5449693174194032722017747 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_8 : alphaPart 185 8 = 5636359286253835596105794 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_9 : alphaPart 185 9 = 4498281602460662755284293 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_10 : alphaPart 185 10 = 5228483488952597457079490 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_11 : alphaPart 185 11 = 5381945160150811075616065 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_12 : alphaPart 185 12 = 5959998402753496390523386 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_13 : alphaPart 185 13 = 6487199036366528775030629 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_14 : alphaPart 185 14 = 6627799059087558343099480 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_15 : alphaPart 185 15 = 7247240753992352067030513 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_16 : alphaPart 185 16 = 4326722291956434825474125 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_17 : alphaPart 185 17 = 6251805480255561967134141 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_18 : alphaPart 185 18 = 6654528140569416048001235 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_19 : alphaPart 185 19 = 6119438309953913319621363 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_20 : alphaPart 185 20 = 4098167454513101212399782 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_21 : alphaPart 185 21 = 6465995189040915540038560 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_22 : alphaPart 185 22 = 4797771544654727193635656 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_23 : alphaPart 185 23 = 6207892319645287984144037 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_24 : alphaPart 185 24 = 6009781850202266940758431 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_25 : alphaPart 185 25 = 5794832185875163835720109 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_26 : alphaPart 185 26 = 5099667044139354885866565 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_27 : alphaPart 185 27 = 6967542018619618600905769 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_28 : alphaPart 185 28 = 7249504262091229889401247 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_29 : alphaPart 185 29 = 4352616621462273853212105 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_30 : alphaPart 185 30 = 4310211200163302563143147 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_31 : alphaPart 185 31 = 6214363786394358462937088 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_32 : alphaPart 185 32 = 6333063737972846399418593 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_33 : alphaPart 185 33 = 5454386627380717114145287 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_34 : alphaPart 185 34 = 5293161965709375557666885 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_35 : alphaPart 185 35 = 4503211301954172601233603 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_36 : alphaPart 185 36 = 4738771896160754036836539 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_37 : alphaPart 185 37 = 5760974290843300705886358 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_38 : alphaPart 185 38 = 6520560742282352687406341 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_39 : alphaPart 185 39 = 6528472872237060872817546 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_40 : alphaPart 185 40 = 4411053450315760132298714 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_41 : alphaPart 185 41 = 5148610999326368128689211 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_42 : alphaPart 185 42 = 6131184158456581312022647 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_43 : alphaPart 185 43 = 5930671923242538603849399 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_44 : alphaPart 185 44 = 4752688764967245210915290 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_45 : alphaPart 185 45 = 5676448665729680648474224 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_46 : alphaPart 185 46 = 7024603427756082381479375 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_47 : alphaPart 185 47 = 6218016120371601556322544 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_48 : alphaPart 185 48 = 5139212372246129853053852 := by
  rw [alpha_special_eq_185]
  decide +kernel
theorem alpha_part_185_49 : alphaPart 185 49 = 5575042331278407337532024 := by
  rw [alpha_special_eq_185]
  decide +kernel

def alphaValues185 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6238464183197256475837525 else (if b < 2 then 4754853101948773534100106 else 6412299148488318038048739)) else (if b < 4 then 5188588693879959788411321 else (if b < 5 then 5894073596641259337034808 else 4982503615096635563948123))) else (if b < 9 then (if b < 7 then 5775262714566652493739831 else (if b < 8 then 5449693174194032722017747 else 5636359286253835596105794)) else (if b < 10 then 4498281602460662755284293 else (if b < 11 then 5228483488952597457079490 else 5381945160150811075616065)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5959998402753496390523386 else (if b < 14 then 6487199036366528775030629 else 6627799059087558343099480)) else (if b < 16 then 7247240753992352067030513 else (if b < 17 then 4326722291956434825474125 else 6251805480255561967134141))) else (if b < 21 then (if b < 19 then 6654528140569416048001235 else (if b < 20 then 6119438309953913319621363 else 4098167454513101212399782)) else (if b < 23 then (if b < 22 then 6465995189040915540038560 else 4797771544654727193635656) else (if b < 24 then 6207892319645287984144037 else 6009781850202266940758431))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5794832185875163835720109 else (if b < 27 then 5099667044139354885866565 else 6967542018619618600905769)) else (if b < 29 then 7249504262091229889401247 else (if b < 30 then 4352616621462273853212105 else 4310211200163302563143147))) else (if b < 34 then (if b < 32 then 6214363786394358462937088 else (if b < 33 then 6333063737972846399418593 else 5454386627380717114145287)) else (if b < 35 then 5293161965709375557666885 else (if b < 36 then 4503211301954172601233603 else 4738771896160754036836539)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5760974290843300705886358 else (if b < 39 then 6520560742282352687406341 else 6528472872237060872817546)) else (if b < 41 then 4411053450315760132298714 else (if b < 42 then 5148610999326368128689211 else 6131184158456581312022647))) else (if b < 46 then (if b < 44 then 5930671923242538603849399 else (if b < 45 then 4752688764967245210915290 else 5676448665729680648474224)) else (if b < 48 then (if b < 47 then 7024603427756082381479375 else 6218016120371601556322544) else (if b < 49 then 5139212372246129853053852 else 5575042331278407337532024))))))

theorem alpha_row_185 : alphaRow 185 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 185 380000000000000000000000000 alphaValues185
  · intro b
    fin_cases b
    · exact alpha_part_185_0
    · exact alpha_part_185_1
    · exact alpha_part_185_2
    · exact alpha_part_185_3
    · exact alpha_part_185_4
    · exact alpha_part_185_5
    · exact alpha_part_185_6
    · exact alpha_part_185_7
    · exact alpha_part_185_8
    · exact alpha_part_185_9
    · exact alpha_part_185_10
    · exact alpha_part_185_11
    · exact alpha_part_185_12
    · exact alpha_part_185_13
    · exact alpha_part_185_14
    · exact alpha_part_185_15
    · exact alpha_part_185_16
    · exact alpha_part_185_17
    · exact alpha_part_185_18
    · exact alpha_part_185_19
    · exact alpha_part_185_20
    · exact alpha_part_185_21
    · exact alpha_part_185_22
    · exact alpha_part_185_23
    · exact alpha_part_185_24
    · exact alpha_part_185_25
    · exact alpha_part_185_26
    · exact alpha_part_185_27
    · exact alpha_part_185_28
    · exact alpha_part_185_29
    · exact alpha_part_185_30
    · exact alpha_part_185_31
    · exact alpha_part_185_32
    · exact alpha_part_185_33
    · exact alpha_part_185_34
    · exact alpha_part_185_35
    · exact alpha_part_185_36
    · exact alpha_part_185_37
    · exact alpha_part_185_38
    · exact alpha_part_185_39
    · exact alpha_part_185_40
    · exact alpha_part_185_41
    · exact alpha_part_185_42
    · exact alpha_part_185_43
    · exact alpha_part_185_44
    · exact alpha_part_185_45
    · exact alpha_part_185_46
    · exact alpha_part_185_47
    · exact alpha_part_185_48
    · exact alpha_part_185_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
