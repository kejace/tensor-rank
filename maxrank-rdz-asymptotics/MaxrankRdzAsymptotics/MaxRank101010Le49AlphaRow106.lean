module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized106 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 175838186959043875229158951 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_106 (col : Nat) : specialized106 col = jrNat 106 col := by
  rfl

def alphaSpecial106 (b : Nat) : Nat :=
  sumNat (fun j => (specialized106 (20*b+j) - if 106 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_106 (b : Nat) : alphaPart 106 b = alphaSpecial106 b := by
  unfold alphaPart alphaSpecial106
  simp only [specialized_correct_106]

theorem alpha_part_106_0 : alphaPart 106 0 = 5127260769047720679229978 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_1 : alphaPart 106 1 = 5643042789719082496642659 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_2 : alphaPart 106 2 = 5021796804644477788595440 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_3 : alphaPart 106 3 = 5423782617500448268482336 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_4 : alphaPart 106 4 = 3030918099575780705469543 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_5 : alphaPart 106 5 = 3966379968514107720361697 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_6 : alphaPart 106 6 = 4644435976851833114939152 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_7 : alphaPart 106 7 = 4209849233687050223824855 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_8 : alphaPart 106 8 = 4974323583377346358437954 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_9 : alphaPart 106 9 = 4277186546673828582342688 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_10 : alphaPart 106 10 = 3087587136835325766136171 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_11 : alphaPart 106 11 = 5995257624361428237323423 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_12 : alphaPart 106 12 = 4655544618887244070202777 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_13 : alphaPart 106 13 = 5262358862131340656976703 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_14 : alphaPart 106 14 = 4899111493802795213327622 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_15 : alphaPart 106 15 = 4713975444836786413179455 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_16 : alphaPart 106 16 = 4317287866760065043782083 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_17 : alphaPart 106 17 = 4356531305709055481622310 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_18 : alphaPart 106 18 = 5542035875992620358736315 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_19 : alphaPart 106 19 = 5203419131710610486326089 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_20 : alphaPart 106 20 = 3416451249691680230572689 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_21 : alphaPart 106 21 = 4911732441838920056088013 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_22 : alphaPart 106 22 = 4662686438205604495311434 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_23 : alphaPart 106 23 = 6609775578145791269492310 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_24 : alphaPart 106 24 = 3964716358010423357086451 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_25 : alphaPart 106 25 = 4423735996312403576258724 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_26 : alphaPart 106 26 = 4618721119429606107876085 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_27 : alphaPart 106 27 = 3960121594096303195436636 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_28 : alphaPart 106 28 = 3023368261821814549303074 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_29 : alphaPart 106 29 = 3789793412934307449760019 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_30 : alphaPart 106 30 = 5394025741043553135056577 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_31 : alphaPart 106 31 = 3978472577542787329465060 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_32 : alphaPart 106 32 = 4463730962413746234483326 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_33 : alphaPart 106 33 = 3829062265652876444931130 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_34 : alphaPart 106 34 = 6175753218666578385696092 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_35 : alphaPart 106 35 = 4319925117855330520651322 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_36 : alphaPart 106 36 = 4681850670634275622230089 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_37 : alphaPart 106 37 = 3127763495605551695929662 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_38 : alphaPart 106 38 = 5127167967156098360584980 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_39 : alphaPart 106 39 = 4934638285915779846454740 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_40 : alphaPart 106 40 = 5466976360829548035047178 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_41 : alphaPart 106 41 = 5966807253963992793211331 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_42 : alphaPart 106 42 = 4154852287379489113279145 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_43 : alphaPart 106 43 = 4943652832867148189084598 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_44 : alphaPart 106 44 = 6007493309834779836690785 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_45 : alphaPart 106 45 = 5221228028056701404130496 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_46 : alphaPart 106 46 = 6015275840371152318488974 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_47 : alphaPart 106 47 = 3731363738353735972996708 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_48 : alphaPart 106 48 = 4070699137670073038223773 := by
  rw [alpha_special_eq_106]
  decide +kernel
theorem alpha_part_106_49 : alphaPart 106 49 = 4197909008239552704387296 := by
  rw [alpha_special_eq_106]
  decide +kernel

def alphaValues106 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5127260769047720679229978 else (if b < 2 then 5643042789719082496642659 else 5021796804644477788595440)) else (if b < 4 then 5423782617500448268482336 else (if b < 5 then 3030918099575780705469543 else 3966379968514107720361697))) else (if b < 9 then (if b < 7 then 4644435976851833114939152 else (if b < 8 then 4209849233687050223824855 else 4974323583377346358437954)) else (if b < 10 then 4277186546673828582342688 else (if b < 11 then 3087587136835325766136171 else 5995257624361428237323423)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4655544618887244070202777 else (if b < 14 then 5262358862131340656976703 else 4899111493802795213327622)) else (if b < 16 then 4713975444836786413179455 else (if b < 17 then 4317287866760065043782083 else 4356531305709055481622310))) else (if b < 21 then (if b < 19 then 5542035875992620358736315 else (if b < 20 then 5203419131710610486326089 else 3416451249691680230572689)) else (if b < 23 then (if b < 22 then 4911732441838920056088013 else 4662686438205604495311434) else (if b < 24 then 6609775578145791269492310 else 3964716358010423357086451))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4423735996312403576258724 else (if b < 27 then 4618721119429606107876085 else 3960121594096303195436636)) else (if b < 29 then 3023368261821814549303074 else (if b < 30 then 3789793412934307449760019 else 5394025741043553135056577))) else (if b < 34 then (if b < 32 then 3978472577542787329465060 else (if b < 33 then 4463730962413746234483326 else 3829062265652876444931130)) else (if b < 35 then 6175753218666578385696092 else (if b < 36 then 4319925117855330520651322 else 4681850670634275622230089)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3127763495605551695929662 else (if b < 39 then 5127167967156098360584980 else 4934638285915779846454740)) else (if b < 41 then 5466976360829548035047178 else (if b < 42 then 5966807253963992793211331 else 4154852287379489113279145))) else (if b < 46 then (if b < 44 then 4943652832867148189084598 else (if b < 45 then 6007493309834779836690785 else 5221228028056701404130496)) else (if b < 48 then (if b < 47 then 6015275840371152318488974 else 3731363738353735972996708) else (if b < 49 then 4070699137670073038223773 else 4197909008239552704387296))))))

