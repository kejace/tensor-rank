module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized384 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178791340976192693462005213 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_384 (col : Nat) : specialized384 col = jrNat 384 col := by
  rfl

def alphaSpecial384 (b : Nat) : Nat :=
  sumNat (fun j => (specialized384 (20*b+j) - if 384 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_384 (b : Nat) : alphaPart 384 b = alphaSpecial384 b := by
  unfold alphaPart alphaSpecial384
  simp only [specialized_correct_384]

theorem alpha_part_384_0 : alphaPart 384 0 = 6353382921879521659110048 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_1 : alphaPart 384 1 = 3977793555674230505866513 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_2 : alphaPart 384 2 = 5511474141281286774643138 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_3 : alphaPart 384 3 = 6854136415645975436930232 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_4 : alphaPart 384 4 = 3783227601578651177749071 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_5 : alphaPart 384 5 = 5066136635783984647674064 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_6 : alphaPart 384 6 = 4258678562063505953869694 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_7 : alphaPart 384 7 = 4677501790139179024905736 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_8 : alphaPart 384 8 = 5956539646730781778732079 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_9 : alphaPart 384 9 = 4515361491082463300709975 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_10 : alphaPart 384 10 = 6868119255388514123048121 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_11 : alphaPart 384 11 = 5983033071593395533117265 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_12 : alphaPart 384 12 = 4217018971348564992532067 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_13 : alphaPart 384 13 = 6049379614660874162476520 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_14 : alphaPart 384 14 = 3994232094122977269543245 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_15 : alphaPart 384 15 = 3290596661528404149102694 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_16 : alphaPart 384 16 = 5346371614278778733033297 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_17 : alphaPart 384 17 = 4830322347898292859503820 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_18 : alphaPart 384 18 = 4824898306906882864695337 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_19 : alphaPart 384 19 = 6529944906337158093463209 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_20 : alphaPart 384 20 = 4926244824408458087817027 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_21 : alphaPart 384 21 = 5860521330019230850268249 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_22 : alphaPart 384 22 = 5780963296724878844026215 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_23 : alphaPart 384 23 = 5096472684719492465438110 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_24 : alphaPart 384 24 = 5621578214479760439734965 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_25 : alphaPart 384 25 = 5831769307103416691849813 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_26 : alphaPart 384 26 = 4595726293438808687892049 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_27 : alphaPart 384 27 = 5969607335011131086003518 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_28 : alphaPart 384 28 = 5938501028582316548902927 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_29 : alphaPart 384 29 = 5090229956998773303976623 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_30 : alphaPart 384 30 = 5103109147366614634317884 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_31 : alphaPart 384 31 = 5255585658597353669269963 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_32 : alphaPart 384 32 = 4607689561901093146937092 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_33 : alphaPart 384 33 = 4435763433623759622657271 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_34 : alphaPart 384 34 = 6175577384995066713758485 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_35 : alphaPart 384 35 = 3638979674015684817373839 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_36 : alphaPart 384 36 = 4946498240723065743506084 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_37 : alphaPart 384 37 = 6176464642719878367794932 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_38 : alphaPart 384 38 = 5357190671909876772623613 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_39 : alphaPart 384 39 = 6971788657189411410990650 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_40 : alphaPart 384 40 = 4765935438190218869973266 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_41 : alphaPart 384 41 = 4460486375753906003188344 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_42 : alphaPart 384 42 = 5375432796839809107616734 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_43 : alphaPart 384 43 = 4947159077439458773355452 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_44 : alphaPart 384 44 = 6198323431841637526293556 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_45 : alphaPart 384 45 = 6857165178196828449867432 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_46 : alphaPart 384 46 = 4356463541648255003426311 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_47 : alphaPart 384 47 = 5726626454643323224353172 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_48 : alphaPart 384 48 = 5417149514517548372283983 := by
  rw [alpha_special_eq_384]
  decide +kernel
theorem alpha_part_384_49 : alphaPart 384 49 = 5871659823318078804221291 := by
  rw [alpha_special_eq_384]
  decide +kernel

def alphaValues384 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6353382921879521659110048 else (if b < 2 then 3977793555674230505866513 else 5511474141281286774643138)) else (if b < 4 then 6854136415645975436930232 else (if b < 5 then 3783227601578651177749071 else 5066136635783984647674064))) else (if b < 9 then (if b < 7 then 4258678562063505953869694 else (if b < 8 then 4677501790139179024905736 else 5956539646730781778732079)) else (if b < 10 then 4515361491082463300709975 else (if b < 11 then 6868119255388514123048121 else 5983033071593395533117265)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4217018971348564992532067 else (if b < 14 then 6049379614660874162476520 else 3994232094122977269543245)) else (if b < 16 then 3290596661528404149102694 else (if b < 17 then 5346371614278778733033297 else 4830322347898292859503820))) else (if b < 21 then (if b < 19 then 4824898306906882864695337 else (if b < 20 then 6529944906337158093463209 else 4926244824408458087817027)) else (if b < 23 then (if b < 22 then 5860521330019230850268249 else 5780963296724878844026215) else (if b < 24 then 5096472684719492465438110 else 5621578214479760439734965))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5831769307103416691849813 else (if b < 27 then 4595726293438808687892049 else 5969607335011131086003518)) else (if b < 29 then 5938501028582316548902927 else (if b < 30 then 5090229956998773303976623 else 5103109147366614634317884))) else (if b < 34 then (if b < 32 then 5255585658597353669269963 else (if b < 33 then 4607689561901093146937092 else 4435763433623759622657271)) else (if b < 35 then 6175577384995066713758485 else (if b < 36 then 3638979674015684817373839 else 4946498240723065743506084)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6176464642719878367794932 else (if b < 39 then 5357190671909876772623613 else 6971788657189411410990650)) else (if b < 41 then 4765935438190218869973266 else (if b < 42 then 4460486375753906003188344 else 5375432796839809107616734))) else (if b < 46 then (if b < 44 then 4947159077439458773355452 else (if b < 45 then 6198323431841637526293556 else 6857165178196828449867432)) else (if b < 48 then (if b < 47 then 4356463541648255003426311 else 5726626454643323224353172) else (if b < 49 then 5417149514517548372283983 else 5871659823318078804221291))))))

