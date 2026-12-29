module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized364 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 180470061309732309634177865 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_364 (col : Nat) : specialized364 col = jrNat 364 col := by
  rfl

def alphaSpecial364 (b : Nat) : Nat :=
  sumNat (fun j => (specialized364 (20*b+j) - if 364 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_364 (b : Nat) : alphaPart 364 b = alphaSpecial364 b := by
  unfold alphaPart alphaSpecial364
  simp only [specialized_correct_364]

theorem alpha_part_364_0 : alphaPart 364 0 = 4159080484995765259790232 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_1 : alphaPart 364 1 = 5289657587378991751337632 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_2 : alphaPart 364 2 = 5913240507847437167999621 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_3 : alphaPart 364 3 = 5522982468803652037722784 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_4 : alphaPart 364 4 = 4949969246936941066502780 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_5 : alphaPart 364 5 = 4815732653369856784840367 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_6 : alphaPart 364 6 = 6024730625597132243027884 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_7 : alphaPart 364 7 = 5681325380220204856563624 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_8 : alphaPart 364 8 = 6210733786421223933085444 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_9 : alphaPart 364 9 = 5912017652750793622461406 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_10 : alphaPart 364 10 = 4875187844447039730521834 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_11 : alphaPart 364 11 = 5319439030976039494075766 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_12 : alphaPart 364 12 = 5021146155152317868909803 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_13 : alphaPart 364 13 = 6014049050019231474934045 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_14 : alphaPart 364 14 = 5354293356708886572019368 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_15 : alphaPart 364 15 = 4858802760128265913079093 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_16 : alphaPart 364 16 = 5744499933468332176000322 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_17 : alphaPart 364 17 = 5134273737712206903025441 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_18 : alphaPart 364 18 = 4478056126045298185783429 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_19 : alphaPart 364 19 = 5233793898232214391956094 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_20 : alphaPart 364 20 = 5999665616986123953307821 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_21 : alphaPart 364 21 = 5899367928944919875060352 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_22 : alphaPart 364 22 = 3843480756161458964718200 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_23 : alphaPart 364 23 = 5165973668111097310389179 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_24 : alphaPart 364 24 = 5484890496025760491420030 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_25 : alphaPart 364 25 = 5861253116437490730047074 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_26 : alphaPart 364 26 = 4564298671834138166104171 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_27 : alphaPart 364 27 = 5742621307111311916507591 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_28 : alphaPart 364 28 = 6705711724275687679024761 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_29 : alphaPart 364 29 = 6502531962410799578414686 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_30 : alphaPart 364 30 = 5884781175638731856932351 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_31 : alphaPart 364 31 = 4047824491279939930533860 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_32 : alphaPart 364 32 = 5399873871775886536889103 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_33 : alphaPart 364 33 = 6327353737192577627299083 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_34 : alphaPart 364 34 = 5227037448817088602919518 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_35 : alphaPart 364 35 = 5260112793309426901599215 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_36 : alphaPart 364 36 = 4684868546489363115338349 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_37 : alphaPart 364 37 = 5209488972334828736777969 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_38 : alphaPart 364 38 = 5165881513763062213691820 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_39 : alphaPart 364 39 = 5550667752948846915388957 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_40 : alphaPart 364 40 = 4664987183013521816231957 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_41 : alphaPart 364 41 = 5480357798824712887781778 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_42 : alphaPart 364 42 = 5354277953606471483124671 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_43 : alphaPart 364 43 = 5274798167898120214495945 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_44 : alphaPart 364 44 = 5857305109727426764190850 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_45 : alphaPart 364 45 = 4675504304609909394205470 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_46 : alphaPart 364 46 = 4927572398437405390659381 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_47 : alphaPart 364 47 = 6263591595991528135406727 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_48 : alphaPart 364 48 = 5091484102116884149589357 := by
  rw [alpha_special_eq_364]
  decide +kernel
theorem alpha_part_364_49 : alphaPart 364 49 = 5064422923300485345011787 := by
  rw [alpha_special_eq_364]
  decide +kernel

def alphaValues364 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4159080484995765259790232 else (if b < 2 then 5289657587378991751337632 else 5913240507847437167999621)) else (if b < 4 then 5522982468803652037722784 else (if b < 5 then 4949969246936941066502780 else 4815732653369856784840367))) else (if b < 9 then (if b < 7 then 6024730625597132243027884 else (if b < 8 then 5681325380220204856563624 else 6210733786421223933085444)) else (if b < 10 then 5912017652750793622461406 else (if b < 11 then 4875187844447039730521834 else 5319439030976039494075766)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5021146155152317868909803 else (if b < 14 then 6014049050019231474934045 else 5354293356708886572019368)) else (if b < 16 then 4858802760128265913079093 else (if b < 17 then 5744499933468332176000322 else 5134273737712206903025441))) else (if b < 21 then (if b < 19 then 4478056126045298185783429 else (if b < 20 then 5233793898232214391956094 else 5999665616986123953307821)) else (if b < 23 then (if b < 22 then 5899367928944919875060352 else 3843480756161458964718200) else (if b < 24 then 5165973668111097310389179 else 5484890496025760491420030))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5861253116437490730047074 else (if b < 27 then 4564298671834138166104171 else 5742621307111311916507591)) else (if b < 29 then 6705711724275687679024761 else (if b < 30 then 6502531962410799578414686 else 5884781175638731856932351))) else (if b < 34 then (if b < 32 then 4047824491279939930533860 else (if b < 33 then 5399873871775886536889103 else 6327353737192577627299083)) else (if b < 35 then 5227037448817088602919518 else (if b < 36 then 5260112793309426901599215 else 4684868546489363115338349)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5209488972334828736777969 else (if b < 39 then 5165881513763062213691820 else 5550667752948846915388957)) else (if b < 41 then 4664987183013521816231957 else (if b < 42 then 5480357798824712887781778 else 5354277953606471483124671))) else (if b < 46 then (if b < 44 then 5274798167898120214495945 else (if b < 45 then 5857305109727426764190850 else 4675504304609909394205470)) else (if b < 48 then (if b < 47 then 4927572398437405390659381 else 6263591595991528135406727) else (if b < 49 then 5091484102116884149589357 else 5064422923300485345011787))))))

