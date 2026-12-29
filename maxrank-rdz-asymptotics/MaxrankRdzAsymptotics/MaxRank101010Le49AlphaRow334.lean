module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized334 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178729610553921882893618972 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_334 (col : Nat) : specialized334 col = jrNat 334 col := by
  rfl

def alphaSpecial334 (b : Nat) : Nat :=
  sumNat (fun j => (specialized334 (20*b+j) - if 334 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_334 (b : Nat) : alphaPart 334 b = alphaSpecial334 b := by
  unfold alphaPart alphaSpecial334
  simp only [specialized_correct_334]

theorem alpha_part_334_0 : alphaPart 334 0 = 5938779908925424879528323 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_1 : alphaPart 334 1 = 4837249784759876330565391 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_2 : alphaPart 334 2 = 5635255824286621452413959 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_3 : alphaPart 334 3 = 6411830813443267281945255 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_4 : alphaPart 334 4 = 5002544532229748949604007 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_5 : alphaPart 334 5 = 5747732111877543772468965 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_6 : alphaPart 334 6 = 5408710341359813511767253 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_7 : alphaPart 334 7 = 5703940283285528885921995 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_8 : alphaPart 334 8 = 5054682176259358549576267 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_9 : alphaPart 334 9 = 6737042563446790628010048 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_10 : alphaPart 334 10 = 6723178222543312856395134 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_11 : alphaPart 334 11 = 5236848828342625521707060 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_12 : alphaPart 334 12 = 6453672387659078170956237 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_13 : alphaPart 334 13 = 6156087135764139601593445 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_14 : alphaPart 334 14 = 4959276759663736524098611 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_15 : alphaPart 334 15 = 5695426196971876182906080 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_16 : alphaPart 334 16 = 5495209288048981348038941 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_17 : alphaPart 334 17 = 5692027459644851999872827 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_18 : alphaPart 334 18 = 5162607472087735014873561 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_19 : alphaPart 334 19 = 5712103949987080088445779 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_20 : alphaPart 334 20 = 6721992920874509977320441 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_21 : alphaPart 334 21 = 3837703633006165556702493 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_22 : alphaPart 334 22 = 5252523659065559705084928 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_23 : alphaPart 334 23 = 3920366480750642383455225 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_24 : alphaPart 334 24 = 5836843897922016233676390 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_25 : alphaPart 334 25 = 4261758672779878035465827 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_26 : alphaPart 334 26 = 4056492868952887887369719 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_27 : alphaPart 334 27 = 5507859606653462517321972 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_28 : alphaPart 334 28 = 4062375037168173905289316 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_29 : alphaPart 334 29 = 5781438143716037804946773 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_30 : alphaPart 334 30 = 5156071430252776838884454 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_31 : alphaPart 334 31 = 7100554590102986438288315 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_32 : alphaPart 334 32 = 5959822688063097893698673 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_33 : alphaPart 334 33 = 4270451834408701109777199 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_34 : alphaPart 334 34 = 5134975151363649415126437 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_35 : alphaPart 334 35 = 4006364096255547147700798 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_36 : alphaPart 334 36 = 5153047795586625880386402 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_37 : alphaPart 334 37 = 5781623744622996424693055 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_38 : alphaPart 334 38 = 6446181251645592685259977 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_39 : alphaPart 334 39 = 5536866267758342917847551 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_40 : alphaPart 334 40 = 6055304142401348900021255 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_41 : alphaPart 334 41 = 4414286659858596275350706 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_42 : alphaPart 334 42 = 6431047203235810154898428 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_43 : alphaPart 334 43 = 5130831499635900064262943 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_44 : alphaPart 334 44 = 5447583562268265244577554 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_45 : alphaPart 334 45 = 5061034793961107275245704 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_46 : alphaPart 334 46 = 6452980587944771893408904 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_47 : alphaPart 334 47 = 6456279578455914939961038 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_48 : alphaPart 334 48 = 7007033498401694542788397 := by
  rw [alpha_special_eq_334]
  decide +kernel
theorem alpha_part_334_49 : alphaPart 334 49 = 5796518737881296421479833 := by
  rw [alpha_special_eq_334]
  decide +kernel

def alphaValues334 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5938779908925424879528323 else (if b < 2 then 4837249784759876330565391 else 5635255824286621452413959)) else (if b < 4 then 6411830813443267281945255 else (if b < 5 then 5002544532229748949604007 else 5747732111877543772468965))) else (if b < 9 then (if b < 7 then 5408710341359813511767253 else (if b < 8 then 5703940283285528885921995 else 5054682176259358549576267)) else (if b < 10 then 6737042563446790628010048 else (if b < 11 then 6723178222543312856395134 else 5236848828342625521707060)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6453672387659078170956237 else (if b < 14 then 6156087135764139601593445 else 4959276759663736524098611)) else (if b < 16 then 5695426196971876182906080 else (if b < 17 then 5495209288048981348038941 else 5692027459644851999872827))) else (if b < 21 then (if b < 19 then 5162607472087735014873561 else (if b < 20 then 5712103949987080088445779 else 6721992920874509977320441)) else (if b < 23 then (if b < 22 then 3837703633006165556702493 else 5252523659065559705084928) else (if b < 24 then 3920366480750642383455225 else 5836843897922016233676390))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4261758672779878035465827 else (if b < 27 then 4056492868952887887369719 else 5507859606653462517321972)) else (if b < 29 then 4062375037168173905289316 else (if b < 30 then 5781438143716037804946773 else 5156071430252776838884454))) else (if b < 34 then (if b < 32 then 7100554590102986438288315 else (if b < 33 then 5959822688063097893698673 else 4270451834408701109777199)) else (if b < 35 then 5134975151363649415126437 else (if b < 36 then 4006364096255547147700798 else 5153047795586625880386402)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5781623744622996424693055 else (if b < 39 then 6446181251645592685259977 else 5536866267758342917847551)) else (if b < 41 then 6055304142401348900021255 else (if b < 42 then 4414286659858596275350706 else 6431047203235810154898428))) else (if b < 46 then (if b < 44 then 5130831499635900064262943 else (if b < 45 then 5447583562268265244577554 else 5061034793961107275245704)) else (if b < 48 then (if b < 47 then 6452980587944771893408904 else 6456279578455914939961038) else (if b < 49 then 7007033498401694542788397 else 5796518737881296421479833))))))

