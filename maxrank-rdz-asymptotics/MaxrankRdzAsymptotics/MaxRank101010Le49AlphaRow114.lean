module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized114 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177868509550003357871090184 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_114 (col : Nat) : specialized114 col = jrNat 114 col := by
  rfl

def alphaSpecial114 (b : Nat) : Nat :=
  sumNat (fun j => (specialized114 (20*b+j) - if 114 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_114 (b : Nat) : alphaPart 114 b = alphaSpecial114 b := by
  unfold alphaPart alphaSpecial114
  simp only [specialized_correct_114]

theorem alpha_part_114_0 : alphaPart 114 0 = 4774173027013720775833252 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_1 : alphaPart 114 1 = 5551556375843231682690371 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_2 : alphaPart 114 2 = 5385411589656819277764762 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_3 : alphaPart 114 3 = 5845424795000070908912114 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_4 : alphaPart 114 4 = 4452176876538738637408740 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_5 : alphaPart 114 5 = 4723362621201684694318165 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_6 : alphaPart 114 6 = 5708881087262606552339139 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_7 : alphaPart 114 7 = 4906979492996904550056092 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_8 : alphaPart 114 8 = 4626446407005021393242583 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_9 : alphaPart 114 9 = 5078103198276566366464401 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_10 : alphaPart 114 10 = 5952073216918749885778067 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_11 : alphaPart 114 11 = 3213956826031697874325728 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_12 : alphaPart 114 12 = 3919310091039137403616065 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_13 : alphaPart 114 13 = 5766685209174606685180239 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_14 : alphaPart 114 14 = 5681847023218267270393246 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_15 : alphaPart 114 15 = 4139507083696073349120357 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_16 : alphaPart 114 16 = 5146071560640329065023049 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_17 : alphaPart 114 17 = 5209423224134858338328422 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_18 : alphaPart 114 18 = 3676217560366838556674328 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_19 : alphaPart 114 19 = 4765282591588916742488571 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_20 : alphaPart 114 20 = 4062514795431618846058038 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_21 : alphaPart 114 21 = 6371162017395606329866147 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_22 : alphaPart 114 22 = 4933720536869670284986856 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_23 : alphaPart 114 23 = 5888240429487614213692023 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_24 : alphaPart 114 24 = 5666871122214116539644442 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_25 : alphaPart 114 25 = 5428764552255668965497706 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_26 : alphaPart 114 26 = 5953202069777449907529235 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_27 : alphaPart 114 27 = 6178899753373081465359598 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_28 : alphaPart 114 28 = 4302200938164867338068008 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_29 : alphaPart 114 29 = 6424404885427470250610700 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_30 : alphaPart 114 30 = 5641998464713496533294723 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_31 : alphaPart 114 31 = 4909482773581007507071616 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_32 : alphaPart 114 32 = 4475247551922506900397304 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_33 : alphaPart 114 33 = 4950942991459921112700328 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_34 : alphaPart 114 34 = 4387833984750898680120384 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_35 : alphaPart 114 35 = 4064962803802568123364411 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_36 : alphaPart 114 36 = 5111071846328257929819986 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_37 : alphaPart 114 37 = 4631007014347671649215165 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_38 : alphaPart 114 38 = 4297036076641108252373204 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_39 : alphaPart 114 39 = 5702053726353229474271883 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_40 : alphaPart 114 40 = 5326196260940370570456656 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_41 : alphaPart 114 41 = 6667653831647513702971038 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_42 : alphaPart 114 42 = 4668786343930978405184564 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_43 : alphaPart 114 43 = 6021333257032005534984895 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_44 : alphaPart 114 44 = 6165394144653659566693910 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_45 : alphaPart 114 45 = 5017786069577129431138450 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_46 : alphaPart 114 46 = 4734097507327022563505473 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_47 : alphaPart 114 47 = 3934988893488752386115190 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_48 : alphaPart 114 48 = 5352730260653380455766779 := by
  rw [alpha_special_eq_114]
  decide +kernel
theorem alpha_part_114_49 : alphaPart 114 49 = 5651317515902264743895843 := by
  rw [alpha_special_eq_114]
  decide +kernel

def alphaValues114 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4774173027013720775833252 else (if b < 2 then 5551556375843231682690371 else 5385411589656819277764762)) else (if b < 4 then 5845424795000070908912114 else (if b < 5 then 4452176876538738637408740 else 4723362621201684694318165))) else (if b < 9 then (if b < 7 then 5708881087262606552339139 else (if b < 8 then 4906979492996904550056092 else 4626446407005021393242583)) else (if b < 10 then 5078103198276566366464401 else (if b < 11 then 5952073216918749885778067 else 3213956826031697874325728)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3919310091039137403616065 else (if b < 14 then 5766685209174606685180239 else 5681847023218267270393246)) else (if b < 16 then 4139507083696073349120357 else (if b < 17 then 5146071560640329065023049 else 5209423224134858338328422))) else (if b < 21 then (if b < 19 then 3676217560366838556674328 else (if b < 20 then 4765282591588916742488571 else 4062514795431618846058038)) else (if b < 23 then (if b < 22 then 6371162017395606329866147 else 4933720536869670284986856) else (if b < 24 then 5888240429487614213692023 else 5666871122214116539644442))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5428764552255668965497706 else (if b < 27 then 5953202069777449907529235 else 6178899753373081465359598)) else (if b < 29 then 4302200938164867338068008 else (if b < 30 then 6424404885427470250610700 else 5641998464713496533294723))) else (if b < 34 then (if b < 32 then 4909482773581007507071616 else (if b < 33 then 4475247551922506900397304 else 4950942991459921112700328)) else (if b < 35 then 4387833984750898680120384 else (if b < 36 then 4064962803802568123364411 else 5111071846328257929819986)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4631007014347671649215165 else (if b < 39 then 4297036076641108252373204 else 5702053726353229474271883)) else (if b < 41 then 5326196260940370570456656 else (if b < 42 then 6667653831647513702971038 else 4668786343930978405184564))) else (if b < 46 then (if b < 44 then 6021333257032005534984895 else (if b < 45 then 6165394144653659566693910 else 5017786069577129431138450)) else (if b < 48 then (if b < 47 then 4734097507327022563505473 else 3934988893488752386115190) else (if b < 49 then 5352730260653380455766779 else 5651317515902264743895843))))))

