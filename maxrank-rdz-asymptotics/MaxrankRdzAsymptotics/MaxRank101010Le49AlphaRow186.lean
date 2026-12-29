module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized186 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177134600497246291783744567 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_186 (col : Nat) : specialized186 col = jrNat 186 col := by
  rfl

def alphaSpecial186 (b : Nat) : Nat :=
  sumNat (fun j => (specialized186 (20*b+j) - if 186 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_186 (b : Nat) : alphaPart 186 b = alphaSpecial186 b := by
  unfold alphaPart alphaSpecial186
  simp only [specialized_correct_186]

theorem alpha_part_186_0 : alphaPart 186 0 = 5527802139216920611693911 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_1 : alphaPart 186 1 = 5688093093614288085365458 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_2 : alphaPart 186 2 = 6796235576241395205620154 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_3 : alphaPart 186 3 = 6435392492459487880131935 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_4 : alphaPart 186 4 = 4820848517350014865834523 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_5 : alphaPart 186 5 = 4991305446171488340891736 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_6 : alphaPart 186 6 = 6246000417278999110871502 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_7 : alphaPart 186 7 = 6963444804867541729478626 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_8 : alphaPart 186 8 = 5931277594447580847316713 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_9 : alphaPart 186 9 = 7583265538146739530727964 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_10 : alphaPart 186 10 = 5016632289669619812371930 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_11 : alphaPart 186 11 = 5624748404313662342116045 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_12 : alphaPart 186 12 = 6897335942492282635807952 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_13 : alphaPart 186 13 = 6205106275962566696742700 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_14 : alphaPart 186 14 = 7198615875667958831155745 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_15 : alphaPart 186 15 = 6541657738763230980697160 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_16 : alphaPart 186 16 = 6594984689161441787252895 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_17 : alphaPart 186 17 = 5305113574948805008749572 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_18 : alphaPart 186 18 = 5439329858694897026720074 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_19 : alphaPart 186 19 = 6738365096698258066192984 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_20 : alphaPart 186 20 = 6361266605684810452607484 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_21 : alphaPart 186 21 = 6407956949779637972553321 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_22 : alphaPart 186 22 = 4444553602279909181640961 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_23 : alphaPart 186 23 = 5706366271011370531262413 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_24 : alphaPart 186 24 = 4766523318002368023936106 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_25 : alphaPart 186 25 = 6896027423592278812397074 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_26 : alphaPart 186 26 = 5301662594755013020466670 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_27 : alphaPart 186 27 = 4714607128851105075906387 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_28 : alphaPart 186 28 = 5799323471432700581744565 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_29 : alphaPart 186 29 = 4858139187416569674446629 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_30 : alphaPart 186 30 = 4838239675276181746584895 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_31 : alphaPart 186 31 = 5558566574554767126957129 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_32 : alphaPart 186 32 = 8687579472226031203690533 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_33 : alphaPart 186 33 = 3844385406603863268334562 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_34 : alphaPart 186 34 = 7990610621956851656005937 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_35 : alphaPart 186 35 = 6530301432808081365421078 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_36 : alphaPart 186 36 = 6408122786528056132808074 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_37 : alphaPart 186 37 = 6140312743484623402753258 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_38 : alphaPart 186 38 = 5238615571196628815679030 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_39 : alphaPart 186 39 = 6639123805532885208679807 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_40 : alphaPart 186 40 = 5133080410692122741143728 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_41 : alphaPart 186 41 = 6907332210556997194810003 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_42 : alphaPart 186 42 = 7496356045605694170663572 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_43 : alphaPart 186 43 = 4988162659765680113443866 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_44 : alphaPart 186 44 = 6487396258294065831415567 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_45 : alphaPart 186 45 = 3374299525569005863942631 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_46 : alphaPart 186 46 = 5251419611957987716261335 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_47 : alphaPart 186 47 = 3895933513478951015221541 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_48 : alphaPart 186 48 = 6758096002381759413958199 := by
  rw [alpha_special_eq_186]
  decide +kernel
theorem alpha_part_186_49 : alphaPart 186 49 = 6387216130260898093887694 := by
  rw [alpha_special_eq_186]
  decide +kernel

def alphaValues186 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5527802139216920611693911 else (if b < 2 then 5688093093614288085365458 else 6796235576241395205620154)) else (if b < 4 then 6435392492459487880131935 else (if b < 5 then 4820848517350014865834523 else 4991305446171488340891736))) else (if b < 9 then (if b < 7 then 6246000417278999110871502 else (if b < 8 then 6963444804867541729478626 else 5931277594447580847316713)) else (if b < 10 then 7583265538146739530727964 else (if b < 11 then 5016632289669619812371930 else 5624748404313662342116045)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6897335942492282635807952 else (if b < 14 then 6205106275962566696742700 else 7198615875667958831155745)) else (if b < 16 then 6541657738763230980697160 else (if b < 17 then 6594984689161441787252895 else 5305113574948805008749572))) else (if b < 21 then (if b < 19 then 5439329858694897026720074 else (if b < 20 then 6738365096698258066192984 else 6361266605684810452607484)) else (if b < 23 then (if b < 22 then 6407956949779637972553321 else 4444553602279909181640961) else (if b < 24 then 5706366271011370531262413 else 4766523318002368023936106))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6896027423592278812397074 else (if b < 27 then 5301662594755013020466670 else 4714607128851105075906387)) else (if b < 29 then 5799323471432700581744565 else (if b < 30 then 4858139187416569674446629 else 4838239675276181746584895))) else (if b < 34 then (if b < 32 then 5558566574554767126957129 else (if b < 33 then 8687579472226031203690533 else 3844385406603863268334562)) else (if b < 35 then 7990610621956851656005937 else (if b < 36 then 6530301432808081365421078 else 6408122786528056132808074)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6140312743484623402753258 else (if b < 39 then 5238615571196628815679030 else 6639123805532885208679807)) else (if b < 41 then 5133080410692122741143728 else (if b < 42 then 6907332210556997194810003 else 7496356045605694170663572))) else (if b < 46 then (if b < 44 then 4988162659765680113443866 else (if b < 45 then 6487396258294065831415567 else 3374299525569005863942631)) else (if b < 48 then (if b < 47 then 5251419611957987716261335 else 3895933513478951015221541) else (if b < 49 then 6758096002381759413958199 else 6387216130260898093887694))))))

