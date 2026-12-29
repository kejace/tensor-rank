module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized105 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1312144920889693514418026 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r985 col / rDen col % 65536))) + (1196455924013558113859680 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r995 col / rDen col % 65536))) + (1146683618582581307299534 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1005 col / rDen col % 65536))) + (1168615836021307629965314 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1015 col / rDen col % 65536))) + (1400748904378677666265309 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1025 col / rDen col % 65536))) + (1273097789584468121860352 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1035 col / rDen col % 65536))) + (1290377974099839829734118 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1045 col / rDen col % 65536))) + (1193898253980809596042228 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1055 col / rDen col % 65536))) + (1218761944758371980667788 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1065 col / rDen col % 65536))) + (1237499468624335642325515 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1075 col / rDen col % 65536))) + (1223740033273125138393511 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1085 col / rDen col % 65536))) + (1202535411011835699384576 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1095 col / rDen col % 65536))) + (1158987334020322641887021 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1105 col / rDen col % 65536))) + (911233663085135379869120 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1115 col / rDen col % 65536))) + (1228025057425737848782816 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1125 col / rDen col % 65536))) + (1363826955122187749995728 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1135 col / rDen col % 65536))) + (1127948356284214053105266 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1145 col / rDen col % 65536))) + (1135539395026693156801984 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1155 col / rDen col % 65536))) + (1270293108589962338783200 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1165 col / rDen col % 65536))) + (1218568819252306786628716 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1175 col / rDen col % 65536))) + (1219081607703803881434244 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1185 col / rDen col % 65536))) + (1073399520344760831572160 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1195 col / rDen col % 65536))) + (1189977413094423063642242 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1205 col / rDen col % 65536))) + (1234036146042351561423592 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1215 col / rDen col % 65536))) + (1181783579671577992960901 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1225 col / rDen col % 65536))) + (1248131021223461265026562 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1235 col / rDen col % 65536))) + (985813357012917864809610 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1245 col / rDen col % 65536))) + (1195679343727873020070226 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1255 col / rDen col % 65536))) + (1238493497521469159657506 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1265 col / rDen col % 65536))) + (1213070812201291639539120 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1275 col / rDen col % 65536))) + (1218745061006764759057516 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1285 col / rDen col % 65536))) + (1262483727060106513345954 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1295 col / rDen col % 65536))) + (1218459836744693173819008 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1305 col / rDen col % 65536))) + (1190170037274292263465124 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1315 col / rDen col % 65536))) + (1072222786219559141795776 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1325 col / rDen col % 65536))) + (1162595919671609198480304 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1335 col / rDen col % 65536))) + (1193738902570186683944800 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1345 col / rDen col % 65536))) + (1151552698086860686361097 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1355 col / rDen col % 65536))) + (1099291081357917915878887 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1365 col / rDen col % 65536))) + (1220605713578829703803008 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1375 col / rDen col % 65536))) + (1293417085825728073239616 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1385 col / rDen col % 65536))) + (1127026312902723561135088 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1395 col / rDen col % 65536))) + (1020288872644857172678965 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1405 col / rDen col % 65536))) + (1314730960326370165015043 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1415 col / rDen col % 65536))) + (1373904066352643365226074 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1425 col / rDen col % 65536))) + (1368862021313273045570554 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1435 col / rDen col % 65536))) + (1208339534899267611834347 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1445 col / rDen col % 65536))) + (1474643227910907155090440 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1455 col / rDen col % 65536))) + (1067162619154409878772376 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177170450509581045791628617 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_105 (col : Nat) : specialized105 col = jrNat 105 col := by
  rfl

def alphaSpecial105 (b : Nat) : Nat :=
  sumNat (fun j => (specialized105 (20*b+j) - if 105 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_105 (b : Nat) : alphaPart 105 b = alphaSpecial105 b := by
  unfold alphaPart alphaSpecial105
  simp only [specialized_correct_105]

theorem alpha_part_105_0 : alphaPart 105 0 = 7043613478410301167668596 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_1 : alphaPart 105 1 = 5256710617389062825604880 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_2 : alphaPart 105 2 = 6972254361508729775745114 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_3 : alphaPart 105 3 = 6099564631090070042798962 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_4 : alphaPart 105 4 = 7050815918395968682005930 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_5 : alphaPart 105 5 = 4758854014755890879648627 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_6 : alphaPart 105 6 = 4838778703506858692700615 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_7 : alphaPart 105 7 = 5967786545921258861496410 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_8 : alphaPart 105 8 = 6330468456025242543398450 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_9 : alphaPart 105 9 = 6763920601621663732816130 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_10 : alphaPart 105 10 = 4500093486878606560032762 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_11 : alphaPart 105 11 = 5890313124379556682620077 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_12 : alphaPart 105 12 = 5445664514251160930848996 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_13 : alphaPart 105 13 = 4817670093164514833463981 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_14 : alphaPart 105 14 = 5894255243938025136207476 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_15 : alphaPart 105 15 = 3823984020601237388176918 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_16 : alphaPart 105 16 = 6999500176766357970292159 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_17 : alphaPart 105 17 = 5576846494682931219616120 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_18 : alphaPart 105 18 = 5887547783593418160044093 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_19 : alphaPart 105 19 = 6409391368433758994173359 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_20 : alphaPart 105 20 = 4822150949411541184053745 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_21 : alphaPart 105 21 = 7316836675224115356353295 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_22 : alphaPart 105 22 = 6674620144110854407030503 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_23 : alphaPart 105 23 = 5439084690514425595795029 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_24 : alphaPart 105 24 = 4415920729227410178828908 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_25 : alphaPart 105 25 = 3863876401443440116632032 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_26 : alphaPart 105 26 = 6410420324437217955727835 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_27 : alphaPart 105 27 = 6509804934404409680097993 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_28 : alphaPart 105 28 = 6020723446630213195160039 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_29 : alphaPart 105 29 = 5264868337181196244296448 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_30 : alphaPart 105 30 = 5708570215046002600487519 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_31 : alphaPart 105 31 = 4962101632374057190670660 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_32 : alphaPart 105 32 = 4460818945134309287781675 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_33 : alphaPart 105 33 = 5569095774161208297187008 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_34 : alphaPart 105 34 = 4632440710369733795190846 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_35 : alphaPart 105 35 = 6866696092849790398420432 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_36 : alphaPart 105 36 = 5206754851607226865284498 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_37 : alphaPart 105 37 = 4147982547741725517794258 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_38 : alphaPart 105 38 = 4897817629618082761741920 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_39 : alphaPart 105 39 = 4602266298112020463782036 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_40 : alphaPart 105 40 = 5794697481480637966614583 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_41 : alphaPart 105 41 = 4743248771113013491614946 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_42 : alphaPart 105 42 = 5604333566413277634851691 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_43 : alphaPart 105 43 = 5423065896017624579279583 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_44 : alphaPart 105 44 = 5227769824841371475594706 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_45 : alphaPart 105 45 = 4241423521265102651465933 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_46 : alphaPart 105 46 = 5466071980143596136223301 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_47 : alphaPart 105 47 = 6223642345897884073084958 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_48 : alphaPart 105 48 = 4920631594370129224164529 := by
  rw [alpha_special_eq_105]
  decide +kernel
theorem alpha_part_105_49 : alphaPart 105 49 = 6344341761763996281641599 := by
  rw [alpha_special_eq_105]
  decide +kernel

def alphaValues105 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7043613478410301167668596 else (if b < 2 then 5256710617389062825604880 else 6972254361508729775745114)) else (if b < 4 then 6099564631090070042798962 else (if b < 5 then 7050815918395968682005930 else 4758854014755890879648627))) else (if b < 9 then (if b < 7 then 4838778703506858692700615 else (if b < 8 then 5967786545921258861496410 else 6330468456025242543398450)) else (if b < 10 then 6763920601621663732816130 else (if b < 11 then 4500093486878606560032762 else 5890313124379556682620077)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5445664514251160930848996 else (if b < 14 then 4817670093164514833463981 else 5894255243938025136207476)) else (if b < 16 then 3823984020601237388176918 else (if b < 17 then 6999500176766357970292159 else 5576846494682931219616120))) else (if b < 21 then (if b < 19 then 5887547783593418160044093 else (if b < 20 then 6409391368433758994173359 else 4822150949411541184053745)) else (if b < 23 then (if b < 22 then 7316836675224115356353295 else 6674620144110854407030503) else (if b < 24 then 5439084690514425595795029 else 4415920729227410178828908))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3863876401443440116632032 else (if b < 27 then 6410420324437217955727835 else 6509804934404409680097993)) else (if b < 29 then 6020723446630213195160039 else (if b < 30 then 5264868337181196244296448 else 5708570215046002600487519))) else (if b < 34 then (if b < 32 then 4962101632374057190670660 else (if b < 33 then 4460818945134309287781675 else 5569095774161208297187008)) else (if b < 35 then 4632440710369733795190846 else (if b < 36 then 6866696092849790398420432 else 5206754851607226865284498)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4147982547741725517794258 else (if b < 39 then 4897817629618082761741920 else 4602266298112020463782036)) else (if b < 41 then 5794697481480637966614583 else (if b < 42 then 4743248771113013491614946 else 5604333566413277634851691))) else (if b < 46 then (if b < 44 then 5423065896017624579279583 else (if b < 45 then 5227769824841371475594706 else 4241423521265102651465933)) else (if b < 48 then (if b < 47 then 5466071980143596136223301 else 6223642345897884073084958) else (if b < 49 then 4920631594370129224164529 else 6344341761763996281641599))))))

