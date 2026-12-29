module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized624 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224538641379619907146950 * (r6 col / rDen col % 65536) + 1054730858537017655389540 * (r492 col / rDen col % 65536) + 1181893122548268339229990 * (r984 col / rDen col % 65536))) + (1537582445330622257180496 * (r16 col / rDen col % 65536) + 932260164133330076549984 * (r502 col / rDen col % 65536) + 969371449721322464787936 * (r994 col / rDen col % 65536))) + (1273340017525943372323396 * (r26 col / rDen col % 65536) + 1173267264353584663499017 * (r512 col / rDen col % 65536) + 1105718251622218858513156 * (r1004 col / rDen col % 65536))) + (1196990462121188264932516 * (r36 col / rDen col % 65536) + 1144711261088381346376744 * (r522 col / rDen col % 65536) + 1248012529156595423085306 * (r1014 col / rDen col % 65536))) + (1232390783133150401113276 * (r46 col / rDen col % 65536) + 1335526029924172677295756 * (r532 col / rDen col % 65536) + 1301804801462451426884176 * (r1024 col / rDen col % 65536))) + (1274883418196443490754559 * (r56 col / rDen col % 65536) + 1156173722050705243853530 * (r542 col / rDen col % 65536) + 1062841790167637039254374 * (r1034 col / rDen col % 65536))) + (1098174760440878200487475 * (r66 col / rDen col % 65536) + 1152642324007426390873055 * (r552 col / rDen col % 65536) + 1247690081082851737408125 * (r1044 col / rDen col % 65536))) + (1163798910715551755858536 * (r76 col / rDen col % 65536) + 1194971379185484120793712 * (r562 col / rDen col % 65536) + 1212964746895033583606086 * (r1054 col / rDen col % 65536))) + (1179626914065454614425584 * (r86 col / rDen col % 65536) + 1053005500724987635065186 * (r572 col / rDen col % 65536) + 1238060450765379783641056 * (r1064 col / rDen col % 65536))) + (1222947615861664661805340 * (r96 col / rDen col % 65536) + 1191126137072168054254092 * (r582 col / rDen col % 65536) + 1200914079221858665263565 * (r1074 col / rDen col % 65536))) + (1001655309707041116037576 * (r106 col / rDen col % 65536) + 1131599800612473327629176 * (r592 col / rDen col % 65536) + 1256181059810676320391676 * (r1084 col / rDen col % 65536))) + (1210343823888846798365152 * (r116 col / rDen col % 65536) + 1199349693971906669777240 * (r602 col / rDen col % 65536) + 1154124574129925473779520 * (r1094 col / rDen col % 65536))) + (1316000921909281951229332 * (r126 col / rDen col % 65536) + 1282477121892527364639016 * (r612 col / rDen col % 65536) + 1346525596975330694866466 * (r1104 col / rDen col % 65536))) + (1217304610705215850758576 * (r136 col / rDen col % 65536) + 1128026271832427486392298 * (r622 col / rDen col % 65536) + 1181785355182035193736376 * (r1114 col / rDen col % 65536))) + (1158724550361548239908376 * (r146 col / rDen col % 65536) + 1229191993931296487912851 * (r632 col / rDen col % 65536) + 1107933999953570308152392 * (r1124 col / rDen col % 65536))) + (1074110338088565457422250 * (r156 col / rDen col % 65536) + 1159052308166685259255766 * (r642 col / rDen col % 65536) + 1253479721859734845304791 * (r1134 col / rDen col % 65536))) + (1249377542129722715302456 * (r166 col / rDen col % 65536) + 1183454695347362815768816 * (r652 col / rDen col % 65536) + 1166721784487996320854994 * (r1144 col / rDen col % 65536))) + (1269129793315003182838034 * (r176 col / rDen col % 65536) + 1131305330053092919151400 * (r662 col / rDen col % 65536) + 1108369051189941930119028 * (r1154 col / rDen col % 65536))) + (1323094163103400556103911 * (r186 col / rDen col % 65536) + 1163761456604130060683551 * (r672 col / rDen col % 65536) + 1070835228802134870363601 * (r1164 col / rDen col % 65536))) + (1102209979774492675172164 * (r196 col / rDen col % 65536) + 1217537717310594070473952 * (r682 col / rDen col % 65536) + 1197116304177433916353408 * (r1174 col / rDen col % 65536))) + (1234325700940835041562437 * (r206 col / rDen col % 65536) + 1269191089466237973745315 * (r692 col / rDen col % 65536) + 1223622473443285699263855 * (r1184 col / rDen col % 65536))) + (1181160505156002162531826 * (r216 col / rDen col % 65536) + 1219577005095154549212916 * (r702 col / rDen col % 65536) + 1162891565137167645108136 * (r1194 col / rDen col % 65536))) + (1019655983416126591080900 * (r226 col / rDen col % 65536) + 1212412404739531893724944 * (r712 col / rDen col % 65536) + 1205791338135204082018628 * (r1204 col / rDen col % 65536))) + (1147128202921877865671478 * (r236 col / rDen col % 65536) + 1190377259842583742675747 * (r722 col / rDen col % 65536) + 1313423445404570396483378 * (r1214 col / rDen col % 65536))) + (1272212800662591463117110 * (r246 col / rDen col % 65536) + 1216981884104147332670860 * (r732 col / rDen col % 65536) + 1244174717248757921942242 * (r1224 col / rDen col % 65536))) + (1304855212302921558815161 * (r256 col / rDen col % 65536) + 1111451939348431275324526 * (r742 col / rDen col % 65536) + 1124734636452302748509086 * (r1234 col / rDen col % 65536))) + (1214203733442703427846884 * (r266 col / rDen col % 65536) + 1203606142434629896435753 * (r752 col / rDen col % 65536) + 1208724440129618715051460 * (r1244 col / rDen col % 65536))) + (817589940425079720533986 * (r276 col / rDen col % 65536) + 1231337046853462849290676 * (r762 col / rDen col % 65536) + 1187234012519898875499226 * (r1254 col / rDen col % 65536))) + (852873490847381522379214 * (r286 col / rDen col % 65536) + 1138726295110331330541925 * (r772 col / rDen col % 65536) + 1269328157349823126011334 * (r1264 col / rDen col % 65536))) + (1215499670482309264344706 * (r296 col / rDen col % 65536) + 1313744481272393054277694 * (r782 col / rDen col % 65536) + 1219100353905243388391591 * (r1274 col / rDen col % 65536))) + (1117338148173872112149286 * (r306 col / rDen col % 65536) + 1222655971862184486492776 * (r792 col / rDen col % 65536) + 1197026865671288743594716 * (r1284 col / rDen col % 65536))) + (1269333431781908891843869 * (r316 col / rDen col % 65536) + 1156613022855302701792873 * (r802 col / rDen col % 65536) + 1092994999026709093333477 * (r1294 col / rDen col % 65536))) + (1356575230906096999893300 * (r326 col / rDen col % 65536) + 1232717245327106207696432 * (r812 col / rDen col % 65536) + 1224997178270468210492220 * (r1304 col / rDen col % 65536))) + (1238601165567487489769464 * (r336 col / rDen col % 65536) + 1107817492206535990352386 * (r822 col / rDen col % 65536) + 1128473917504549162828656 * (r1314 col / rDen col % 65536))) + (1209000904178160361631119 * (r346 col / rDen col % 65536) + 1196324355114209001382213 * (r832 col / rDen col % 65536) + 1208332255817259261455107 * (r1324 col / rDen col % 65536))) + (1323382176283709077031218 * (r356 col / rDen col % 65536) + 1167531981937562764416064 * (r842 col / rDen col % 65536) + 1183835772203563972186240 * (r1334 col / rDen col % 65536))) + (1302542216060559364397776 * (r366 col / rDen col % 65536) + 1425778171559638644867601 * (r852 col / rDen col % 65536) + 1407376375255125051820624 * (r1344 col / rDen col % 65536))) + (1114225910426783950292992 * (r376 col / rDen col % 65536) + 1147542649601145037897216 * (r862 col / rDen col % 65536) + 1308057114768550572185536 * (r1354 col / rDen col % 65536))) + (1214086064614802783710225 * (r386 col / rDen col % 65536) + 1258381297294639277612233 * (r872 col / rDen col % 65536) + 1211416625524301321192689 * (r1364 col / rDen col % 65536))) + (1238226104197905877060264 * (r396 col / rDen col % 65536) + 1172761625280457966649224 * (r882 col / rDen col % 65536) + 1190544715162853891225332 * (r1374 col / rDen col % 65536))) + (1156096353726476228642721 * (r406 col / rDen col % 65536) + 1224792934139495791332931 * (r892 col / rDen col % 65536) + 1204204560933227135741995 * (r1384 col / rDen col % 65536))) + (1210001334605512356757922 * (r416 col / rDen col % 65536) + 1208368444116470035912813 * (r902 col / rDen col % 65536) + 1188462506856089602768858 * (r1394 col / rDen col % 65536))) + (1174794141879727225507456 * (r426 col / rDen col % 65536) + 1237226119297260303290536 * (r912 col / rDen col % 65536) + 1123189030032995174971648 * (r1404 col / rDen col % 65536))) + (1034107926576262627075476 * (r436 col / rDen col % 65536) + 1315923173015465411853296 * (r922 col / rDen col % 65536) + 1064987082181857681869676 * (r1414 col / rDen col % 65536))) + (1222397691446762831620624 * (r446 col / rDen col % 65536) + 1338479891275679539169140 * (r932 col / rDen col % 65536) + 1259510579869752103882048 * (r1424 col / rDen col % 65536))) + (1215165827958887278088704 * (r456 col / rDen col % 65536) + 1193539005634981594932146 * (r942 col / rDen col % 65536) + 1208030484808567852431616 * (r1434 col / rDen col % 65536))) + (1206951305021978127755785 * (r466 col / rDen col % 65536) + 1217008473824185766105716 * (r952 col / rDen col % 65536) + 1206518696998313520822516 * (r1444 col / rDen col % 65536))) + (1215604032775030982193503 * (r476 col / rDen col % 65536) + 1016913094027647740841203 * (r962 col / rDen col % 65536) + 1199942615404887465240365 * (r1454 col / rDen col % 65536))) + (1244477011399720743267536 * (r486 col / rDen col % 65536) + 1181929602957149570072280 * (r972 col / rDen col % 65536) + 1194669450770047071033336 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 175566458296325562134894627 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_624 (col : Nat) : specialized624 col = jrNat 624 col := by
  rfl

def alphaSpecial624 (b : Nat) : Nat :=
  sumNat (fun j => (specialized624 (20*b+j) - if 624 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_624 (b : Nat) : alphaPart 624 b = alphaSpecial624 b := by
  unfold alphaPart alphaSpecial624
  simp only [specialized_correct_624]

theorem alpha_part_624_0 : alphaPart 624 0 = 5211202797167592854463052 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_1 : alphaPart 624 1 = 5642528235159100919046710 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_2 : alphaPart 624 2 = 5351150619974526643815380 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_3 : alphaPart 624 3 = 5022844852253726609546336 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_4 : alphaPart 624 4 = 5996227307516842574088498 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_5 : alphaPart 624 5 = 5264479267843302522459875 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_6 : alphaPart 624 6 = 4892373930669609372289544 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_7 : alphaPart 624 7 = 6109343278704212199756757 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_8 : alphaPart 624 8 = 3862733822266931390887522 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_9 : alphaPart 624 9 = 6705353083052651547344897 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_10 : alphaPart 624 10 = 5310385562695327668639803 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_11 : alphaPart 624 11 = 6128397019162671565570635 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_12 : alphaPart 624 12 = 3723051094020195644823441 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_13 : alphaPart 624 13 = 4764285249599821423298538 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_14 : alphaPart 624 14 = 3715244260923124068818356 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_15 : alphaPart 624 15 = 4513112002436952713884950 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_16 : alphaPart 624 16 = 5028446933292635442773958 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_17 : alphaPart 624 17 = 5080159872076652940555375 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_18 : alphaPart 624 18 = 5070603607582218491660969 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_19 : alphaPart 624 19 = 3344593906659016732908341 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_20 : alphaPart 624 20 = 4051170306787986951656552 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_21 : alphaPart 624 21 = 3960046092533768091751129 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_22 : alphaPart 624 22 = 6261046469483636144332887 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_23 : alphaPart 624 23 = 5590849383829476315371217 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_24 : alphaPart 624 24 = 4859093800370145041389885 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_25 : alphaPart 624 25 = 4669960074037081650475905 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_26 : alphaPart 624 26 = 4628678272720219225175144 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_27 : alphaPart 624 27 = 5131273426678322304986367 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_28 : alphaPart 624 28 = 6600513580834210278883074 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_29 : alphaPart 624 29 = 5228813647902544223778623 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_30 : alphaPart 624 30 = 5009631657065023639907079 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_31 : alphaPart 624 31 = 6286217147872131588979782 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_32 : alphaPart 624 32 = 6656573427509997265952521 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_33 : alphaPart 624 33 = 4003665660369875385114503 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_34 : alphaPart 624 34 = 4279231266392220738113420 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_35 : alphaPart 624 35 = 5639914937808287041369173 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_36 : alphaPart 624 36 = 5323375003587583176509802 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_37 : alphaPart 624 37 = 5733834890052990952487794 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_38 : alphaPart 624 38 = 4832982100208183778153116 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_39 : alphaPart 624 39 = 4659803097192764128368761 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_40 : alphaPart 624 40 = 6639657801268254053648420 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_41 : alphaPart 624 41 = 3597882645772247934749755 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_42 : alphaPart 624 42 = 5949917408249709040028765 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_43 : alphaPart 624 43 = 5743061576656521225067447 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_44 : alphaPart 624 44 = 4496589550325948436624259 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_45 : alphaPart 624 45 = 4052727351772553040890678 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_46 : alphaPart 624 46 = 4403334301445611684290047 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_47 : alphaPart 624 47 = 5560046807361956117908770 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_48 : alphaPart 624 48 = 5870609930979211526479161 := by
  rw [alpha_special_eq_624]
  decide +kernel
theorem alpha_part_624_49 : alphaPart 624 49 = 5443556010352031075284121 := by
  rw [alpha_special_eq_624]
  decide +kernel

def alphaValues624 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5211202797167592854463052 else (if b < 2 then 5642528235159100919046710 else 5351150619974526643815380)) else (if b < 4 then 5022844852253726609546336 else (if b < 5 then 5996227307516842574088498 else 5264479267843302522459875))) else (if b < 9 then (if b < 7 then 4892373930669609372289544 else (if b < 8 then 6109343278704212199756757 else 3862733822266931390887522)) else (if b < 10 then 6705353083052651547344897 else (if b < 11 then 5310385562695327668639803 else 6128397019162671565570635)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3723051094020195644823441 else (if b < 14 then 4764285249599821423298538 else 3715244260923124068818356)) else (if b < 16 then 4513112002436952713884950 else (if b < 17 then 5028446933292635442773958 else 5080159872076652940555375))) else (if b < 21 then (if b < 19 then 5070603607582218491660969 else (if b < 20 then 3344593906659016732908341 else 4051170306787986951656552)) else (if b < 23 then (if b < 22 then 3960046092533768091751129 else 6261046469483636144332887) else (if b < 24 then 5590849383829476315371217 else 4859093800370145041389885))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4669960074037081650475905 else (if b < 27 then 4628678272720219225175144 else 5131273426678322304986367)) else (if b < 29 then 6600513580834210278883074 else (if b < 30 then 5228813647902544223778623 else 5009631657065023639907079))) else (if b < 34 then (if b < 32 then 6286217147872131588979782 else (if b < 33 then 6656573427509997265952521 else 4003665660369875385114503)) else (if b < 35 then 4279231266392220738113420 else (if b < 36 then 5639914937808287041369173 else 5323375003587583176509802)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5733834890052990952487794 else (if b < 39 then 4832982100208183778153116 else 4659803097192764128368761)) else (if b < 41 then 6639657801268254053648420 else (if b < 42 then 3597882645772247934749755 else 5949917408249709040028765))) else (if b < 46 then (if b < 44 then 5743061576656521225067447 else (if b < 45 then 4496589550325948436624259 else 4052727351772553040890678)) else (if b < 48 then (if b < 47 then 4403334301445611684290047 else 5560046807361956117908770) else (if b < 49 then 5870609930979211526479161 else 5443556010352031075284121))))))

