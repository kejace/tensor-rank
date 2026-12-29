module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized394 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1051491981992069303268034 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r984 col / rDen col % 65536))) + (1345747026471934186283984 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r994 col / rDen col % 65536))) + (1225035611230574459815258 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1004 col / rDen col % 65536))) + (1235154218166579578866240 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1014 col / rDen col % 65536))) + (1192436091585017130541433 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1024 col / rDen col % 65536))) + (1198603143983414860438063 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1034 col / rDen col % 65536))) + (1462583747454841057515449 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1044 col / rDen col % 65536))) + (1438203636002633776683640 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1054 col / rDen col % 65536))) + (1396043122775023744813297 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1064 col / rDen col % 65536))) + (1160339175433373707734724 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1074 col / rDen col % 65536))) + (987877379021325735256816 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1084 col / rDen col % 65536))) + (1208177293201076657803418 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1094 col / rDen col % 65536))) + (1174266719811525664327084 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1104 col / rDen col % 65536))) + (1121559425446630338262440 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1114 col / rDen col % 65536))) + (1182365241535429073014351 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1124 col / rDen col % 65536))) + (1333104114768011884656234 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1134 col / rDen col % 65536))) + (1214333735054911363491136 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1144 col / rDen col % 65536))) + (1185904406874319860218052 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1154 col / rDen col % 65536))) + (1212860770146001370373996 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1164 col / rDen col % 65536))) + (1059606943440423307184146 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1174 col / rDen col % 65536))) + (1128799840634469452279893 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1184 col / rDen col % 65536))) + (1210462502623552890532411 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1194 col / rDen col % 65536))) + (1141487581987930017311888 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1204 col / rDen col % 65536))) + (1181543675322157725699595 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1214 col / rDen col % 65536))) + (1213307543833404386240724 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1224 col / rDen col % 65536))) + (995582463006562532153101 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1234 col / rDen col % 65536))) + (1384474299508424544057217 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1244 col / rDen col % 65536))) + (1341265318489855649492356 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1254 col / rDen col % 65536))) + (1037177715744793444341019 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1264 col / rDen col % 65536))) + (1224217827981576646175638 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1274 col / rDen col % 65536))) + (1072030123788045006922266 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1284 col / rDen col % 65536))) + (1193060437055414919745789 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1294 col / rDen col % 65536))) + (1276709277321793580578960 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1304 col / rDen col % 65536))) + (1250056249120547966776471 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1314 col / rDen col % 65536))) + (1214056557826686500809141 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1324 col / rDen col % 65536))) + (991032043986921228923851 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1334 col / rDen col % 65536))) + (1277234182683357824164576 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1344 col / rDen col % 65536))) + (1233608885439274916610944 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1354 col / rDen col % 65536))) + (1180199069593453113130000 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1364 col / rDen col % 65536))) + (1246936422187183085085604 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1374 col / rDen col % 65536))) + (1459729071371954592063036 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1384 col / rDen col % 65536))) + (1209034670070632286155053 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1394 col / rDen col % 65536))) + (1209793247134509511072306 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1404 col / rDen col % 65536))) + (1266355971652956622032760 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1414 col / rDen col % 65536))) + (1237043343707282117736025 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1424 col / rDen col % 65536))) + (1059927816499666459482050 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1434 col / rDen col % 65536))) + (1214526760823012231175982 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1444 col / rDen col % 65536))) + (1442751396183340149293829 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1454 col / rDen col % 65536))) + (1170798911552357633328192 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178849602468093328209724322 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_394 (col : Nat) : specialized394 col = jrNat 394 col := by
  rfl

def alphaSpecial394 (b : Nat) : Nat :=
  sumNat (fun j => (specialized394 (20*b+j) - if 394 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_394 (b : Nat) : alphaPart 394 b = alphaSpecial394 b := by
  unfold alphaPart alphaSpecial394
  simp only [specialized_correct_394]

theorem alpha_part_394_0 : alphaPart 394 0 = 5993884919322824103600014 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_1 : alphaPart 394 1 = 5171621988584629887106058 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_2 : alphaPart 394 2 = 5655185334151966243354537 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_3 : alphaPart 394 3 = 6638100714853544937782821 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_4 : alphaPart 394 4 = 4802277326396000806351729 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_5 : alphaPart 394 5 = 4748121041234757909669528 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_6 : alphaPart 394 6 = 4631444975179681783808301 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_7 : alphaPart 394 7 = 6444923151359156258090786 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_8 : alphaPart 394 8 = 4582517699375947284099020 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_9 : alphaPart 394 9 = 5593164880993152154400305 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_10 : alphaPart 394 10 = 7289491103721230544978176 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_11 : alphaPart 394 11 = 5512133559083817576398164 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_12 : alphaPart 394 12 = 6635941245303524006670636 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_13 : alphaPart 394 13 = 3809753697403996905319361 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_14 : alphaPart 394 14 = 4891280615529022357284850 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_15 : alphaPart 394 15 = 5029399185308764159287607 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_16 : alphaPart 394 16 = 8027370792325303029945028 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_17 : alphaPart 394 17 = 6627106653258709978234061 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_18 : alphaPart 394 18 = 6127083459710967574348237 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_19 : alphaPart 394 19 = 5928083680014812459229551 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_20 : alphaPart 394 20 = 5836150660538134151398014 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_21 : alphaPart 394 21 = 5282724168249513304070801 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_22 : alphaPart 394 22 = 5099499443125075899926488 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_23 : alphaPart 394 23 = 6672609630736518977233578 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_24 : alphaPart 394 24 = 5809218967659922731095189 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_25 : alphaPart 394 25 = 5657136854955983404057802 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_26 : alphaPart 394 26 = 5824352106774827463312594 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_27 : alphaPart 394 27 = 5489102712669244592118844 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_28 : alphaPart 394 28 = 5371589351664473677358690 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_29 : alphaPart 394 29 = 5929716363525167898543602 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_30 : alphaPart 394 30 = 6093268294707136785275671 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_31 : alphaPart 394 31 = 6631447411853858686820173 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_32 : alphaPart 394 32 = 6253817625811212517127645 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_33 : alphaPart 394 33 = 4232210438228433430790977 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_34 : alphaPart 394 34 = 4906877754546376925849637 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_35 : alphaPart 394 35 = 5044050653836803152264045 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_36 : alphaPart 394 36 = 4835904071946897194606283 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_37 : alphaPart 394 37 = 4831175895538481921799408 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_38 : alphaPart 394 38 = 6269455237706729286339673 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_39 : alphaPart 394 39 = 6744726611259038391920266 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_40 : alphaPart 394 40 = 6940355958783420025205746 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_41 : alphaPart 394 41 = 6467507150571258815424492 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_42 : alphaPart 394 42 = 8001145238454008251599100 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_43 : alphaPart 394 43 = 6778712072422314201756497 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_44 : alphaPart 394 44 = 5588998383806646451380528 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_45 : alphaPart 394 45 = 5579949784694399035959031 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_46 : alphaPart 394 46 = 4784477834124652811533570 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_47 : alphaPart 394 47 = 4748531437935502479710096 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_48 : alphaPart 394 48 = 5860924522047983604582071 := by
  rw [alpha_special_eq_394]
  decide +kernel
theorem alpha_part_394_49 : alphaPart 394 49 = 5741915943357267929578616 := by
  rw [alpha_special_eq_394]
  decide +kernel

def alphaValues394 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5993884919322824103600014 else (if b < 2 then 5171621988584629887106058 else 5655185334151966243354537)) else (if b < 4 then 6638100714853544937782821 else (if b < 5 then 4802277326396000806351729 else 4748121041234757909669528))) else (if b < 9 then (if b < 7 then 4631444975179681783808301 else (if b < 8 then 6444923151359156258090786 else 4582517699375947284099020)) else (if b < 10 then 5593164880993152154400305 else (if b < 11 then 7289491103721230544978176 else 5512133559083817576398164)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6635941245303524006670636 else (if b < 14 then 3809753697403996905319361 else 4891280615529022357284850)) else (if b < 16 then 5029399185308764159287607 else (if b < 17 then 8027370792325303029945028 else 6627106653258709978234061))) else (if b < 21 then (if b < 19 then 6127083459710967574348237 else (if b < 20 then 5928083680014812459229551 else 5836150660538134151398014)) else (if b < 23 then (if b < 22 then 5282724168249513304070801 else 5099499443125075899926488) else (if b < 24 then 6672609630736518977233578 else 5809218967659922731095189))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5657136854955983404057802 else (if b < 27 then 5824352106774827463312594 else 5489102712669244592118844)) else (if b < 29 then 5371589351664473677358690 else (if b < 30 then 5929716363525167898543602 else 6093268294707136785275671))) else (if b < 34 then (if b < 32 then 6631447411853858686820173 else (if b < 33 then 6253817625811212517127645 else 4232210438228433430790977)) else (if b < 35 then 4906877754546376925849637 else (if b < 36 then 5044050653836803152264045 else 4835904071946897194606283)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4831175895538481921799408 else (if b < 39 then 6269455237706729286339673 else 6744726611259038391920266)) else (if b < 41 then 6940355958783420025205746 else (if b < 42 then 6467507150571258815424492 else 8001145238454008251599100))) else (if b < 46 then (if b < 44 then 6778712072422314201756497 else (if b < 45 then 5588998383806646451380528 else 5579949784694399035959031)) else (if b < 48 then (if b < 47 then 4784477834124652811533570 else 4748531437935502479710096) else (if b < 49 then 5860924522047983604582071 else 5741915943357267929578616))))))