theorem alpha_row_105 : alphaRow 105 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 105 380000000000000000000000000 alphaValues105
  · intro b
    fin_cases b
    · exact alpha_part_105_0
    · exact alpha_part_105_1
    · exact alpha_part_105_2
    · exact alpha_part_105_3
    · exact alpha_part_105_4
    · exact alpha_part_105_5
    · exact alpha_part_105_6
    · exact alpha_part_105_7
    · exact alpha_part_105_8
    · exact alpha_part_105_9
    · exact alpha_part_105_10
    · exact alpha_part_105_11
    · exact alpha_part_105_12
    · exact alpha_part_105_13
    · exact alpha_part_105_14
    · exact alpha_part_105_15
    · exact alpha_part_105_16
    · exact alpha_part_105_17
    · exact alpha_part_105_18
    · exact alpha_part_105_19
    · exact alpha_part_105_20
    · exact alpha_part_105_21
    · exact alpha_part_105_22
    · exact alpha_part_105_23
    · exact alpha_part_105_24
    · exact alpha_part_105_25
    · exact alpha_part_105_26
    · exact alpha_part_105_27
    · exact alpha_part_105_28
    · exact alpha_part_105_29
    · exact alpha_part_105_30
    · exact alpha_part_105_31
    · exact alpha_part_105_32
    · exact alpha_part_105_33
    · exact alpha_part_105_34
    · exact alpha_part_105_35
    · exact alpha_part_105_36
    · exact alpha_part_105_37
    · exact alpha_part_105_38
    · exact alpha_part_105_39
    · exact alpha_part_105_40
    · exact alpha_part_105_41
    · exact alpha_part_105_42
    · exact alpha_part_105_43
    · exact alpha_part_105_44
    · exact alpha_part_105_45
    · exact alpha_part_105_46
    · exact alpha_part_105_47
    · exact alpha_part_105_48
    · exact alpha_part_105_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