theorem alpha_row_624 : alphaRow 624 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 624 380000000000000000000000000 alphaValues624
  · intro b
    fin_cases b
    · exact alpha_part_624_0
    · exact alpha_part_624_1
    · exact alpha_part_624_2
    · exact alpha_part_624_3
    · exact alpha_part_624_4
    · exact alpha_part_624_5
    · exact alpha_part_624_6
    · exact alpha_part_624_7
    · exact alpha_part_624_8
    · exact alpha_part_624_9
    · exact alpha_part_624_10
    · exact alpha_part_624_11
    · exact alpha_part_624_12
    · exact alpha_part_624_13
    · exact alpha_part_624_14
    · exact alpha_part_624_15
    · exact alpha_part_624_16
    · exact alpha_part_624_17
    · exact alpha_part_624_18
    · exact alpha_part_624_19
    · exact alpha_part_624_20
    · exact alpha_part_624_21
    · exact alpha_part_624_22
    · exact alpha_part_624_23
    · exact alpha_part_624_24
    · exact alpha_part_624_25
    · exact alpha_part_624_26
    · exact alpha_part_624_27
    · exact alpha_part_624_28
    · exact alpha_part_624_29
    · exact alpha_part_624_30
    · exact alpha_part_624_31
    · exact alpha_part_624_32
    · exact alpha_part_624_33
    · exact alpha_part_624_34
    · exact alpha_part_624_35
    · exact alpha_part_624_36
    · exact alpha_part_624_37
    · exact alpha_part_624_38
    · exact alpha_part_624_39
    · exact alpha_part_624_40
    · exact alpha_part_624_41
    · exact alpha_part_624_42
    · exact alpha_part_624_43
    · exact alpha_part_624_44
    · exact alpha_part_624_45
    · exact alpha_part_624_46
    · exact alpha_part_624_47
    · exact alpha_part_624_48
    · exact alpha_part_624_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