theorem alpha_row_114 : alphaRow 114 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 114 380000000000000000000000000 alphaValues114
  · intro b
    fin_cases b
    · exact alpha_part_114_0
    · exact alpha_part_114_1
    · exact alpha_part_114_2
    · exact alpha_part_114_3
    · exact alpha_part_114_4
    · exact alpha_part_114_5
    · exact alpha_part_114_6
    · exact alpha_part_114_7
    · exact alpha_part_114_8
    · exact alpha_part_114_9
    · exact alpha_part_114_10
    · exact alpha_part_114_11
    · exact alpha_part_114_12
    · exact alpha_part_114_13
    · exact alpha_part_114_14
    · exact alpha_part_114_15
    · exact alpha_part_114_16
    · exact alpha_part_114_17
    · exact alpha_part_114_18
    · exact alpha_part_114_19
    · exact alpha_part_114_20
    · exact alpha_part_114_21
    · exact alpha_part_114_22
    · exact alpha_part_114_23
    · exact alpha_part_114_24
    · exact alpha_part_114_25
    · exact alpha_part_114_26
    · exact alpha_part_114_27
    · exact alpha_part_114_28
    · exact alpha_part_114_29
    · exact alpha_part_114_30
    · exact alpha_part_114_31
    · exact alpha_part_114_32
    · exact alpha_part_114_33
    · exact alpha_part_114_34
    · exact alpha_part_114_35
    · exact alpha_part_114_36
    · exact alpha_part_114_37
    · exact alpha_part_114_38
    · exact alpha_part_114_39
    · exact alpha_part_114_40
    · exact alpha_part_114_41
    · exact alpha_part_114_42
    · exact alpha_part_114_43
    · exact alpha_part_114_44
    · exact alpha_part_114_45
    · exact alpha_part_114_46
    · exact alpha_part_114_47
    · exact alpha_part_114_48
    · exact alpha_part_114_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
