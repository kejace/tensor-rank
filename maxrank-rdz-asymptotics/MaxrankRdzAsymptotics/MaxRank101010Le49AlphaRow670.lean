module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized670 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r497 col / rDen col % 65536) + 1131196921582271590012054 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r507 col / rDen col % 65536) + 1288566087941143123600392 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r517 col / rDen col % 65536) + 1315796249141615524176355 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r527 col / rDen col % 65536) + 972956096395654145079930 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r537 col / rDen col % 65536) + 1505200361603064725563216 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r547 col / rDen col % 65536) + 1275446482865553633078254 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r557 col / rDen col % 65536) + 1223432036592778199495330 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r567 col / rDen col % 65536) + 1210289138866278209000128 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r577 col / rDen col % 65536) + 1271495992684670791117916 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r587 col / rDen col % 65536) + 1237361758673044755891654 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r597 col / rDen col % 65536) + 1194099955339026052252926 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r607 col / rDen col % 65536) + 1337326170728272691515376 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r617 col / rDen col % 65536) + 1434276117476182585229466 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r627 col / rDen col % 65536) + 1130942441031038594990963 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r637 col / rDen col % 65536) + 1125498973094124286366323 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r647 col / rDen col % 65536) + 1169024530284906107389716 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r657 col / rDen col % 65536) + 1128827215292925737213374 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r667 col / rDen col % 65536) + 945408514056290989128112 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r677 col / rDen col % 65536) + 1284431411565746096113501 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r687 col / rDen col % 65536) + 1216283209775526004767392 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r697 col / rDen col % 65536) + 1249114411263564185120155 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r707 col / rDen col % 65536) + 1201462634265607393812572 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r717 col / rDen col % 65536) + 1207240207119596439221164 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r727 col / rDen col % 65536) + 1268448088628502999818861 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r737 col / rDen col % 65536) + 1239664509749907931222894 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r747 col / rDen col % 65536) + 1205078698342794099609346 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r757 col / rDen col % 65536) + 1206361073539159671615673 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r767 col / rDen col % 65536) + 1216825389637276176942276 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r777 col / rDen col % 65536) + 1199573387625006445759555 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r787 col / rDen col % 65536) + 1089195929378707280394949 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r797 col / rDen col % 65536) + 1222896113513615680706736 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r807 col / rDen col % 65536) + 1287774262476190053119968 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r817 col / rDen col % 65536) + 1213816832587302428141844 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r827 col / rDen col % 65536) + 851353954610656543675696 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r837 col / rDen col % 65536) + 1099034647163724372579265 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r847 col / rDen col % 65536) + 1222503279606594594661120 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r857 col / rDen col % 65536) + 1106260335340980566147065 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r867 col / rDen col % 65536) + 1113465887085307345426696 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r877 col / rDen col % 65536) + 1236729500284227014489386 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r887 col / rDen col % 65536) + 1227092559783560490934660 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r897 col / rDen col % 65536) + 1202683456927401351249379 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r907 col / rDen col % 65536) + 1217153748921026958537268 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r917 col / rDen col % 65536) + 1173980094891962359074940 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r927 col / rDen col % 65536) + 1342696050153055750284076 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r937 col / rDen col % 65536) + 1473097651055026886159056 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r947 col / rDen col % 65536) + 1221058612630504923373011 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r957 col / rDen col % 65536) + 1186519048585872411976276 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r967 col / rDen col % 65536) + 1275004056313879481279208 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r977 col / rDen col % 65536) + 1241015019685444981805790 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178375762368961927519575593 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_670 (col : Nat) : specialized670 col = jrNat 670 col := by
  rfl

