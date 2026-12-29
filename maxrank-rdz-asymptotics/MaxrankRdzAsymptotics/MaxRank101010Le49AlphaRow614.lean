module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized614 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r6 col / rDen col % 65536) + 1054730858537017655389540 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r16 col / rDen col % 65536) + 932260164133330076549984 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r26 col / rDen col % 65536) + 1173267264353584663499017 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r36 col / rDen col % 65536) + 1144711261088381346376744 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r46 col / rDen col % 65536) + 1335526029924172677295756 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r56 col / rDen col % 65536) + 1156173722050705243853530 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r66 col / rDen col % 65536) + 1152642324007426390873055 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r76 col / rDen col % 65536) + 1194971379185484120793712 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r86 col / rDen col % 65536) + 1053005500724987635065186 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r96 col / rDen col % 65536) + 1191126137072168054254092 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r106 col / rDen col % 65536) + 1131599800612473327629176 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r116 col / rDen col % 65536) + 1199349693971906669777240 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r126 col / rDen col % 65536) + 1282477121892527364639016 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r136 col / rDen col % 65536) + 1128026271832427486392298 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r146 col / rDen col % 65536) + 1229191993931296487912851 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r156 col / rDen col % 65536) + 1159052308166685259255766 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r166 col / rDen col % 65536) + 1183454695347362815768816 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r176 col / rDen col % 65536) + 1131305330053092919151400 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r186 col / rDen col % 65536) + 1163761456604130060683551 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r196 col / rDen col % 65536) + 1217537717310594070473952 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r206 col / rDen col % 65536) + 1269191089466237973745315 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r216 col / rDen col % 65536) + 1219577005095154549212916 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r226 col / rDen col % 65536) + 1212412404739531893724944 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r236 col / rDen col % 65536) + 1190377259842583742675747 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r246 col / rDen col % 65536) + 1216981884104147332670860 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r256 col / rDen col % 65536) + 1111451939348431275324526 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r266 col / rDen col % 65536) + 1203606142434629896435753 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r276 col / rDen col % 65536) + 1231337046853462849290676 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r286 col / rDen col % 65536) + 1138726295110331330541925 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r296 col / rDen col % 65536) + 1313744481272393054277694 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r306 col / rDen col % 65536) + 1222655971862184486492776 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r316 col / rDen col % 65536) + 1156613022855302701792873 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r326 col / rDen col % 65536) + 1232717245327106207696432 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r336 col / rDen col % 65536) + 1107817492206535990352386 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r346 col / rDen col % 65536) + 1196324355114209001382213 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r356 col / rDen col % 65536) + 1167531981937562764416064 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r366 col / rDen col % 65536) + 1425778171559638644867601 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r376 col / rDen col % 65536) + 1147542649601145037897216 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r386 col / rDen col % 65536) + 1258381297294639277612233 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r396 col / rDen col % 65536) + 1172761625280457966649224 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r406 col / rDen col % 65536) + 1224792934139495791332931 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r416 col / rDen col % 65536) + 1208368444116470035912813 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r426 col / rDen col % 65536) + 1237226119297260303290536 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r436 col / rDen col % 65536) + 1315923173015465411853296 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r446 col / rDen col % 65536) + 1338479891275679539169140 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r456 col / rDen col % 65536) + 1193539005634981594932146 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r466 col / rDen col % 65536) + 1217008473824185766105716 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r476 col / rDen col % 65536) + 1016913094027647740841203 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r486 col / rDen col % 65536) + 1181929602957149570072280 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 175907001842593885191296983 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_614 (col : Nat) : specialized614 col = jrNat 614 col := by
  rfl