theorem alpha_row_186 : alphaRow 186 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 186 380000000000000000000000000 alphaValues186
  · intro b
    fin_cases b
    · exact alpha_part_186_0
    · exact alpha_part_186_1
    · exact alpha_part_186_2
    · exact alpha_part_186_3
    · exact alpha_part_186_4
    · exact alpha_part_186_5
    · exact alpha_part_186_6
    · exact alpha_part_186_7
    · exact alpha_part_186_8
    · exact alpha_part_186_9
    · exact alpha_part_186_10
    · exact alpha_part_186_11
    · exact alpha_part_186_12
    · exact alpha_part_186_13
    · exact alpha_part_186_14
    · exact alpha_part_186_15
    · exact alpha_part_186_16
    · exact alpha_part_186_17
    · exact alpha_part_186_18
    · exact alpha_part_186_19
    · exact alpha_part_186_20
    · exact alpha_part_186_21
    · exact alpha_part_186_22
    · exact alpha_part_186_23
    · exact alpha_part_186_24
    · exact alpha_part_186_25
    · exact alpha_part_186_26
    · exact alpha_part_186_27
    · exact alpha_part_186_28
    · exact alpha_part_186_29
    · exact alpha_part_186_30
    · exact alpha_part_186_31
    · exact alpha_part_186_32
    · exact alpha_part_186_33
    · exact alpha_part_186_34
    · exact alpha_part_186_35
    · exact alpha_part_186_36
    · exact alpha_part_186_37
    · exact alpha_part_186_38
    · exact alpha_part_186_39
    · exact alpha_part_186_40
    · exact alpha_part_186_41
    · exact alpha_part_186_42
    · exact alpha_part_186_43
    · exact alpha_part_186_44
    · exact alpha_part_186_45
    · exact alpha_part_186_46
    · exact alpha_part_186_47
    · exact alpha_part_186_48
    · exact alpha_part_186_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
