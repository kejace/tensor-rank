module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized374 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r3 col / rDen col % 65536) + 1278693793835371651941424 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r13 col / rDen col % 65536) + 1146883281572216891313384 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r23 col / rDen col % 65536) + 1180839680968609942245274 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r33 col / rDen col % 65536) + 1189709713892217923414284 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r43 col / rDen col % 65536) + 1202830034885400905650947 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r53 col / rDen col % 65536) + 1260154436608401281560651 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r63 col / rDen col % 65536) + 1359152070282824497858432 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r73 col / rDen col % 65536) + 1344989938640872332372824 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r83 col / rDen col % 65536) + 1317008291925785995591211 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r93 col / rDen col % 65536) + 1314736090446797370644200 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r103 col / rDen col % 65536) + 988878916517370099550096 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r113 col / rDen col % 65536) + 1199477877368421631061202 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r123 col / rDen col % 65536) + 1241099080027459047014716 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r133 col / rDen col % 65536) + 1258888608946558479464138 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r143 col / rDen col % 65536) + 1193849934350333617544701 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r153 col / rDen col % 65536) + 1040822247089481444554854 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r163 col / rDen col % 65536) + 1252556542530585537009376 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r173 col / rDen col % 65536) + 1175454833506181547966666 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r183 col / rDen col % 65536) + 1235044424675287235085531 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r193 col / rDen col % 65536) + 1211702738308143552798130 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r203 col / rDen col % 65536) + 1473038315258475337437253 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r213 col / rDen col % 65536) + 1222880524074274514389411 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r223 col / rDen col % 65536) + 1200235620397887007099848 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r233 col / rDen col % 65536) + 1211724309772247532587349 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r243 col / rDen col % 65536) + 1187627519621785108012318 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r253 col / rDen col % 65536) + 1311261130084017802440856 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r263 col / rDen col % 65536) + 1389633117618580105854055 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r273 col / rDen col % 65536) + 1268391804071117312061466 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r283 col / rDen col % 65536) + 1002169454259581415454045 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r293 col / rDen col % 65536) + 1415306230004605726751560 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r303 col / rDen col % 65536) + 1224656709964104625143466 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r313 col / rDen col % 65536) + 1248603599715190212517612 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r323 col / rDen col % 65536) + 1189986285956185321189336 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r333 col / rDen col % 65536) + 1178313275862769277254453 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r343 col / rDen col % 65536) + 1223798278117171883377597 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r353 col / rDen col % 65536) + 1262005206444128101703155 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r363 col / rDen col % 65536) + 1243996256156912776704226 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r373 col / rDen col % 65536) + 1254214743450923977202816 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r383 col / rDen col % 65536) + 1123756421656066808341449 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r393 col / rDen col % 65536) + 1250217649640855487776632 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r403 col / rDen col % 65536) + 1083415714387140455205801 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r413 col / rDen col % 65536) + 1209516747968481335002259 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r423 col / rDen col % 65536) + 1215452079895685409321626 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r433 col / rDen col % 65536) + 1273913002355330558407728 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r443 col / rDen col % 65536) + 1192618972113402347635207 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r453 col / rDen col % 65536) + 1157436307304944544722450 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r463 col / rDen col % 65536) + 1157247028329275324602063 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r473 col / rDen col % 65536) + 1283545656774010146674920 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r483 col / rDen col % 65536) + 1331791259486433206485560 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179235725186168279830508922 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_374 (col : Nat) : specialized374 col = jrNat 374 col := by
  rfl

