module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized103 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175148506055060690163564562 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_103 (col : Nat) : specialized103 col = jrNat 103 col := by
  rfl

def alphaSpecial103 (b : Nat) : Nat :=
  sumNat (fun j => (specialized103 (20*b+j) - if 103 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_103 (b : Nat) : alphaPart 103 b = alphaSpecial103 b := by
  unfold alphaPart alphaSpecial103
  simp only [specialized_correct_103]

theorem alpha_part_103_0 : alphaPart 103 0 = 4644362203498637328343684 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_1 : alphaPart 103 1 = 4931943529224044236749229 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_2 : alphaPart 103 2 = 5510436295274946065666889 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_3 : alphaPart 103 3 = 6051429057642481058077761 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_4 : alphaPart 103 4 = 5644039392126562812008748 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_5 : alphaPart 103 5 = 6452651696416916531113596 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_6 : alphaPart 103 6 = 6442353622545438851743473 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_7 : alphaPart 103 7 = 6135981902430105707640335 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_8 : alphaPart 103 8 = 5819048618607714629594373 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_9 : alphaPart 103 9 = 6093557078056765645038691 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_10 : alphaPart 103 10 = 6090082202095082641277193 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_11 : alphaPart 103 11 = 6890459900011232771971788 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_12 : alphaPart 103 12 = 5431570047117413636834137 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_13 : alphaPart 103 13 = 6578289328584126550674340 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_14 : alphaPart 103 14 = 7567712820365127971664191 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_15 : alphaPart 103 15 = 3738985690858689366446132 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_16 : alphaPart 103 16 = 7409891338029828251329676 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_17 : alphaPart 103 17 = 5981444467851693056227444 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_18 : alphaPart 103 18 = 4426145837140405050831036 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_19 : alphaPart 103 19 = 5408496755538921984836507 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_20 : alphaPart 103 20 = 4985788360292036472989864 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_21 : alphaPart 103 21 = 7142908239042055610375520 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_22 : alphaPart 103 22 = 4416900898649513326895853 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_23 : alphaPart 103 23 = 5258535880607997761844604 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_24 : alphaPart 103 24 = 6300253935396213143393483 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_25 : alphaPart 103 25 = 5082497639027603121024991 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_26 : alphaPart 103 26 = 5096133112434248467872333 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_27 : alphaPart 103 27 = 6169623034981624932995842 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_28 : alphaPart 103 28 = 5937003861380702154721154 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_29 : alphaPart 103 29 = 3703417807496283685352928 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_30 : alphaPart 103 30 = 6326682434836094703911622 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_31 : alphaPart 103 31 = 5432137415126844536435489 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_32 : alphaPart 103 32 = 6267066197227464007545363 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_33 : alphaPart 103 33 = 5570348198771740356538418 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_34 : alphaPart 103 34 = 7188497220100097235047719 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_35 : alphaPart 103 35 = 4731731028330943138687748 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_36 : alphaPart 103 36 = 3892224930445760951214500 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_37 : alphaPart 103 37 = 6860988185899445244509807 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_38 : alphaPart 103 38 = 4892421108116378941511247 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_39 : alphaPart 103 39 = 5791896037327285216062986 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_40 : alphaPart 103 40 = 5204637163510274682027846 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_41 : alphaPart 103 41 = 4887975013596893136780390 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_42 : alphaPart 103 42 = 5408366712161905741288639 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_43 : alphaPart 103 43 = 5426842216641586212484958 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_44 : alphaPart 103 44 = 5824016068572543892725482 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_45 : alphaPart 103 45 = 6024607752379884192262400 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_46 : alphaPart 103 46 = 4274202146082825813075829 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_47 : alphaPart 103 47 = 5371904075956970890613551 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_48 : alphaPart 103 48 = 5592521524728787402283478 := by
  rw [alpha_special_eq_103]
  decide +kernel
theorem alpha_part_103_49 : alphaPart 103 49 = 7265336339046327971458587 := by
  rw [alpha_special_eq_103]
  decide +kernel

def alphaValues103 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4644362203498637328343684 else (if b < 2 then 4931943529224044236749229 else 5510436295274946065666889)) else (if b < 4 then 6051429057642481058077761 else (if b < 5 then 5644039392126562812008748 else 6452651696416916531113596))) else (if b < 9 then (if b < 7 then 6442353622545438851743473 else (if b < 8 then 6135981902430105707640335 else 5819048618607714629594373)) else (if b < 10 then 6093557078056765645038691 else (if b < 11 then 6090082202095082641277193 else 6890459900011232771971788)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5431570047117413636834137 else (if b < 14 then 6578289328584126550674340 else 7567712820365127971664191)) else (if b < 16 then 3738985690858689366446132 else (if b < 17 then 7409891338029828251329676 else 5981444467851693056227444))) else (if b < 21 then (if b < 19 then 4426145837140405050831036 else (if b < 20 then 5408496755538921984836507 else 4985788360292036472989864)) else (if b < 23 then (if b < 22 then 7142908239042055610375520 else 4416900898649513326895853) else (if b < 24 then 5258535880607997761844604 else 6300253935396213143393483))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5082497639027603121024991 else (if b < 27 then 5096133112434248467872333 else 6169623034981624932995842)) else (if b < 29 then 5937003861380702154721154 else (if b < 30 then 3703417807496283685352928 else 6326682434836094703911622))) else (if b < 34 then (if b < 32 then 5432137415126844536435489 else (if b < 33 then 6267066197227464007545363 else 5570348198771740356538418)) else (if b < 35 then 7188497220100097235047719 else (if b < 36 then 4731731028330943138687748 else 3892224930445760951214500)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6860988185899445244509807 else (if b < 39 then 4892421108116378941511247 else 5791896037327285216062986)) else (if b < 41 then 5204637163510274682027846 else (if b < 42 then 4887975013596893136780390 else 5408366712161905741288639))) else (if b < 46 then (if b < 44 then 5426842216641586212484958 else (if b < 45 then 5824016068572543892725482 else 6024607752379884192262400)) else (if b < 48 then (if b < 47 then 4274202146082825813075829 else 5371904075956970890613551) else (if b < 49 then 5592521524728787402283478 else 7265336339046327971458587))))))