theorem alpha_row_334 : alphaRow 334 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 334 380000000000000000000000000 alphaValues334
  · intro b
    fin_cases b
    · exact alpha_part_334_0
    · exact alpha_part_334_1
    · exact alpha_part_334_2
    · exact alpha_part_334_3
    · exact alpha_part_334_4
    · exact alpha_part_334_5
    · exact alpha_part_334_6
    · exact alpha_part_334_7
    · exact alpha_part_334_8
    · exact alpha_part_334_9
    · exact alpha_part_334_10
    · exact alpha_part_334_11
    · exact alpha_part_334_12
    · exact alpha_part_334_13
    · exact alpha_part_334_14
    · exact alpha_part_334_15
    · exact alpha_part_334_16
    · exact alpha_part_334_17
    · exact alpha_part_334_18
    · exact alpha_part_334_19
    · exact alpha_part_334_20
    · exact alpha_part_334_21
    · exact alpha_part_334_22
    · exact alpha_part_334_23
    · exact alpha_part_334_24
    · exact alpha_part_334_25
    · exact alpha_part_334_26
    · exact alpha_part_334_27
    · exact alpha_part_334_28
    · exact alpha_part_334_29
    · exact alpha_part_334_30
    · exact alpha_part_334_31
    · exact alpha_part_334_32
    · exact alpha_part_334_33
    · exact alpha_part_334_34
    · exact alpha_part_334_35
    · exact alpha_part_334_36
    · exact alpha_part_334_37
    · exact alpha_part_334_38
    · exact alpha_part_334_39
    · exact alpha_part_334_40
    · exact alpha_part_334_41
    · exact alpha_part_334_42
    · exact alpha_part_334_43
    · exact alpha_part_334_44
    · exact alpha_part_334_45
    · exact alpha_part_334_46
    · exact alpha_part_334_47
    · exact alpha_part_334_48
    · exact alpha_part_334_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
