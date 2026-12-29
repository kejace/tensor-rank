module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized444 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1267986097549440550091878 * (r4 col / rDen col % 65536) + 1150942204261911926991886 * (r494 col / rDen col % 65536) + 1170472080885899338664381 * (r984 col / rDen col % 65536))) + (1097389848414653340848916 * (r14 col / rDen col % 65536) + 1464454042609885807368844 * (r504 col / rDen col % 65536) + 1133839592424243580947271 * (r994 col / rDen col % 65536))) + (1140763717006427825190925 * (r24 col / rDen col % 65536) + 1175357270682332133212488 * (r514 col / rDen col % 65536) + 1311737331297143637498088 * (r1004 col / rDen col % 65536))) + (1168877817693015882943768 * (r34 col / rDen col % 65536) + 1175753235279380880069676 * (r524 col / rDen col % 65536) + 1276677541735756290195426 * (r1014 col / rDen col % 65536))) + (1159362624791971309007305 * (r44 col / rDen col % 65536) + 1189569343931761138791527 * (r534 col / rDen col % 65536) + 1238920809154753360196935 * (r1024 col / rDen col % 65536))) + (1309683361037909550457333 * (r54 col / rDen col % 65536) + 1174987931793887809163587 * (r544 col / rDen col % 65536) + 1065356863436000242412479 * (r1034 col / rDen col % 65536))) + (1297250579983549644697118 * (r64 col / rDen col % 65536) + 1114079097483868605728692 * (r554 col / rDen col % 65536) + 1156829462273032882990744 * (r1044 col / rDen col % 65536))) + (1049970136995589129772960 * (r74 col / rDen col % 65536) + 1212947200854271099669528 * (r564 col / rDen col % 65536) + 1204825956776025691140604 * (r1054 col / rDen col % 65536))) + (1095436659581801122666456 * (r84 col / rDen col % 65536) + 1164592676367393516077087 * (r574 col / rDen col % 65536) + 1241013499618856153030056 * (r1064 col / rDen col % 65536))) + (1190315928181453305755680 * (r94 col / rDen col % 65536) + 1294403541197388642514504 * (r584 col / rDen col % 65536) + 1157862653819860085141008 * (r1074 col / rDen col % 65536))) + (1119277691406688922190796 * (r104 col / rDen col % 65536) + 1456975000734521705425696 * (r594 col / rDen col % 65536) + 1143361760799265637824792 * (r1084 col / rDen col % 65536))) + (1197944722816322582313604 * (r114 col / rDen col % 65536) + 1211225366379632709264968 * (r604 col / rDen col % 65536) + 1107017176432132114840072 * (r1094 col / rDen col % 65536))) + (1153866077158385325116572 * (r124 col / rDen col % 65536) + 1302091508968443752873740 * (r614 col / rDen col % 65536) + 1119300845344635917319245 * (r1104 col / rDen col % 65536))) + (1187396713828870757316220 * (r134 col / rDen col % 65536) + 1279998806944851361112170 * (r624 col / rDen col % 65536) + 1147659699129012357380950 * (r1114 col / rDen col % 65536))) + (1190386317017346198680551 * (r144 col / rDen col % 65536) + 1180260182663500750237426 * (r634 col / rDen col % 65536) + 1261680306129916757924926 * (r1124 col / rDen col % 65536))) + (1221311335130828633885146 * (r154 col / rDen col % 65536) + 1140682386248801746967180 * (r644 col / rDen col % 65536) + 1203325007684332646299246 * (r1134 col / rDen col % 65536))) + (1183932188503462050267616 * (r164 col / rDen col % 65536) + 1200190574115875242270816 * (r654 col / rDen col % 65536) + 1217868615378381142738640 * (r1144 col / rDen col % 65536))) + (1135841105030720414249742 * (r174 col / rDen col % 65536) + 1137418718391933174125236 * (r664 col / rDen col % 65536) + 1321382562620274054473686 * (r1154 col / rDen col % 65536))) + (1149202988176477876827866 * (r184 col / rDen col % 65536) + 1196921316740431492148476 * (r674 col / rDen col % 65536) + 1228126077759589896571096 * (r1164 col / rDen col % 65536))) + (1094168918567932300416676 * (r194 col / rDen col % 65536) + 1355578428977660188378276 * (r684 col / rDen col % 65536) + 992667444205709132156176 * (r1174 col / rDen col % 65536))) + (1426740416379112010136106 * (r204 col / rDen col % 65536) + 1232343716357619276334288 * (r694 col / rDen col % 65536) + 1257898574908262044834336 * (r1184 col / rDen col % 65536))) + (1185466127833514111974141 * (r214 col / rDen col % 65536) + 1253673658052797459152346 * (r704 col / rDen col % 65536) + 1045517210490059549988274 * (r1194 col / rDen col % 65536))) + (1142981995771121873729508 * (r224 col / rDen col % 65536) + 1242555824873025443715528 * (r714 col / rDen col % 65536) + 1198392019071094661896130 * (r1204 col / rDen col % 65536))) + (1206103162912147841783949 * (r234 col / rDen col % 65536) + 1234959500158386625787583 * (r724 col / rDen col % 65536) + 1202226693772161459797867 * (r1214 col / rDen col % 65536))) + (1190729972409307500193440 * (r244 col / rDen col % 65536) + 1224313109626815925275738 * (r734 col / rDen col % 65536) + 1189568614734955621297424 * (r1224 col / rDen col % 65536))) + (1294008573934652817406546 * (r254 col / rDen col % 65536) + 1232020787675153630407411 * (r744 col / rDen col % 65536) + 1226618171535185477084278 * (r1234 col / rDen col % 65536))) + (1195717893080461829779558 * (r264 col / rDen col % 65536) + 1150873391964695144795536 * (r754 col / rDen col % 65536) + 1214425312984609968866656 * (r1244 col / rDen col % 65536))) + (1318784575093345383033166 * (r274 col / rDen col % 65536) + 988736414042927582684746 * (r764 col / rDen col % 65536) + 1149096850357705346592083 * (r1254 col / rDen col % 65536))) + (1149389116818133367336443 * (r284 col / rDen col % 65536) + 1538333515824128088890896 * (r774 col / rDen col % 65536) + 1161531721064965251708336 * (r1264 col / rDen col % 65536))) + (1001129856909750055779220 * (r294 col / rDen col % 65536) + 1213249716132463244985652 * (r784 col / rDen col % 65536) + 1195658949452173949163620 * (r1274 col / rDen col % 65536))) + (1061488883684885473918136 * (r304 col / rDen col % 65536) + 1364728169639546717274036 * (r794 col / rDen col % 65536) + 991567276853895239578200 * (r1284 col / rDen col % 65536))) + (1307380944608695724651854 * (r314 col / rDen col % 65536) + 1157048566654935665345932 * (r804 col / rDen col % 65536) + 1021549544722825383330984 * (r1294 col / rDen col % 65536))) + (1346211766862538530169744 * (r324 col / rDen col % 65536) + 1112954228127468788830296 * (r814 col / rDen col % 65536) + 1148646382721558126213336 * (r1304 col / rDen col % 65536))) + (1171163646554347020607198 * (r334 col / rDen col % 65536) + 1162041597878182055245696 * (r824 col / rDen col % 65536) + 1256397793412309365647616 * (r1314 col / rDen col % 65536))) + (1211775559063447469503363 * (r344 col / rDen col % 65536) + 1207260884234216570352160 * (r834 col / rDen col % 65536) + 1205949371883416431844704 * (r1324 col / rDen col % 65536))) + (1155038578514385849668485 * (r354 col / rDen col % 65536) + 1112661843704353096754533 * (r844 col / rDen col % 65536) + 1236396892206346741190193 * (r1334 col / rDen col % 65536))) + (1131823385779437850179226 * (r364 col / rDen col % 65536) + 1093972783286280518426101 * (r854 col / rDen col % 65536) + 1295567087074875839137010 * (r1344 col / rDen col % 65536))) + (1292652242586938000932352 * (r374 col / rDen col % 65536) + 1182422475278378691978112 * (r864 col / rDen col % 65536) + 1171083729014474756411140 * (r1354 col / rDen col % 65536))) + (1238531954799366127154380 * (r384 col / rDen col % 65536) + 1413570467594412347174859 * (r874 col / rDen col % 65536) + 1268059821897392869994788 * (r1364 col / rDen col % 65536))) + (1203477581011520796076972 * (r394 col / rDen col % 65536) + 1029416753375425494591808 * (r884 col / rDen col % 65536) + 1225891195135375979701744 * (r1374 col / rDen col % 65536))) + (1241857469624094949963651 * (r404 col / rDen col % 65536) + 1317584998607897800862746 * (r894 col / rDen col % 65536) + 1229079925250002118987806 * (r1384 col / rDen col % 65536))) + (1207877956258324480450967 * (r414 col / rDen col % 65536) + 1207928051077928134205049 * (r904 col / rDen col % 65536) + 1244615779406784069861039 * (r1394 col / rDen col % 65536))) + (1173015756062568886898396 * (r424 col / rDen col % 65536) + 1232596281983375480001836 * (r914 col / rDen col % 65536) + 1133478908933997810901844 * (r1404 col / rDen col % 65536))) + (1318569067685675011700620 * (r434 col / rDen col % 65536) + 1272393095473560218312436 * (r924 col / rDen col % 65536) + 1262474715709201215450391 * (r1414 col / rDen col % 65536))) + (1150607642310683163309868 * (r444 col / rDen col % 65536) + 1183560933570064406659423 * (r934 col / rDen col % 65536) + 1251798194774467950818100 * (r1424 col / rDen col % 65536))) + (1206518643852279787816128 * (r454 col / rDen col % 65536) + 1366342482394666574467022 * (r944 col / rDen col % 65536) + 1205392278920793671807904 * (r1434 col / rDen col % 65536))) + (1180553383378485824227054 * (r464 col / rDen col % 65536) + 1176217360725100487317198 * (r954 col / rDen col % 65536) + 1348897629140754887524580 * (r1444 col / rDen col % 65536))) + (1257997448161005524793403 * (r474 col / rDen col % 65536) + 1335196087198023388881144 * (r964 col / rDen col % 65536) + 1252334097322935778298152 * (r1454 col / rDen col % 65536))) + (1207087223942989309135044 * (r484 col / rDen col % 65536) + 1268517774851815734211648 * (r974 col / rDen col % 65536) + 1207298301907394256520720 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177168287291312238314514684 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_444 (col : Nat) : specialized444 col = jrNat 444 col := by
  rfl

def alphaSpecial444 (b : Nat) : Nat :=
  sumNat (fun j => (specialized444 (20*b+j) - if 444 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_444 (b : Nat) : alphaPart 444 b = alphaSpecial444 b := by
  unfold alphaPart alphaSpecial444
  simp only [specialized_correct_444]

theorem alpha_part_444_0 : alphaPart 444 0 = 5435621467854200391543519 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_1 : alphaPart 444 1 = 5508097193850273933318301 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_2 : alphaPart 444 2 = 4425118786178741571319524 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_3 : alphaPart 444 3 = 4922624488534430806969237 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_4 : alphaPart 444 4 = 4103884731630935407884288 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_5 : alphaPart 444 5 = 4173995427732862670395761 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_6 : alphaPart 444 6 = 4602629371461955633647818 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_7 : alphaPart 444 7 = 4549140974603064799430305 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_8 : alphaPart 444 8 = 6367598940553860231188111 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_9 : alphaPart 444 9 = 5610822800077843921357715 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_10 : alphaPart 444 10 = 5828941265873598134457419 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_11 : alphaPart 444 11 = 4629515321984196630292955 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_12 : alphaPart 444 12 = 4698691494285473001896225 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_13 : alphaPart 444 13 = 4249566329351927142128215 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_14 : alphaPart 444 14 = 6495879341355976785976160 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_15 : alphaPart 444 15 = 6579549012857728930971102 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_16 : alphaPart 444 16 = 5593025557331678304896101 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_17 : alphaPart 444 17 = 5872453963250886748873341 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_18 : alphaPart 444 18 = 3097839556019508412606315 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_19 : alphaPart 444 19 = 3844144003475236675850102 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_20 : alphaPart 444 20 = 6226989146360038596046643 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_21 : alphaPart 444 21 = 5266350684256257623071084 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_22 : alphaPart 444 22 = 5175049385685131206476198 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_23 : alphaPart 444 23 = 4797079869663672367596499 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_24 : alphaPart 444 24 = 4346104959681298101826598 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_25 : alphaPart 444 25 = 5237825010007201896502447 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_26 : alphaPart 444 26 = 5034305742863695433347757 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_27 : alphaPart 444 27 = 4237885330815411532235072 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_28 : alphaPart 444 28 = 6185038533142897827729839 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_29 : alphaPart 444 29 = 6230412199926414720840489 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_30 : alphaPart 444 30 = 4557719309436429816916555 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_31 : alphaPart 444 31 = 4358309333665884362730001 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_32 : alphaPart 444 32 = 4880423673814022917398004 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_33 : alphaPart 444 33 = 5200407036677790673670028 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_34 : alphaPart 444 34 = 4299775821316020849481129 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_35 : alphaPart 444 35 = 5303660804620836762692861 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_36 : alphaPart 444 36 = 4718822166558963420061579 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_37 : alphaPart 444 37 = 5147243093710243412072422 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_38 : alphaPart 444 38 = 5974705363259425700066920 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_39 : alphaPart 444 39 = 4933932238372749895027944 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_40 : alphaPart 444 40 = 4986342926642902967467087 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_41 : alphaPart 444 41 = 4735800246256222929694428 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_42 : alphaPart 444 42 = 4652281267160724152365809 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_43 : alphaPart 444 43 = 5663901330762041231348323 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_44 : alphaPart 444 44 = 4342756795335339594243073 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_45 : alphaPart 444 45 = 5435373783978839024810753 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_46 : alphaPart 444 46 = 4435399724222475755310902 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_47 : alphaPart 444 47 = 4803916010661855373522403 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_48 : alphaPart 444 48 = 3808324296258410580316161 := by
  rw [alpha_special_eq_444]
  decide +kernel
theorem alpha_part_444_49 : alphaPart 444 49 = 6103832146947564758887151 := by
  rw [alpha_special_eq_444]
  decide +kernel

def alphaValues444 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5435621467854200391543519 else (if b < 2 then 5508097193850273933318301 else 4425118786178741571319524)) else (if b < 4 then 4922624488534430806969237 else (if b < 5 then 4103884731630935407884288 else 4173995427732862670395761))) else (if b < 9 then (if b < 7 then 4602629371461955633647818 else (if b < 8 then 4549140974603064799430305 else 6367598940553860231188111)) else (if b < 10 then 5610822800077843921357715 else (if b < 11 then 5828941265873598134457419 else 4629515321984196630292955)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4698691494285473001896225 else (if b < 14 then 4249566329351927142128215 else 6495879341355976785976160)) else (if b < 16 then 6579549012857728930971102 else (if b < 17 then 5593025557331678304896101 else 5872453963250886748873341))) else (if b < 21 then (if b < 19 then 3097839556019508412606315 else (if b < 20 then 3844144003475236675850102 else 6226989146360038596046643)) else (if b < 23 then (if b < 22 then 5266350684256257623071084 else 5175049385685131206476198) else (if b < 24 then 4797079869663672367596499 else 4346104959681298101826598))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5237825010007201896502447 else (if b < 27 then 5034305742863695433347757 else 4237885330815411532235072)) else (if b < 29 then 6185038533142897827729839 else (if b < 30 then 6230412199926414720840489 else 4557719309436429816916555))) else (if b < 34 then (if b < 32 then 4358309333665884362730001 else (if b < 33 then 4880423673814022917398004 else 5200407036677790673670028)) else (if b < 35 then 4299775821316020849481129 else (if b < 36 then 5303660804620836762692861 else 4718822166558963420061579)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5147243093710243412072422 else (if b < 39 then 5974705363259425700066920 else 4933932238372749895027944)) else (if b < 41 then 4986342926642902967467087 else (if b < 42 then 4735800246256222929694428 else 4652281267160724152365809))) else (if b < 46 then (if b < 44 then 5663901330762041231348323 else (if b < 45 then 4342756795335339594243073 else 5435373783978839024810753)) else (if b < 48 then (if b < 47 then 4435399724222475755310902 else 4803916010661855373522403) else (if b < 49 then 3808324296258410580316161 else 6103832146947564758887151))))))

