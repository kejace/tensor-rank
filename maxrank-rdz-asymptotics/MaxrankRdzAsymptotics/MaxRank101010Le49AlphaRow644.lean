module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized644 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1267986097549440550091878 * (r6 col / rDen col % 65536) + 1054730858537017655389540 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r984 col / rDen col % 65536))) + (1097389848414653340848916 * (r16 col / rDen col % 65536) + 932260164133330076549984 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r994 col / rDen col % 65536))) + (1140763717006427825190925 * (r26 col / rDen col % 65536) + 1173267264353584663499017 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1004 col / rDen col % 65536))) + (1168877817693015882943768 * (r36 col / rDen col % 65536) + 1144711261088381346376744 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1014 col / rDen col % 65536))) + (1159362624791971309007305 * (r46 col / rDen col % 65536) + 1335526029924172677295756 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1024 col / rDen col % 65536))) + (1309683361037909550457333 * (r56 col / rDen col % 65536) + 1156173722050705243853530 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1034 col / rDen col % 65536))) + (1297250579983549644697118 * (r66 col / rDen col % 65536) + 1152642324007426390873055 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1044 col / rDen col % 65536))) + (1049970136995589129772960 * (r76 col / rDen col % 65536) + 1194971379185484120793712 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1054 col / rDen col % 65536))) + (1095436659581801122666456 * (r86 col / rDen col % 65536) + 1053005500724987635065186 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1064 col / rDen col % 65536))) + (1190315928181453305755680 * (r96 col / rDen col % 65536) + 1191126137072168054254092 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1074 col / rDen col % 65536))) + (1119277691406688922190796 * (r106 col / rDen col % 65536) + 1131599800612473327629176 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1084 col / rDen col % 65536))) + (1197944722816322582313604 * (r116 col / rDen col % 65536) + 1199349693971906669777240 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1094 col / rDen col % 65536))) + (1153866077158385325116572 * (r126 col / rDen col % 65536) + 1282477121892527364639016 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1104 col / rDen col % 65536))) + (1187396713828870757316220 * (r136 col / rDen col % 65536) + 1128026271832427486392298 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1114 col / rDen col % 65536))) + (1190386317017346198680551 * (r146 col / rDen col % 65536) + 1229191993931296487912851 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1124 col / rDen col % 65536))) + (1221311335130828633885146 * (r156 col / rDen col % 65536) + 1159052308166685259255766 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1134 col / rDen col % 65536))) + (1183932188503462050267616 * (r166 col / rDen col % 65536) + 1183454695347362815768816 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1144 col / rDen col % 65536))) + (1135841105030720414249742 * (r176 col / rDen col % 65536) + 1131305330053092919151400 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1154 col / rDen col % 65536))) + (1149202988176477876827866 * (r186 col / rDen col % 65536) + 1163761456604130060683551 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1164 col / rDen col % 65536))) + (1094168918567932300416676 * (r196 col / rDen col % 65536) + 1217537717310594070473952 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1174 col / rDen col % 65536))) + (1426740416379112010136106 * (r206 col / rDen col % 65536) + 1269191089466237973745315 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1184 col / rDen col % 65536))) + (1185466127833514111974141 * (r216 col / rDen col % 65536) + 1219577005095154549212916 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1194 col / rDen col % 65536))) + (1142981995771121873729508 * (r226 col / rDen col % 65536) + 1212412404739531893724944 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1204 col / rDen col % 65536))) + (1206103162912147841783949 * (r236 col / rDen col % 65536) + 1190377259842583742675747 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1214 col / rDen col % 65536))) + (1190729972409307500193440 * (r246 col / rDen col % 65536) + 1216981884104147332670860 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1224 col / rDen col % 65536))) + (1294008573934652817406546 * (r256 col / rDen col % 65536) + 1111451939348431275324526 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1234 col / rDen col % 65536))) + (1195717893080461829779558 * (r266 col / rDen col % 65536) + 1203606142434629896435753 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1244 col / rDen col % 65536))) + (1318784575093345383033166 * (r276 col / rDen col % 65536) + 1231337046853462849290676 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1254 col / rDen col % 65536))) + (1149389116818133367336443 * (r286 col / rDen col % 65536) + 1138726295110331330541925 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1264 col / rDen col % 65536))) + (1001129856909750055779220 * (r296 col / rDen col % 65536) + 1313744481272393054277694 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1274 col / rDen col % 65536))) + (1061488883684885473918136 * (r306 col / rDen col % 65536) + 1222655971862184486492776 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1284 col / rDen col % 65536))) + (1307380944608695724651854 * (r316 col / rDen col % 65536) + 1156613022855302701792873 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1294 col / rDen col % 65536))) + (1346211766862538530169744 * (r326 col / rDen col % 65536) + 1232717245327106207696432 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1304 col / rDen col % 65536))) + (1171163646554347020607198 * (r336 col / rDen col % 65536) + 1107817492206535990352386 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1314 col / rDen col % 65536))) + (1211775559063447469503363 * (r346 col / rDen col % 65536) + 1196324355114209001382213 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1324 col / rDen col % 65536))) + (1155038578514385849668485 * (r356 col / rDen col % 65536) + 1167531981937562764416064 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1334 col / rDen col % 65536))) + (1131823385779437850179226 * (r366 col / rDen col % 65536) + 1425778171559638644867601 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1344 col / rDen col % 65536))) + (1292652242586938000932352 * (r376 col / rDen col % 65536) + 1147542649601145037897216 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1354 col / rDen col % 65536))) + (1238531954799366127154380 * (r386 col / rDen col % 65536) + 1258381297294639277612233 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1364 col / rDen col % 65536))) + (1203477581011520796076972 * (r396 col / rDen col % 65536) + 1172761625280457966649224 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1374 col / rDen col % 65536))) + (1241857469624094949963651 * (r406 col / rDen col % 65536) + 1224792934139495791332931 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1384 col / rDen col % 65536))) + (1207877956258324480450967 * (r416 col / rDen col % 65536) + 1208368444116470035912813 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1394 col / rDen col % 65536))) + (1173015756062568886898396 * (r426 col / rDen col % 65536) + 1237226119297260303290536 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1404 col / rDen col % 65536))) + (1318569067685675011700620 * (r436 col / rDen col % 65536) + 1315923173015465411853296 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1414 col / rDen col % 65536))) + (1150607642310683163309868 * (r446 col / rDen col % 65536) + 1338479891275679539169140 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1424 col / rDen col % 65536))) + (1206518643852279787816128 * (r456 col / rDen col % 65536) + 1193539005634981594932146 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1434 col / rDen col % 65536))) + (1180553383378485824227054 * (r466 col / rDen col % 65536) + 1217008473824185766105716 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1444 col / rDen col % 65536))) + (1257997448161005524793403 * (r476 col / rDen col % 65536) + 1016913094027647740841203 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1454 col / rDen col % 65536))) + (1207087223942989309135044 * (r486 col / rDen col % 65536) + 1181929602957149570072280 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 175753923126948245668492404 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_644 (col : Nat) : specialized644 col = jrNat 644 col := by
  rfl

def alphaSpecial644 (b : Nat) : Nat :=
  sumNat (fun j => (specialized644 (20*b+j) - if 644 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_644 (b : Nat) : alphaPart 644 b = alphaSpecial644 b := by
  unfold alphaPart alphaSpecial644
  simp only [specialized_correct_644]

theorem alpha_part_644_0 : alphaPart 644 0 = 5090750730716330202808726 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_1 : alphaPart 644 1 = 5971888206853725063210927 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_2 : alphaPart 644 2 = 5684301871612642202092466 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_3 : alphaPart 644 3 = 5739178467506432787387926 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_4 : alphaPart 644 4 = 4605500981530102791332471 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_5 : alphaPart 644 5 = 5232522599920773919351978 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_6 : alphaPart 644 6 = 6061735295139504707951577 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_7 : alphaPart 644 7 = 4429153526753665445333079 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_8 : alphaPart 644 8 = 5651129192021919575400373 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_9 : alphaPart 644 9 = 5289702117338390149729460 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_10 : alphaPart 644 10 = 5392072060603837631996599 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_11 : alphaPart 644 11 = 5921184537486975259484519 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_12 : alphaPart 644 12 = 5537419284575624693512016 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_13 : alphaPart 644 13 = 5476664968961057695755081 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_14 : alphaPart 644 14 = 5438357586186780204080790 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_15 : alphaPart 644 15 = 4123185745517854246606868 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_16 : alphaPart 644 16 = 3904631995054732323544091 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_17 : alphaPart 644 17 = 4709284959133856974566930 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_18 : alphaPart 644 18 = 4444184573681713964521610 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_19 : alphaPart 644 19 = 5301108934243343050737417 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_20 : alphaPart 644 20 = 4700413683411143872814759 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_21 : alphaPart 644 21 = 6636085713037553150001541 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_22 : alphaPart 644 22 = 6408634564762988720349189 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_23 : alphaPart 644 23 = 4559646919458130188449374 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_24 : alphaPart 644 24 = 4560649468387339935236013 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_25 : alphaPart 644 25 = 4184279507084653026650023 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_26 : alphaPart 644 26 = 6159527179395452114636488 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_27 : alphaPart 644 27 = 5248124268401766010773935 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_28 : alphaPart 644 28 = 6183374498496732950730451 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_29 : alphaPart 644 29 = 4669267209382549438141303 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_30 : alphaPart 644 30 = 4193726755392165797553413 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_31 : alphaPart 644 31 = 5613109406048099329509344 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_32 : alphaPart 644 32 = 6727692341337885928829148 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_33 : alphaPart 644 33 = 5745573907568273585584888 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_34 : alphaPart 644 34 = 5009548089912241211017349 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_35 : alphaPart 644 35 = 4062475724586942866500184 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_36 : alphaPart 644 36 = 4797388800702620462945905 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_37 : alphaPart 644 37 = 4172928482329964677747441 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_38 : alphaPart 644 38 = 4362312540732573148451586 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_39 : alphaPart 644 39 = 5714130517581391687922106 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_40 : alphaPart 644 40 = 5293299173724175015484949 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_41 : alphaPart 644 41 = 6422743790241970983109542 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_42 : alphaPart 644 42 = 5355406412672149886684918 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_43 : alphaPart 644 43 = 5722532082462354895974105 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_44 : alphaPart 644 44 = 6420328461078580293221764 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_45 : alphaPart 644 45 = 4566661612017375188163968 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_46 : alphaPart 644 46 = 4589897225454372219074783 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_47 : alphaPart 644 47 = 6196927924943650747123226 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_48 : alphaPart 644 48 = 4084845540204410391995839 := by
  rw [alpha_special_eq_644]
  decide +kernel
theorem alpha_part_644_49 : alphaPart 644 49 = 5239860139074301952259466 := by
  rw [alpha_special_eq_644]
  decide +kernel

def alphaValues644 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5090750730716330202808726 else (if b < 2 then 5971888206853725063210927 else 5684301871612642202092466)) else (if b < 4 then 5739178467506432787387926 else (if b < 5 then 4605500981530102791332471 else 5232522599920773919351978))) else (if b < 9 then (if b < 7 then 6061735295139504707951577 else (if b < 8 then 4429153526753665445333079 else 5651129192021919575400373)) else (if b < 10 then 5289702117338390149729460 else (if b < 11 then 5392072060603837631996599 else 5921184537486975259484519)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5537419284575624693512016 else (if b < 14 then 5476664968961057695755081 else 5438357586186780204080790)) else (if b < 16 then 4123185745517854246606868 else (if b < 17 then 3904631995054732323544091 else 4709284959133856974566930))) else (if b < 21 then (if b < 19 then 4444184573681713964521610 else (if b < 20 then 5301108934243343050737417 else 4700413683411143872814759)) else (if b < 23 then (if b < 22 then 6636085713037553150001541 else 6408634564762988720349189) else (if b < 24 then 4559646919458130188449374 else 4560649468387339935236013))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4184279507084653026650023 else (if b < 27 then 6159527179395452114636488 else 5248124268401766010773935)) else (if b < 29 then 6183374498496732950730451 else (if b < 30 then 4669267209382549438141303 else 4193726755392165797553413))) else (if b < 34 then (if b < 32 then 5613109406048099329509344 else (if b < 33 then 6727692341337885928829148 else 5745573907568273585584888)) else (if b < 35 then 5009548089912241211017349 else (if b < 36 then 4062475724586942866500184 else 4797388800702620462945905)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4172928482329964677747441 else (if b < 39 then 4362312540732573148451586 else 5714130517581391687922106)) else (if b < 41 then 5293299173724175015484949 else (if b < 42 then 6422743790241970983109542 else 5355406412672149886684918))) else (if b < 46 then (if b < 44 then 5722532082462354895974105 else (if b < 45 then 6420328461078580293221764 else 4566661612017375188163968)) else (if b < 48 then (if b < 47 then 4589897225454372219074783 else 6196927924943650747123226) else (if b < 49 then 4084845540204410391995839 else 5239860139074301952259466))))))