theorem alpha_row_106 : alphaRow 106 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 106 380000000000000000000000000 alphaValues106
  · intro b
    fin_cases b
    · exact alpha_part_106_0
    · exact alpha_part_106_1
    · exact alpha_part_106_2
    · exact alpha_part_106_3
    · exact alpha_part_106_4
    · exact alpha_part_106_5
    · exact alpha_part_106_6
    · exact alpha_part_106_7
    · exact alpha_part_106_8
    · exact alpha_part_106_9
    · exact alpha_part_106_10
    · exact alpha_part_106_11
    · exact alpha_part_106_12
    · exact alpha_part_106_13
    · exact alpha_part_106_14
    · exact alpha_part_106_15
    · exact alpha_part_106_16
    · exact alpha_part_106_17
    · exact alpha_part_106_18
    · exact alpha_part_106_19
    · exact alpha_part_106_20
    · exact alpha_part_106_21
    · exact alpha_part_106_22
    · exact alpha_part_106_23
    · exact alpha_part_106_24
    · exact alpha_part_106_25
    · exact alpha_part_106_26
    · exact alpha_part_106_27
    · exact alpha_part_106_28
    · exact alpha_part_106_29
    · exact alpha_part_106_30
    · exact alpha_part_106_31
    · exact alpha_part_106_32
    · exact alpha_part_106_33
    · exact alpha_part_106_34
    · exact alpha_part_106_35
    · exact alpha_part_106_36
    · exact alpha_part_106_37
    · exact alpha_part_106_38
    · exact alpha_part_106_39
    · exact alpha_part_106_40
    · exact alpha_part_106_41
    · exact alpha_part_106_42
    · exact alpha_part_106_43
    · exact alpha_part_106_44
    · exact alpha_part_106_45
    · exact alpha_part_106_46
    · exact alpha_part_106_47
    · exact alpha_part_106_48
    · exact alpha_part_106_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