theorem alpha_row_394 : alphaRow 394 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 394 380000000000000000000000000 alphaValues394
  · intro b
    fin_cases b
    · exact alpha_part_394_0
    · exact alpha_part_394_1
    · exact alpha_part_394_2
    · exact alpha_part_394_3
    · exact alpha_part_394_4
    · exact alpha_part_394_5
    · exact alpha_part_394_6
    · exact alpha_part_394_7
    · exact alpha_part_394_8
    · exact alpha_part_394_9
    · exact alpha_part_394_10
    · exact alpha_part_394_11
    · exact alpha_part_394_12
    · exact alpha_part_394_13
    · exact alpha_part_394_14
    · exact alpha_part_394_15
    · exact alpha_part_394_16
    · exact alpha_part_394_17
    · exact alpha_part_394_18
    · exact alpha_part_394_19
    · exact alpha_part_394_20
    · exact alpha_part_394_21
    · exact alpha_part_394_22
    · exact alpha_part_394_23
    · exact alpha_part_394_24
    · exact alpha_part_394_25
    · exact alpha_part_394_26
    · exact alpha_part_394_27
    · exact alpha_part_394_28
    · exact alpha_part_394_29
    · exact alpha_part_394_30
    · exact alpha_part_394_31
    · exact alpha_part_394_32
    · exact alpha_part_394_33
    · exact alpha_part_394_34
    · exact alpha_part_394_35
    · exact alpha_part_394_36
    · exact alpha_part_394_37
    · exact alpha_part_394_38
    · exact alpha_part_394_39
    · exact alpha_part_394_40
    · exact alpha_part_394_41
    · exact alpha_part_394_42
    · exact alpha_part_394_43
    · exact alpha_part_394_44
    · exact alpha_part_394_45
    · exact alpha_part_394_46
    · exact alpha_part_394_47
    · exact alpha_part_394_48
    · exact alpha_part_394_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