theorem alpha_row_644 : alphaRow 644 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 644 380000000000000000000000000 alphaValues644
  · intro b
    fin_cases b
    · exact alpha_part_644_0
    · exact alpha_part_644_1
    · exact alpha_part_644_2
    · exact alpha_part_644_3
    · exact alpha_part_644_4
    · exact alpha_part_644_5
    · exact alpha_part_644_6
    · exact alpha_part_644_7
    · exact alpha_part_644_8
    · exact alpha_part_644_9
    · exact alpha_part_644_10
    · exact alpha_part_644_11
    · exact alpha_part_644_12
    · exact alpha_part_644_13
    · exact alpha_part_644_14
    · exact alpha_part_644_15
    · exact alpha_part_644_16
    · exact alpha_part_644_17
    · exact alpha_part_644_18
    · exact alpha_part_644_19
    · exact alpha_part_644_20
    · exact alpha_part_644_21
    · exact alpha_part_644_22
    · exact alpha_part_644_23
    · exact alpha_part_644_24
    · exact alpha_part_644_25
    · exact alpha_part_644_26
    · exact alpha_part_644_27
    · exact alpha_part_644_28
    · exact alpha_part_644_29
    · exact alpha_part_644_30
    · exact alpha_part_644_31
    · exact alpha_part_644_32
    · exact alpha_part_644_33
    · exact alpha_part_644_34
    · exact alpha_part_644_35
    · exact alpha_part_644_36
    · exact alpha_part_644_37
    · exact alpha_part_644_38
    · exact alpha_part_644_39
    · exact alpha_part_644_40
    · exact alpha_part_644_41
    · exact alpha_part_644_42
    · exact alpha_part_644_43
    · exact alpha_part_644_44
    · exact alpha_part_644_45
    · exact alpha_part_644_46
    · exact alpha_part_644_47
    · exact alpha_part_644_48
    · exact alpha_part_644_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