def alphaSpecial374 (b : Nat) : Nat :=
  sumNat (fun j => (specialized374 (20*b+j) - if 374 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_374 (b : Nat) : alphaPart 374 b = alphaSpecial374 b := by
  unfold alphaPart alphaSpecial374
  simp only [specialized_correct_374]

theorem alpha_part_374_0 : alphaPart 374 0 = 4566318437037537517504277 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_1 : alphaPart 374 1 = 4856646383322034902821807 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_2 : alphaPart 374 2 = 5438906654871754718492704 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_3 : alphaPart 374 3 = 5014870505902352609549424 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_4 : alphaPart 374 4 = 6273159361489752774563650 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_5 : alphaPart 374 5 = 5122569263525144893516153 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_6 : alphaPart 374 6 = 4134743259836387101378498 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_7 : alphaPart 374 7 = 4174003737543559817456217 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_8 : alphaPart 374 8 = 3205346972745711627895128 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_9 : alphaPart 374 9 = 5184361581188980562931924 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_10 : alphaPart 374 10 = 5181476754539972872508449 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_11 : alphaPart 374 11 = 5228809746232506097181086 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_12 : alphaPart 374 12 = 5665731097631114490045201 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_13 : alphaPart 374 13 = 3575625749981512522962222 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_14 : alphaPart 374 14 = 5024823706337896295184711 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_15 : alphaPart 374 15 = 5593093624288011792099978 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_16 : alphaPart 374 16 = 4485106680701554180301481 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_17 : alphaPart 374 17 = 3097485701562578027215923 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_18 : alphaPart 374 18 = 7064771440127125601781496 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_19 : alphaPart 374 19 = 3726589044547996651474608 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_20 : alphaPart 374 20 = 6690388380178596237201036 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_21 : alphaPart 374 21 = 5332614972167821566063302 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_22 : alphaPart 374 22 = 3781915324636834689466513 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_23 : alphaPart 374 23 = 3967263394744343132457144 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_24 : alphaPart 374 24 = 5259311993955182700571017 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_25 : alphaPart 374 25 = 4356812965173653710601614 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_26 : alphaPart 374 26 = 4990248214493963476742880 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_27 : alphaPart 374 27 = 5434266754326693898293533 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_28 : alphaPart 374 28 = 3524818745422916342131167 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_29 : alphaPart 374 29 = 6100030736071347786858243 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_30 : alphaPart 374 30 = 3416196402936145023612849 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_31 : alphaPart 374 31 = 4648262668968228059446412 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_32 : alphaPart 374 32 = 5661749020723239099688949 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_33 : alphaPart 374 33 = 6454282743468850401851192 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_34 : alphaPart 374 34 = 4404440404308978542380252 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_35 : alphaPart 374 35 = 4335973617006503959161285 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_36 : alphaPart 374 36 = 4232045128485418800499867 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_37 : alphaPart 374 37 = 3988780406047779388020425 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_38 : alphaPart 374 38 = 4793423728107336707229447 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_39 : alphaPart 374 39 = 3817222983593786877100106 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_40 : alphaPart 374 40 = 4318187745371371320311638 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_41 : alphaPart 374 41 = 3670855655140673227025452 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_42 : alphaPart 374 42 = 3548992673509194564124403 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_43 : alphaPart 374 43 = 4844026523217698628182255 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_44 : alphaPart 374 44 = 2979443176468223038682332 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_45 : alphaPart 374 45 = 4486760717114650674483829 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_46 : alphaPart 374 46 = 5720708114796783625140868 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_47 : alphaPart 374 47 = 4501255112352107924898221 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_48 : alphaPart 374 48 = 2746060135676522317877124 := by
  rw [alpha_special_eq_374]
  decide +kernel
theorem alpha_part_374_49 : alphaPart 374 49 = 5768561351380002583129798 := by
  rw [alpha_special_eq_374]
  decide +kernel

def alphaValues374 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4566318437037537517504277 else (if b < 2 then 4856646383322034902821807 else 5438906654871754718492704)) else (if b < 4 then 5014870505902352609549424 else (if b < 5 then 6273159361489752774563650 else 5122569263525144893516153))) else (if b < 9 then (if b < 7 then 4134743259836387101378498 else (if b < 8 then 4174003737543559817456217 else 3205346972745711627895128)) else (if b < 10 then 5184361581188980562931924 else (if b < 11 then 5181476754539972872508449 else 5228809746232506097181086)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5665731097631114490045201 else (if b < 14 then 3575625749981512522962222 else 5024823706337896295184711)) else (if b < 16 then 5593093624288011792099978 else (if b < 17 then 4485106680701554180301481 else 3097485701562578027215923))) else (if b < 21 then (if b < 19 then 7064771440127125601781496 else (if b < 20 then 3726589044547996651474608 else 6690388380178596237201036)) else (if b < 23 then (if b < 22 then 5332614972167821566063302 else 3781915324636834689466513) else (if b < 24 then 3967263394744343132457144 else 5259311993955182700571017))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4356812965173653710601614 else (if b < 27 then 4990248214493963476742880 else 5434266754326693898293533)) else (if b < 29 then 3524818745422916342131167 else (if b < 30 then 6100030736071347786858243 else 3416196402936145023612849))) else (if b < 34 then (if b < 32 then 4648262668968228059446412 else (if b < 33 then 5661749020723239099688949 else 6454282743468850401851192)) else (if b < 35 then 4404440404308978542380252 else (if b < 36 then 4335973617006503959161285 else 4232045128485418800499867)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3988780406047779388020425 else (if b < 39 then 4793423728107336707229447 else 3817222983593786877100106)) else (if b < 41 then 4318187745371371320311638 else (if b < 42 then 3670855655140673227025452 else 3548992673509194564124403))) else (if b < 46 then (if b < 44 then 4844026523217698628182255 else (if b < 45 then 2979443176468223038682332 else 4486760717114650674483829)) else (if b < 48 then (if b < 47 then 5720708114796783625140868 else 4501255112352107924898221) else (if b < 49 then 2746060135676522317877124 else 5768561351380002583129798))))))

theorem alpha_row_374 : alphaRow 374 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 374 380000000000000000000000000 alphaValues374
  · intro b
    fin_cases b
    · exact alpha_part_374_0
    · exact alpha_part_374_1
    · exact alpha_part_374_2
    · exact alpha_part_374_3
    · exact alpha_part_374_4
    · exact alpha_part_374_5
    · exact alpha_part_374_6
    · exact alpha_part_374_7
    · exact alpha_part_374_8
    · exact alpha_part_374_9
    · exact alpha_part_374_10
    · exact alpha_part_374_11
    · exact alpha_part_374_12
    · exact alpha_part_374_13
    · exact alpha_part_374_14
    · exact alpha_part_374_15
    · exact alpha_part_374_16
    · exact alpha_part_374_17
    · exact alpha_part_374_18
    · exact alpha_part_374_19
    · exact alpha_part_374_20
    · exact alpha_part_374_21
    · exact alpha_part_374_22
    · exact alpha_part_374_23
    · exact alpha_part_374_24
    · exact alpha_part_374_25
    · exact alpha_part_374_26
    · exact alpha_part_374_27
    · exact alpha_part_374_28
    · exact alpha_part_374_29
    · exact alpha_part_374_30
    · exact alpha_part_374_31
    · exact alpha_part_374_32
    · exact alpha_part_374_33
    · exact alpha_part_374_34
    · exact alpha_part_374_35
    · exact alpha_part_374_36
    · exact alpha_part_374_37
    · exact alpha_part_374_38
    · exact alpha_part_374_39
    · exact alpha_part_374_40
    · exact alpha_part_374_41
    · exact alpha_part_374_42
    · exact alpha_part_374_43
    · exact alpha_part_374_44
    · exact alpha_part_374_45
    · exact alpha_part_374_46
    · exact alpha_part_374_47
    · exact alpha_part_374_48
    · exact alpha_part_374_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