def alphaSpecial670 (b : Nat) : Nat :=
  sumNat (fun j => (specialized670 (20*b+j) - if 670 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_670 (b : Nat) : alphaPart 670 b = alphaSpecial670 b := by
  unfold alphaPart alphaSpecial670
  simp only [specialized_correct_670]

theorem alpha_part_670_0 : alphaPart 670 0 = 4878624103029178422559137 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_1 : alphaPart 670 1 = 7336085851941462516636392 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_2 : alphaPart 670 2 = 4487719658642448846191074 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_3 : alphaPart 670 3 = 3901409767850714116210354 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_4 : alphaPart 670 4 = 4192787639468732568749070 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_5 : alphaPart 670 5 = 5838592442606111131604896 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_6 : alphaPart 670 6 = 6605585648843510727851251 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_7 : alphaPart 670 7 = 5725837441393999797254465 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_8 : alphaPart 670 8 = 3775958663611154954693133 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_9 : alphaPart 670 9 = 6247070325261716403200401 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_10 : alphaPart 670 10 = 6195486197938277201077503 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_11 : alphaPart 670 11 = 4585086606484552118705408 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_12 : alphaPart 670 12 = 5691126332038164492968683 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_13 : alphaPart 670 13 = 8088407922031773158160684 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_14 : alphaPart 670 14 = 4756252330416163066235664 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_15 : alphaPart 670 15 = 4774572832975688432518545 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_16 : alphaPart 670 16 = 5748527638752426886155234 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_17 : alphaPart 670 17 = 4388602791556794291410903 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_18 : alphaPart 670 18 = 5200244859626479457953244 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_19 : alphaPart 670 19 = 5454640539529742901142658 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_20 : alphaPart 670 20 = 4275195102875818925598979 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_21 : alphaPart 670 21 = 5200914128485793154548753 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_22 : alphaPart 670 22 = 5363832184656499810783971 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_23 : alphaPart 670 23 = 6655018030031949461088755 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_24 : alphaPart 670 24 = 4951378006526383810115729 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_25 : alphaPart 670 25 = 4427305168764917814942398 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_26 : alphaPart 670 26 = 6951795174713779285264067 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_27 : alphaPart 670 27 = 6480052347197209566301414 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_28 : alphaPart 670 28 = 4293801506242970296165721 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_29 : alphaPart 670 29 = 4288080768534686736171357 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_30 : alphaPart 670 30 = 6114845760864140178755568 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_31 : alphaPart 670 31 = 6235882690610459880111628 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_32 : alphaPart 670 32 = 5917939268186406364435101 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_33 : alphaPart 670 33 = 5090993283956068710319915 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_34 : alphaPart 670 34 = 4923632835572583826546510 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_35 : alphaPart 670 35 = 5292140792497481124648552 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_36 : alphaPart 670 36 = 6117050209427634845371616 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_37 : alphaPart 670 37 = 6723779683697046989362924 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_38 : alphaPart 670 38 = 5643126978409510227029322 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_39 : alphaPart 670 39 = 5243265616836777188302911 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_40 : alphaPart 670 40 = 4439803544035322126285439 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_41 : alphaPart 670 41 = 5685860092921024302573443 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_42 : alphaPart 670 42 = 5289241621582588217212029 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_43 : alphaPart 670 43 = 4774330661395252968436085 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_44 : alphaPart 670 44 = 4201431783941714737761623 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_45 : alphaPart 670 45 = 5276010447657803713691009 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_46 : alphaPart 670 46 = 5862869747924812710400127 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_47 : alphaPart 670 47 = 5316285351263779104242878 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_48 : alphaPart 670 48 = 6235224463326575784731224 := by
  rw [alpha_special_eq_670]
  decide +kernel
theorem alpha_part_670_49 : alphaPart 670 49 = 4665475355709421939567397 := by
  rw [alpha_special_eq_670]
  decide +kernel

def alphaValues670 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4878624103029178422559137 else (if b < 2 then 7336085851941462516636392 else 4487719658642448846191074)) else (if b < 4 then 3901409767850714116210354 else (if b < 5 then 4192787639468732568749070 else 5838592442606111131604896))) else (if b < 9 then (if b < 7 then 6605585648843510727851251 else (if b < 8 then 5725837441393999797254465 else 3775958663611154954693133)) else (if b < 10 then 6247070325261716403200401 else (if b < 11 then 6195486197938277201077503 else 4585086606484552118705408)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5691126332038164492968683 else (if b < 14 then 8088407922031773158160684 else 4756252330416163066235664)) else (if b < 16 then 4774572832975688432518545 else (if b < 17 then 5748527638752426886155234 else 4388602791556794291410903))) else (if b < 21 then (if b < 19 then 5200244859626479457953244 else (if b < 20 then 5454640539529742901142658 else 4275195102875818925598979)) else (if b < 23 then (if b < 22 then 5200914128485793154548753 else 5363832184656499810783971) else (if b < 24 then 6655018030031949461088755 else 4951378006526383810115729))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4427305168764917814942398 else (if b < 27 then 6951795174713779285264067 else 6480052347197209566301414)) else (if b < 29 then 4293801506242970296165721 else (if b < 30 then 4288080768534686736171357 else 6114845760864140178755568))) else (if b < 34 then (if b < 32 then 6235882690610459880111628 else (if b < 33 then 5917939268186406364435101 else 5090993283956068710319915)) else (if b < 35 then 4923632835572583826546510 else (if b < 36 then 5292140792497481124648552 else 6117050209427634845371616)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6723779683697046989362924 else (if b < 39 then 5643126978409510227029322 else 5243265616836777188302911)) else (if b < 41 then 4439803544035322126285439 else (if b < 42 then 5685860092921024302573443 else 5289241621582588217212029))) else (if b < 46 then (if b < 44 then 4774330661395252968436085 else (if b < 45 then 4201431783941714737761623 else 5276010447657803713691009)) else (if b < 48 then (if b < 47 then 5862869747924812710400127 else 5316285351263779104242878) else (if b < 49 then 6235224463326575784731224 else 4665475355709421939567397))))))

