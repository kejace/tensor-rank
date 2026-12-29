module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized206 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176356249620281083902482442 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_206 (col : Nat) : specialized206 col = jrNat 206 col := by
  rfl

def alphaSpecial206 (b : Nat) : Nat :=
  sumNat (fun j => (specialized206 (20*b+j) - if 206 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_206 (b : Nat) : alphaPart 206 b = alphaSpecial206 b := by
  unfold alphaPart alphaSpecial206
  simp only [specialized_correct_206]

theorem alpha_part_206_0 : alphaPart 206 0 = 5113758750492567012225913 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_1 : alphaPart 206 1 = 4839463128278715085600410 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_2 : alphaPart 206 2 = 5537215176533455537047577 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_3 : alphaPart 206 3 = 5807298196634987642166295 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_4 : alphaPart 206 4 = 8404457808244772833731687 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_5 : alphaPart 206 5 = 5035354625445766180182542 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_6 : alphaPart 206 6 = 4348587273353919819329678 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_7 : alphaPart 206 7 = 4665086514890352810611284 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_8 : alphaPart 206 8 = 5070651488945330732736117 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_9 : alphaPart 206 9 = 5852617279215007948546409 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_10 : alphaPart 206 10 = 5117537050005226055087562 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_11 : alphaPart 206 11 = 3505997051629935157612593 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_12 : alphaPart 206 12 = 5134023260422112210676609 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_13 : alphaPart 206 13 = 4493074353532565366573676 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_14 : alphaPart 206 14 = 6455404351953061675459571 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_15 : alphaPart 206 15 = 4934492836566069294398734 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_16 : alphaPart 206 16 = 5882126235814211172055874 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_17 : alphaPart 206 17 = 4196510174865734259826021 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_18 : alphaPart 206 18 = 6671164536810983097708466 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_19 : alphaPart 206 19 = 4535928719973298271872694 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_20 : alphaPart 206 20 = 5565029914136254720943192 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_21 : alphaPart 206 21 = 5389754713927191145937934 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_22 : alphaPart 206 22 = 4924155664467538717959166 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_23 : alphaPart 206 23 = 6542250500639759908482979 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_24 : alphaPart 206 24 = 6123209601060924804706233 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_25 : alphaPart 206 25 = 4780739466482727122064764 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_26 : alphaPart 206 26 = 5123372322569441535958657 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_27 : alphaPart 206 27 = 4434461005893668319375191 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_28 : alphaPart 206 28 = 5395761420553640378541853 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_29 : alphaPart 206 29 = 5816306895050918282171789 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_30 : alphaPart 206 30 = 4483838924116933768847599 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_31 : alphaPart 206 31 = 5687775608883619615528869 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_32 : alphaPart 206 32 = 4908558748804043875222232 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_33 : alphaPart 206 33 = 6303934552253058154957400 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_34 : alphaPart 206 34 = 4664591156841449480807951 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_35 : alphaPart 206 35 = 5477966345221374849564471 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_36 : alphaPart 206 36 = 4184710803103833525721499 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_37 : alphaPart 206 37 = 4718980725935117982159981 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_38 : alphaPart 206 38 = 5267740726593907807189558 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_39 : alphaPart 206 39 = 5504258119313763452792283 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_40 : alphaPart 206 40 = 4699228516123567884293708 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_41 : alphaPart 206 41 = 5060328464344154271859650 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_42 : alphaPart 206 42 = 6224762680372743179185885 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_43 : alphaPart 206 43 = 5752822886125516134195877 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_44 : alphaPart 206 44 = 6598885400982219324201821 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_45 : alphaPart 206 45 = 4365233454128654207077418 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_46 : alphaPart 206 46 = 4263594761051105631682783 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_47 : alphaPart 206 47 = 5085203207775316847254489 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_48 : alphaPart 206 48 = 5004613748941599172496362 := by
  rw [alpha_special_eq_206]
  decide +kernel
theorem alpha_part_206_49 : alphaPart 206 49 = 6522180897475826527164929 := by
  rw [alpha_special_eq_206]
  decide +kernel

def alphaValues206 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5113758750492567012225913 else (if b < 2 then 4839463128278715085600410 else 5537215176533455537047577)) else (if b < 4 then 5807298196634987642166295 else (if b < 5 then 8404457808244772833731687 else 5035354625445766180182542))) else (if b < 9 then (if b < 7 then 4348587273353919819329678 else (if b < 8 then 4665086514890352810611284 else 5070651488945330732736117)) else (if b < 10 then 5852617279215007948546409 else (if b < 11 then 5117537050005226055087562 else 3505997051629935157612593)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5134023260422112210676609 else (if b < 14 then 4493074353532565366573676 else 6455404351953061675459571)) else (if b < 16 then 4934492836566069294398734 else (if b < 17 then 5882126235814211172055874 else 4196510174865734259826021))) else (if b < 21 then (if b < 19 then 6671164536810983097708466 else (if b < 20 then 4535928719973298271872694 else 5565029914136254720943192)) else (if b < 23 then (if b < 22 then 5389754713927191145937934 else 4924155664467538717959166) else (if b < 24 then 6542250500639759908482979 else 6123209601060924804706233))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4780739466482727122064764 else (if b < 27 then 5123372322569441535958657 else 4434461005893668319375191)) else (if b < 29 then 5395761420553640378541853 else (if b < 30 then 5816306895050918282171789 else 4483838924116933768847599))) else (if b < 34 then (if b < 32 then 5687775608883619615528869 else (if b < 33 then 4908558748804043875222232 else 6303934552253058154957400)) else (if b < 35 then 4664591156841449480807951 else (if b < 36 then 5477966345221374849564471 else 4184710803103833525721499)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4718980725935117982159981 else (if b < 39 then 5267740726593907807189558 else 5504258119313763452792283)) else (if b < 41 then 4699228516123567884293708 else (if b < 42 then 5060328464344154271859650 else 6224762680372743179185885))) else (if b < 46 then (if b < 44 then 5752822886125516134195877 else (if b < 45 then 6598885400982219324201821 else 4365233454128654207077418)) else (if b < 48 then (if b < 47 then 4263594761051105631682783 else 5085203207775316847254489) else (if b < 49 then 5004613748941599172496362 else 6522180897475826527164929))))))