theorem alpha_row_364 : alphaRow 364 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 364 380000000000000000000000000 alphaValues364
  · intro b
    fin_cases b
    · exact alpha_part_364_0
    · exact alpha_part_364_1
    · exact alpha_part_364_2
    · exact alpha_part_364_3
    · exact alpha_part_364_4
    · exact alpha_part_364_5
    · exact alpha_part_364_6
    · exact alpha_part_364_7
    · exact alpha_part_364_8
    · exact alpha_part_364_9
    · exact alpha_part_364_10
    · exact alpha_part_364_11
    · exact alpha_part_364_12
    · exact alpha_part_364_13
    · exact alpha_part_364_14
    · exact alpha_part_364_15
    · exact alpha_part_364_16
    · exact alpha_part_364_17
    · exact alpha_part_364_18
    · exact alpha_part_364_19
    · exact alpha_part_364_20
    · exact alpha_part_364_21
    · exact alpha_part_364_22
    · exact alpha_part_364_23
    · exact alpha_part_364_24
    · exact alpha_part_364_25
    · exact alpha_part_364_26
    · exact alpha_part_364_27
    · exact alpha_part_364_28
    · exact alpha_part_364_29
    · exact alpha_part_364_30
    · exact alpha_part_364_31
    · exact alpha_part_364_32
    · exact alpha_part_364_33
    · exact alpha_part_364_34
    · exact alpha_part_364_35
    · exact alpha_part_364_36
    · exact alpha_part_364_37
    · exact alpha_part_364_38
    · exact alpha_part_364_39
    · exact alpha_part_364_40
    · exact alpha_part_364_41
    · exact alpha_part_364_42
    · exact alpha_part_364_43
    · exact alpha_part_364_44
    · exact alpha_part_364_45
    · exact alpha_part_364_46
    · exact alpha_part_364_47
    · exact alpha_part_364_48
    · exact alpha_part_364_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