theorem alpha_row_670 : alphaRow 670 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 670 380000000000000000000000000 alphaValues670
  · intro b
    fin_cases b
    · exact alpha_part_670_0
    · exact alpha_part_670_1
    · exact alpha_part_670_2
    · exact alpha_part_670_3
    · exact alpha_part_670_4
    · exact alpha_part_670_5
    · exact alpha_part_670_6
    · exact alpha_part_670_7
    · exact alpha_part_670_8
    · exact alpha_part_670_9
    · exact alpha_part_670_10
    · exact alpha_part_670_11
    · exact alpha_part_670_12
    · exact alpha_part_670_13
    · exact alpha_part_670_14
    · exact alpha_part_670_15
    · exact alpha_part_670_16
    · exact alpha_part_670_17
    · exact alpha_part_670_18
    · exact alpha_part_670_19
    · exact alpha_part_670_20
    · exact alpha_part_670_21
    · exact alpha_part_670_22
    · exact alpha_part_670_23
    · exact alpha_part_670_24
    · exact alpha_part_670_25
    · exact alpha_part_670_26
    · exact alpha_part_670_27
    · exact alpha_part_670_28
    · exact alpha_part_670_29
    · exact alpha_part_670_30
    · exact alpha_part_670_31
    · exact alpha_part_670_32
    · exact alpha_part_670_33
    · exact alpha_part_670_34
    · exact alpha_part_670_35
    · exact alpha_part_670_36
    · exact alpha_part_670_37
    · exact alpha_part_670_38
    · exact alpha_part_670_39
    · exact alpha_part_670_40
    · exact alpha_part_670_41
    · exact alpha_part_670_42
    · exact alpha_part_670_43
    · exact alpha_part_670_44
    · exact alpha_part_670_45
    · exact alpha_part_670_46
    · exact alpha_part_670_47
    · exact alpha_part_670_48
    · exact alpha_part_670_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