theorem alpha_row_206 : alphaRow 206 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 206 380000000000000000000000000 alphaValues206
  · intro b
    fin_cases b
    · exact alpha_part_206_0
    · exact alpha_part_206_1
    · exact alpha_part_206_2
    · exact alpha_part_206_3
    · exact alpha_part_206_4
    · exact alpha_part_206_5
    · exact alpha_part_206_6
    · exact alpha_part_206_7
    · exact alpha_part_206_8
    · exact alpha_part_206_9
    · exact alpha_part_206_10
    · exact alpha_part_206_11
    · exact alpha_part_206_12
    · exact alpha_part_206_13
    · exact alpha_part_206_14
    · exact alpha_part_206_15
    · exact alpha_part_206_16
    · exact alpha_part_206_17
    · exact alpha_part_206_18
    · exact alpha_part_206_19
    · exact alpha_part_206_20
    · exact alpha_part_206_21
    · exact alpha_part_206_22
    · exact alpha_part_206_23
    · exact alpha_part_206_24
    · exact alpha_part_206_25
    · exact alpha_part_206_26
    · exact alpha_part_206_27
    · exact alpha_part_206_28
    · exact alpha_part_206_29
    · exact alpha_part_206_30
    · exact alpha_part_206_31
    · exact alpha_part_206_32
    · exact alpha_part_206_33
    · exact alpha_part_206_34
    · exact alpha_part_206_35
    · exact alpha_part_206_36
    · exact alpha_part_206_37
    · exact alpha_part_206_38
    · exact alpha_part_206_39
    · exact alpha_part_206_40
    · exact alpha_part_206_41
    · exact alpha_part_206_42
    · exact alpha_part_206_43
    · exact alpha_part_206_44
    · exact alpha_part_206_45
    · exact alpha_part_206_46
    · exact alpha_part_206_47
    · exact alpha_part_206_48
    · exact alpha_part_206_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
