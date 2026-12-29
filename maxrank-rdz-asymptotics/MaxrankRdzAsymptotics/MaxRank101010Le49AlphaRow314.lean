module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized314 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r491 col / rDen col % 65536) + 1121683980368923378503568 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r501 col / rDen col % 65536) + 1220322283860739808802050 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r511 col / rDen col % 65536) + 1196779983176910057699154 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r521 col / rDen col % 65536) + 1239276844347547834112635 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r531 col / rDen col % 65536) + 1225626199150048699388937 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r541 col / rDen col % 65536) + 1103120427713682891670201 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r551 col / rDen col % 65536) + 1183897882074782153377792 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r561 col / rDen col % 65536) + 1044533522153673889393012 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r571 col / rDen col % 65536) + 1308450271431887017407041 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r581 col / rDen col % 65536) + 766237168096420952207218 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r591 col / rDen col % 65536) + 1225696968429039747753160 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r601 col / rDen col % 65536) + 1312103881821669847355022 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r611 col / rDen col % 65536) + 1234891453760284443155521 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r621 col / rDen col % 65536) + 1229699578001603465176466 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r631 col / rDen col % 65536) + 1130261214048474942692455 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r641 col / rDen col % 65536) + 1254994465932950632314547 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r651 col / rDen col % 65536) + 1274048333116850421884596 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r661 col / rDen col % 65536) + 1200450918297989133405581 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r671 col / rDen col % 65536) + 1212712841408838311165011 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r681 col / rDen col % 65536) + 1207785887796856469388084 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r691 col / rDen col % 65536) + 1253179086667319099951587 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r701 col / rDen col % 65536) + 1296943817617775241153145 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r711 col / rDen col % 65536) + 1213476647875070683704436 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r721 col / rDen col % 65536) + 1216760285502947933709436 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r731 col / rDen col % 65536) + 1138040574093598151623333 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r741 col / rDen col % 65536) + 1358702626303961342715640 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r751 col / rDen col % 65536) + 1499096644040559308052109 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r761 col / rDen col % 65536) + 1189376712312886084632577 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r771 col / rDen col % 65536) + 1252077520473579922942933 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r781 col / rDen col % 65536) + 1142191740916567575082656 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r791 col / rDen col % 65536) + 1203928881792455158106791 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r801 col / rDen col % 65536) + 1104008293176420996986824 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r811 col / rDen col % 65536) + 1193327376704992318121866 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r821 col / rDen col % 65536) + 1222304871383899906912601 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r831 col / rDen col % 65536) + 1143600528856144126840604 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r841 col / rDen col % 65536) + 1238676930283340676598460 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r851 col / rDen col % 65536) + 1171950049174839201959180 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r861 col / rDen col % 65536) + 1215206075763357001974696 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r871 col / rDen col % 65536) + 1277529404635170038010467 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r881 col / rDen col % 65536) + 1241351947990842450321750 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r891 col / rDen col % 65536) + 1230020035941333729300051 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r901 col / rDen col % 65536) + 1235246801929443567005170 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r911 col / rDen col % 65536) + 1238363566752946975694711 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r921 col / rDen col % 65536) + 1166789144123001324839676 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r931 col / rDen col % 65536) + 1247654900088588880124905 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r941 col / rDen col % 65536) + 1285857087820844925344998 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r951 col / rDen col % 65536) + 1573351796528946672512297 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r961 col / rDen col % 65536) + 1191534627770556331878040 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r971 col / rDen col % 65536) + 1186566850483586195276534 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178352445900897764961417271 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_314 (col : Nat) : specialized314 col = jrNat 314 col := by
  rfl