theorem alpha_row_103 : alphaRow 103 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 103 380000000000000000000000000 alphaValues103
  · intro b
    fin_cases b
    · exact alpha_part_103_0
    · exact alpha_part_103_1
    · exact alpha_part_103_2
    · exact alpha_part_103_3
    · exact alpha_part_103_4
    · exact alpha_part_103_5
    · exact alpha_part_103_6
    · exact alpha_part_103_7
    · exact alpha_part_103_8
    · exact alpha_part_103_9
    · exact alpha_part_103_10
    · exact alpha_part_103_11
    · exact alpha_part_103_12
    · exact alpha_part_103_13
    · exact alpha_part_103_14
    · exact alpha_part_103_15
    · exact alpha_part_103_16
    · exact alpha_part_103_17
    · exact alpha_part_103_18
    · exact alpha_part_103_19
    · exact alpha_part_103_20
    · exact alpha_part_103_21
    · exact alpha_part_103_22
    · exact alpha_part_103_23
    · exact alpha_part_103_24
    · exact alpha_part_103_25
    · exact alpha_part_103_26
    · exact alpha_part_103_27
    · exact alpha_part_103_28
    · exact alpha_part_103_29
    · exact alpha_part_103_30
    · exact alpha_part_103_31
    · exact alpha_part_103_32
    · exact alpha_part_103_33
    · exact alpha_part_103_34
    · exact alpha_part_103_35
    · exact alpha_part_103_36
    · exact alpha_part_103_37
    · exact alpha_part_103_38
    · exact alpha_part_103_39
    · exact alpha_part_103_40
    · exact alpha_part_103_41
    · exact alpha_part_103_42
    · exact alpha_part_103_43
    · exact alpha_part_103_44
    · exact alpha_part_103_45
    · exact alpha_part_103_46
    · exact alpha_part_103_47
    · exact alpha_part_103_48
    · exact alpha_part_103_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