theorem alpha_row_384 : alphaRow 384 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 384 380000000000000000000000000 alphaValues384
  · intro b
    fin_cases b
    · exact alpha_part_384_0
    · exact alpha_part_384_1
    · exact alpha_part_384_2
    · exact alpha_part_384_3
    · exact alpha_part_384_4
    · exact alpha_part_384_5
    · exact alpha_part_384_6
    · exact alpha_part_384_7
    · exact alpha_part_384_8
    · exact alpha_part_384_9
    · exact alpha_part_384_10
    · exact alpha_part_384_11
    · exact alpha_part_384_12
    · exact alpha_part_384_13
    · exact alpha_part_384_14
    · exact alpha_part_384_15
    · exact alpha_part_384_16
    · exact alpha_part_384_17
    · exact alpha_part_384_18
    · exact alpha_part_384_19
    · exact alpha_part_384_20
    · exact alpha_part_384_21
    · exact alpha_part_384_22
    · exact alpha_part_384_23
    · exact alpha_part_384_24
    · exact alpha_part_384_25
    · exact alpha_part_384_26
    · exact alpha_part_384_27
    · exact alpha_part_384_28
    · exact alpha_part_384_29
    · exact alpha_part_384_30
    · exact alpha_part_384_31
    · exact alpha_part_384_32
    · exact alpha_part_384_33
    · exact alpha_part_384_34
    · exact alpha_part_384_35
    · exact alpha_part_384_36
    · exact alpha_part_384_37
    · exact alpha_part_384_38
    · exact alpha_part_384_39
    · exact alpha_part_384_40
    · exact alpha_part_384_41
    · exact alpha_part_384_42
    · exact alpha_part_384_43
    · exact alpha_part_384_44
    · exact alpha_part_384_45
    · exact alpha_part_384_46
    · exact alpha_part_384_47
    · exact alpha_part_384_48
    · exact alpha_part_384_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