def alphaSpecial314 (b : Nat) : Nat :=
  sumNat (fun j => (specialized314 (20*b+j) - if 314 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_314 (b : Nat) : alphaPart 314 b = alphaSpecial314 b := by
  unfold alphaPart alphaSpecial314
  simp only [specialized_correct_314]

theorem alpha_part_314_0 : alphaPart 314 0 = 5716905628213565114152896 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_1 : alphaPart 314 1 = 4079348031827459080991654 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_2 : alphaPart 314 2 = 4803299640497516890616236 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_3 : alphaPart 314 3 = 4667910980774023820338063 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_4 : alphaPart 314 4 = 6746832095469888087410202 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_5 : alphaPart 314 5 = 6412583738845965199079523 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_6 : alphaPart 314 6 = 4328415922549667326009838 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_7 : alphaPart 314 7 = 5163794312838815145483719 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_8 : alphaPart 314 8 = 4950320219651012200275931 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_9 : alphaPart 314 9 = 5749704320020757564166840 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_10 : alphaPart 314 10 = 5164156909603969604373115 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_11 : alphaPart 314 11 = 5038938860565229562119145 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_12 : alphaPart 314 12 = 5880030870456284031147668 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_13 : alphaPart 314 13 = 5653845974877254728985473 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_14 : alphaPart 314 14 = 5843874992245300766968095 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_15 : alphaPart 314 15 = 4040046634725855300407512 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_16 : alphaPart 314 16 = 4728747792505554756844178 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_17 : alphaPart 314 17 = 6124975874167040845484226 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_18 : alphaPart 314 18 = 5976587565799247082385457 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_19 : alphaPart 314 19 = 6115411146556809050440870 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_20 : alphaPart 314 20 = 5169551348332035706041736 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_21 : alphaPart 314 21 = 6098844957655426094452736 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_22 : alphaPart 314 22 = 3131737487026762395682460 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_23 : alphaPart 314 23 = 6062772178006129396620707 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_24 : alphaPart 314 24 = 5592432886697197637678173 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_25 : alphaPart 314 25 = 5557058363128980986770185 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_26 : alphaPart 314 26 = 5351880382336341155169805 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_27 : alphaPart 314 27 = 4889403011584457337065372 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_28 : alphaPart 314 28 = 3657835377608596403362643 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_29 : alphaPart 314 29 = 4865502665545670066991099 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_30 : alphaPart 314 30 = 5070915211575560887005657 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_31 : alphaPart 314 31 = 5565489853343951995058167 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_32 : alphaPart 314 32 = 5409827236141896976355851 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_33 : alphaPart 314 33 = 6378816554421509573338143 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_34 : alphaPart 314 34 = 3665514677424762928081875 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_35 : alphaPart 314 35 = 4325432350372467256860824 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_36 : alphaPart 314 36 = 4845785666385609516989655 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_37 : alphaPart 314 37 = 5791109894062079730607774 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_38 : alphaPart 314 38 = 5218058442452001271863545 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_39 : alphaPart 314 39 = 5380967319469640829124306 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_40 : alphaPart 314 40 = 6059288380760068236287113 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_41 : alphaPart 314 41 = 4667120378213768065636706 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_42 : alphaPart 314 42 = 7116372113956483435682152 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_43 : alphaPart 314 43 = 6464834946113720772186721 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_44 : alphaPart 314 44 = 5163220957328243710423550 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_45 : alphaPart 314 45 = 5637460815674750349354881 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_46 : alphaPart 314 46 = 4480330636370037564892843 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_47 : alphaPart 314 47 = 4183094354691636290077507 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_48 : alphaPart 314 48 = 4037620366662566169984712 := by
  rw [alpha_special_eq_314]
  decide +kernel
theorem alpha_part_314_49 : alphaPart 314 49 = 5063470726043391471559643 := by
  rw [alpha_special_eq_314]
  decide +kernel

def alphaValues314 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5716905628213565114152896 else (if b < 2 then 4079348031827459080991654 else 4803299640497516890616236)) else (if b < 4 then 4667910980774023820338063 else (if b < 5 then 6746832095469888087410202 else 6412583738845965199079523))) else (if b < 9 then (if b < 7 then 4328415922549667326009838 else (if b < 8 then 5163794312838815145483719 else 4950320219651012200275931)) else (if b < 10 then 5749704320020757564166840 else (if b < 11 then 5164156909603969604373115 else 5038938860565229562119145)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5880030870456284031147668 else (if b < 14 then 5653845974877254728985473 else 5843874992245300766968095)) else (if b < 16 then 4040046634725855300407512 else (if b < 17 then 4728747792505554756844178 else 6124975874167040845484226))) else (if b < 21 then (if b < 19 then 5976587565799247082385457 else (if b < 20 then 6115411146556809050440870 else 5169551348332035706041736)) else (if b < 23 then (if b < 22 then 6098844957655426094452736 else 3131737487026762395682460) else (if b < 24 then 6062772178006129396620707 else 5592432886697197637678173))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5557058363128980986770185 else (if b < 27 then 5351880382336341155169805 else 4889403011584457337065372)) else (if b < 29 then 3657835377608596403362643 else (if b < 30 then 4865502665545670066991099 else 5070915211575560887005657))) else (if b < 34 then (if b < 32 then 5565489853343951995058167 else (if b < 33 then 5409827236141896976355851 else 6378816554421509573338143)) else (if b < 35 then 3665514677424762928081875 else (if b < 36 then 4325432350372467256860824 else 4845785666385609516989655)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5791109894062079730607774 else (if b < 39 then 5218058442452001271863545 else 5380967319469640829124306)) else (if b < 41 then 6059288380760068236287113 else (if b < 42 then 4667120378213768065636706 else 7116372113956483435682152))) else (if b < 46 then (if b < 44 then 6464834946113720772186721 else (if b < 45 then 5163220957328243710423550 else 5637460815674750349354881)) else (if b < 48 then (if b < 47 then 4480330636370037564892843 else 4183094354691636290077507) else (if b < 49 then 4037620366662566169984712 else 5063470726043391471559643))))))