def alphaSpecial614 (b : Nat) : Nat :=
  sumNat (fun j => (specialized614 (20*b+j) - if 614 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_614 (b : Nat) : alphaPart 614 b = alphaSpecial614 b := by
  unfold alphaPart alphaSpecial614
  simp only [specialized_correct_614]

theorem alpha_part_614_0 : alphaPart 614 0 = 5406530344369478006341395 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_1 : alphaPart 614 1 = 3420023883754359983728489 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_2 : alphaPart 614 2 = 5859185572693248047965280 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_3 : alphaPart 614 3 = 5796106315214667747127036 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_4 : alphaPart 614 4 = 4793603279017692062778517 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_5 : alphaPart 614 5 = 4551540944831375168204344 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_6 : alphaPart 614 6 = 4306752755772205738273825 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_7 : alphaPart 614 7 = 5350889570850232235068509 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_8 : alphaPart 614 8 = 6346391839003911356948047 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_9 : alphaPart 614 9 = 4996516433797010611564033 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_10 : alphaPart 614 10 = 4272749240196105391392348 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_11 : alphaPart 614 11 = 5089255789917614444677060 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_12 : alphaPart 614 12 = 3983346517790641885977564 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_13 : alphaPart 614 13 = 7012454388461301940396477 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_14 : alphaPart 614 14 = 4020212479081738920197194 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_15 : alphaPart 614 15 = 6266876056232919537447466 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_16 : alphaPart 614 16 = 6011143966278693371141496 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_17 : alphaPart 614 17 = 5017869846102071527281524 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_18 : alphaPart 614 18 = 6640231060346953295378302 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_19 : alphaPart 614 19 = 5818939831331620023259491 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_20 : alphaPart 614 20 = 4937039874161118086235967 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_21 : alphaPart 614 21 = 6786144124628313566408350 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_22 : alphaPart 614 22 = 4171600839397246964362568 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_23 : alphaPart 614 23 = 4987083930867826919423288 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_24 : alphaPart 614 24 = 4489178721463989716236554 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_25 : alphaPart 614 25 = 4356380601867055993262947 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_26 : alphaPart 614 26 = 3896817265488283794692747 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_27 : alphaPart 614 27 = 3879273494522008518294034 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_28 : alphaPart 614 28 = 4756910079582753610028291 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_29 : alphaPart 614 29 = 4756763979790195180608211 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_30 : alphaPart 614 30 = 4721416380102254997788005 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_31 : alphaPart 614 31 = 4321977028770087003100328 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_32 : alphaPart 614 32 = 6666261346829054731280430 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_33 : alphaPart 614 33 = 5367435477607928951536488 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_34 : alphaPart 614 34 = 6404364445463957054630444 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_35 : alphaPart 614 35 = 7495386210728067460533666 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_36 : alphaPart 614 36 = 5393777580343510231020843 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_37 : alphaPart 614 37 = 4083747766749823662406605 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_38 : alphaPart 614 38 = 5659224886566742706549096 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_39 : alphaPart 614 39 = 5896500433812927442109783 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_40 : alphaPart 614 40 = 4860053361764528075802723 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_41 : alphaPart 614 41 = 5758174517440174005612996 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_42 : alphaPart 614 42 = 5197748114605623262577339 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_43 : alphaPart 614 43 = 5895152855369868350304027 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_44 : alphaPart 614 44 = 5409679887716403628985079 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_45 : alphaPart 614 45 = 5060335207415049630342638 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_46 : alphaPart 614 46 = 5757179712168532640969327 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_47 : alphaPart 614 47 = 5157470459488633888710349 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_48 : alphaPart 614 48 = 4176500458843135394488957 := by
  rw [alpha_special_eq_614]
  decide +kernel
theorem alpha_part_614_49 : alphaPart 614 49 = 4879037760983135144984583 := by
  rw [alpha_special_eq_614]
  decide +kernel

def alphaValues614 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5406530344369478006341395 else (if b < 2 then 3420023883754359983728489 else 5859185572693248047965280)) else (if b < 4 then 5796106315214667747127036 else (if b < 5 then 4793603279017692062778517 else 4551540944831375168204344))) else (if b < 9 then (if b < 7 then 4306752755772205738273825 else (if b < 8 then 5350889570850232235068509 else 6346391839003911356948047)) else (if b < 10 then 4996516433797010611564033 else (if b < 11 then 4272749240196105391392348 else 5089255789917614444677060)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3983346517790641885977564 else (if b < 14 then 7012454388461301940396477 else 4020212479081738920197194)) else (if b < 16 then 6266876056232919537447466 else (if b < 17 then 6011143966278693371141496 else 5017869846102071527281524))) else (if b < 21 then (if b < 19 then 6640231060346953295378302 else (if b < 20 then 5818939831331620023259491 else 4937039874161118086235967)) else (if b < 23 then (if b < 22 then 6786144124628313566408350 else 4171600839397246964362568) else (if b < 24 then 4987083930867826919423288 else 4489178721463989716236554))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4356380601867055993262947 else (if b < 27 then 3896817265488283794692747 else 3879273494522008518294034)) else (if b < 29 then 4756910079582753610028291 else (if b < 30 then 4756763979790195180608211 else 4721416380102254997788005))) else (if b < 34 then (if b < 32 then 4321977028770087003100328 else (if b < 33 then 6666261346829054731280430 else 5367435477607928951536488)) else (if b < 35 then 6404364445463957054630444 else (if b < 36 then 7495386210728067460533666 else 5393777580343510231020843)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4083747766749823662406605 else (if b < 39 then 5659224886566742706549096 else 5896500433812927442109783)) else (if b < 41 then 4860053361764528075802723 else (if b < 42 then 5758174517440174005612996 else 5197748114605623262577339))) else (if b < 46 then (if b < 44 then 5895152855369868350304027 else (if b < 45 then 5409679887716403628985079 else 5060335207415049630342638)) else (if b < 48 then (if b < 47 then 5757179712168532640969327 else 5157470459488633888710349) else (if b < 49 then 4176500458843135394488957 else 4879037760983135144984583))))))

