module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized184 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177756970672707319900592213 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_184 (col : Nat) : specialized184 col = jrNat 184 col := by
  rfl

def alphaSpecial184 (b : Nat) : Nat :=
  sumNat (fun j => (specialized184 (20*b+j) - if 184 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_184 (b : Nat) : alphaPart 184 b = alphaSpecial184 b := by
  unfold alphaPart alphaSpecial184
  simp only [specialized_correct_184]

theorem alpha_part_184_0 : alphaPart 184 0 = 4490302406090510498894753 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_1 : alphaPart 184 1 = 3784121653723572179722372 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_2 : alphaPart 184 2 = 4796005443616378456826927 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_3 : alphaPart 184 3 = 5512497729053797962169091 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_4 : alphaPart 184 4 = 4803431582203926845640466 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_5 : alphaPart 184 5 = 5205882249893201554002449 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_6 : alphaPart 184 6 = 5001418155297371097387023 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_7 : alphaPart 184 7 = 4733903800755086342147033 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_8 : alphaPart 184 8 = 6052654930743958875555371 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_9 : alphaPart 184 9 = 3994263072871440057038329 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_10 : alphaPart 184 10 = 6124720747587412379046068 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_11 : alphaPart 184 11 = 5088595561372402213371408 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_12 : alphaPart 184 12 = 5391138926978264125532665 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_13 : alphaPart 184 13 = 5940033917362297126493649 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_14 : alphaPart 184 14 = 6622659057445736521544075 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_15 : alphaPart 184 15 = 4702335105396031589265207 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_16 : alphaPart 184 16 = 5305015651175107870689708 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_17 : alphaPart 184 17 = 4226284377231613396051691 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_18 : alphaPart 184 18 = 6007252418397854453895159 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_19 : alphaPart 184 19 = 6151314271901303420854279 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_20 : alphaPart 184 20 = 5675602945880292330498084 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_21 : alphaPart 184 21 = 4421785431681654748548004 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_22 : alphaPart 184 22 = 4773719291760794243409960 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_23 : alphaPart 184 23 = 5065425335125062322909138 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_24 : alphaPart 184 24 = 3734417208201515136588258 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_25 : alphaPart 184 25 = 5143469437916512201293538 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_26 : alphaPart 184 26 = 4242427965098983401195216 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_27 : alphaPart 184 27 = 4236888124294336543441602 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_28 : alphaPart 184 28 = 5076711266121268491677555 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_29 : alphaPart 184 29 = 3993351013834305300257334 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_30 : alphaPart 184 30 = 6101034683613911336363233 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_31 : alphaPart 184 31 = 6111135983186875689663524 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_32 : alphaPart 184 32 = 7701210891575856570705259 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_33 : alphaPart 184 33 = 5919251896753519144124902 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_34 : alphaPart 184 34 = 6510595558992435316246703 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_35 : alphaPart 184 35 = 5721247208735829289848223 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_36 : alphaPart 184 36 = 5159724704497702756182470 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_37 : alphaPart 184 37 = 5455900512536132586371520 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_38 : alphaPart 184 38 = 5399066705398616101760244 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_39 : alphaPart 184 39 = 4533796265883911393451634 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_40 : alphaPart 184 40 = 6631357345785892148565395 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_41 : alphaPart 184 41 = 5781548770478246575476635 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_42 : alphaPart 184 42 = 4089816691527640385939394 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_43 : alphaPart 184 43 = 5179755390796477261798027 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_44 : alphaPart 184 44 = 4814389040567400921307410 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_45 : alphaPart 184 45 = 5311129127299386288619477 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_46 : alphaPart 184 46 = 6237046958336444900686777 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_47 : alphaPart 184 47 = 4813564039265653357102355 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_48 : alphaPart 184 48 = 5292378863708451889065022 := by
  rw [alpha_special_eq_184]
  decide +kernel
theorem alpha_part_184_49 : alphaPart 184 49 = 5135273442089066188453796 := by
  rw [alpha_special_eq_184]
  decide +kernel

def alphaValues184 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4490302406090510498894753 else (if b < 2 then 3784121653723572179722372 else 4796005443616378456826927)) else (if b < 4 then 5512497729053797962169091 else (if b < 5 then 4803431582203926845640466 else 5205882249893201554002449))) else (if b < 9 then (if b < 7 then 5001418155297371097387023 else (if b < 8 then 4733903800755086342147033 else 6052654930743958875555371)) else (if b < 10 then 3994263072871440057038329 else (if b < 11 then 6124720747587412379046068 else 5088595561372402213371408)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5391138926978264125532665 else (if b < 14 then 5940033917362297126493649 else 6622659057445736521544075)) else (if b < 16 then 4702335105396031589265207 else (if b < 17 then 5305015651175107870689708 else 4226284377231613396051691))) else (if b < 21 then (if b < 19 then 6007252418397854453895159 else (if b < 20 then 6151314271901303420854279 else 5675602945880292330498084)) else (if b < 23 then (if b < 22 then 4421785431681654748548004 else 4773719291760794243409960) else (if b < 24 then 5065425335125062322909138 else 3734417208201515136588258))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5143469437916512201293538 else (if b < 27 then 4242427965098983401195216 else 4236888124294336543441602)) else (if b < 29 then 5076711266121268491677555 else (if b < 30 then 3993351013834305300257334 else 6101034683613911336363233))) else (if b < 34 then (if b < 32 then 6111135983186875689663524 else (if b < 33 then 7701210891575856570705259 else 5919251896753519144124902)) else (if b < 35 then 6510595558992435316246703 else (if b < 36 then 5721247208735829289848223 else 5159724704497702756182470)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5455900512536132586371520 else (if b < 39 then 5399066705398616101760244 else 4533796265883911393451634)) else (if b < 41 then 6631357345785892148565395 else (if b < 42 then 5781548770478246575476635 else 4089816691527640385939394))) else (if b < 46 then (if b < 44 then 5179755390796477261798027 else (if b < 45 then 4814389040567400921307410 else 5311129127299386288619477)) else (if b < 48 then (if b < 47 then 6237046958336444900686777 else 4813564039265653357102355) else (if b < 49 then 5292378863708451889065022 else 5135273442089066188453796))))))