theorem alpha_row_444 : alphaRow 444 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 444 380000000000000000000000000 alphaValues444
  · intro b
    fin_cases b
    · exact alpha_part_444_0
    · exact alpha_part_444_1
    · exact alpha_part_444_2
    · exact alpha_part_444_3
    · exact alpha_part_444_4
    · exact alpha_part_444_5
    · exact alpha_part_444_6
    · exact alpha_part_444_7
    · exact alpha_part_444_8
    · exact alpha_part_444_9
    · exact alpha_part_444_10
    · exact alpha_part_444_11
    · exact alpha_part_444_12
    · exact alpha_part_444_13
    · exact alpha_part_444_14
    · exact alpha_part_444_15
    · exact alpha_part_444_16
    · exact alpha_part_444_17
    · exact alpha_part_444_18
    · exact alpha_part_444_19
    · exact alpha_part_444_20
    · exact alpha_part_444_21
    · exact alpha_part_444_22
    · exact alpha_part_444_23
    · exact alpha_part_444_24
    · exact alpha_part_444_25
    · exact alpha_part_444_26
    · exact alpha_part_444_27
    · exact alpha_part_444_28
    · exact alpha_part_444_29
    · exact alpha_part_444_30
    · exact alpha_part_444_31
    · exact alpha_part_444_32
    · exact alpha_part_444_33
    · exact alpha_part_444_34
    · exact alpha_part_444_35
    · exact alpha_part_444_36
    · exact alpha_part_444_37
    · exact alpha_part_444_38
    · exact alpha_part_444_39
    · exact alpha_part_444_40
    · exact alpha_part_444_41
    · exact alpha_part_444_42
    · exact alpha_part_444_43
    · exact alpha_part_444_44
    · exact alpha_part_444_45
    · exact alpha_part_444_46
    · exact alpha_part_444_47
    · exact alpha_part_444_48
    · exact alpha_part_444_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