theorem alpha_row_614 : alphaRow 614 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 614 380000000000000000000000000 alphaValues614
  · intro b
    fin_cases b
    · exact alpha_part_614_0
    · exact alpha_part_614_1
    · exact alpha_part_614_2
    · exact alpha_part_614_3
    · exact alpha_part_614_4
    · exact alpha_part_614_5
    · exact alpha_part_614_6
    · exact alpha_part_614_7
    · exact alpha_part_614_8
    · exact alpha_part_614_9
    · exact alpha_part_614_10
    · exact alpha_part_614_11
    · exact alpha_part_614_12
    · exact alpha_part_614_13
    · exact alpha_part_614_14
    · exact alpha_part_614_15
    · exact alpha_part_614_16
    · exact alpha_part_614_17
    · exact alpha_part_614_18
    · exact alpha_part_614_19
    · exact alpha_part_614_20
    · exact alpha_part_614_21
    · exact alpha_part_614_22
    · exact alpha_part_614_23
    · exact alpha_part_614_24
    · exact alpha_part_614_25
    · exact alpha_part_614_26
    · exact alpha_part_614_27
    · exact alpha_part_614_28
    · exact alpha_part_614_29
    · exact alpha_part_614_30
    · exact alpha_part_614_31
    · exact alpha_part_614_32
    · exact alpha_part_614_33
    · exact alpha_part_614_34
    · exact alpha_part_614_35
    · exact alpha_part_614_36
    · exact alpha_part_614_37
    · exact alpha_part_614_38
    · exact alpha_part_614_39
    · exact alpha_part_614_40
    · exact alpha_part_614_41
    · exact alpha_part_614_42
    · exact alpha_part_614_43
    · exact alpha_part_614_44
    · exact alpha_part_614_45
    · exact alpha_part_614_46
    · exact alpha_part_614_47
    · exact alpha_part_614_48
    · exact alpha_part_614_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