theorem alpha_row_184 : alphaRow 184 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 184 380000000000000000000000000 alphaValues184
  · intro b
    fin_cases b
    · exact alpha_part_184_0
    · exact alpha_part_184_1
    · exact alpha_part_184_2
    · exact alpha_part_184_3
    · exact alpha_part_184_4
    · exact alpha_part_184_5
    · exact alpha_part_184_6
    · exact alpha_part_184_7
    · exact alpha_part_184_8
    · exact alpha_part_184_9
    · exact alpha_part_184_10
    · exact alpha_part_184_11
    · exact alpha_part_184_12
    · exact alpha_part_184_13
    · exact alpha_part_184_14
    · exact alpha_part_184_15
    · exact alpha_part_184_16
    · exact alpha_part_184_17
    · exact alpha_part_184_18
    · exact alpha_part_184_19
    · exact alpha_part_184_20
    · exact alpha_part_184_21
    · exact alpha_part_184_22
    · exact alpha_part_184_23
    · exact alpha_part_184_24
    · exact alpha_part_184_25
    · exact alpha_part_184_26
    · exact alpha_part_184_27
    · exact alpha_part_184_28
    · exact alpha_part_184_29
    · exact alpha_part_184_30
    · exact alpha_part_184_31
    · exact alpha_part_184_32
    · exact alpha_part_184_33
    · exact alpha_part_184_34
    · exact alpha_part_184_35
    · exact alpha_part_184_36
    · exact alpha_part_184_37
    · exact alpha_part_184_38
    · exact alpha_part_184_39
    · exact alpha_part_184_40
    · exact alpha_part_184_41
    · exact alpha_part_184_42
    · exact alpha_part_184_43
    · exact alpha_part_184_44
    · exact alpha_part_184_45
    · exact alpha_part_184_46
    · exact alpha_part_184_47
    · exact alpha_part_184_48
    · exact alpha_part_184_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