theorem alpha_row_314 : alphaRow 314 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 314 380000000000000000000000000 alphaValues314
  · intro b
    fin_cases b
    · exact alpha_part_314_0
    · exact alpha_part_314_1
    · exact alpha_part_314_2
    · exact alpha_part_314_3
    · exact alpha_part_314_4
    · exact alpha_part_314_5
    · exact alpha_part_314_6
    · exact alpha_part_314_7
    · exact alpha_part_314_8
    · exact alpha_part_314_9
    · exact alpha_part_314_10
    · exact alpha_part_314_11
    · exact alpha_part_314_12
    · exact alpha_part_314_13
    · exact alpha_part_314_14
    · exact alpha_part_314_15
    · exact alpha_part_314_16
    · exact alpha_part_314_17
    · exact alpha_part_314_18
    · exact alpha_part_314_19
    · exact alpha_part_314_20
    · exact alpha_part_314_21
    · exact alpha_part_314_22
    · exact alpha_part_314_23
    · exact alpha_part_314_24
    · exact alpha_part_314_25
    · exact alpha_part_314_26
    · exact alpha_part_314_27
    · exact alpha_part_314_28
    · exact alpha_part_314_29
    · exact alpha_part_314_30
    · exact alpha_part_314_31
    · exact alpha_part_314_32
    · exact alpha_part_314_33
    · exact alpha_part_314_34
    · exact alpha_part_314_35
    · exact alpha_part_314_36
    · exact alpha_part_314_37
    · exact alpha_part_314_38
    · exact alpha_part_314_39
    · exact alpha_part_314_40
    · exact alpha_part_314_41
    · exact alpha_part_314_42
    · exact alpha_part_314_43
    · exact alpha_part_314_44
    · exact alpha_part_314_45
    · exact alpha_part_314_46
    · exact alpha_part_314_47
    · exact alpha_part_314_48
    · exact alpha_part_314_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
