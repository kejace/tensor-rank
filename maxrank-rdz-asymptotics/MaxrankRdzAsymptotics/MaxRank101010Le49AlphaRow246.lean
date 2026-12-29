module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized246 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178129137640686848232679529 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_246 (col : Nat) : specialized246 col = jrNat 246 col := by
  rfl

def alphaSpecial246 (b : Nat) : Nat :=
  sumNat (fun j => (specialized246 (20*b+j) - if 246 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_246 (b : Nat) : alphaPart 246 b = alphaSpecial246 b := by
  unfold alphaPart alphaSpecial246
  simp only [specialized_correct_246]

theorem alpha_part_246_0 : alphaPart 246 0 = 5693620545848628218001709 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_1 : alphaPart 246 1 = 5412330644121353806645578 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_2 : alphaPart 246 2 = 5839054601930805502295188 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_3 : alphaPart 246 3 = 5954250712459241674230081 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_4 : alphaPart 246 4 = 4910295611064937860277894 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_5 : alphaPart 246 5 = 5698822810954632777617034 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_6 : alphaPart 246 6 = 4324636501293698696828576 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_7 : alphaPart 246 7 = 4302685947146072641290132 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_8 : alphaPart 246 8 = 5930786668870527672012007 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_9 : alphaPart 246 9 = 5865161665065949454094523 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_10 : alphaPart 246 10 = 5954836754336292577528232 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_11 : alphaPart 246 11 = 3524618017577743185460606 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_12 : alphaPart 246 12 = 3827313943343417514694968 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_13 : alphaPart 246 13 = 5521587634347884813891174 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_14 : alphaPart 246 14 = 5064489297096153350763468 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_15 : alphaPart 246 15 = 5503594369295628642262961 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_16 : alphaPart 246 16 = 5515152204135973483337605 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_17 : alphaPart 246 17 = 5540979426939687232852694 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_18 : alphaPart 246 18 = 4376932266903416289748467 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_19 : alphaPart 246 19 = 5198129285962111328987254 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_20 : alphaPart 246 20 = 4730346494625715546923756 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_21 : alphaPart 246 21 = 5049742950233886277455776 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_22 : alphaPart 246 22 = 5615623927768956044088775 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_23 : alphaPart 246 23 = 5914562378459251412538284 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_24 : alphaPart 246 24 = 4878918573281681966926644 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_25 : alphaPart 246 25 = 5754208379698629725790435 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_26 : alphaPart 246 26 = 5601380958515323770065072 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_27 : alphaPart 246 27 = 6101193083506557767053018 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_28 : alphaPart 246 28 = 5926134445301032647148075 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_29 : alphaPart 246 29 = 4825327774012951175033197 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_30 : alphaPart 246 30 = 5823850989194937044082539 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_31 : alphaPart 246 31 = 6574508200153434249135060 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_32 : alphaPart 246 32 = 4203614006503053765963949 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_33 : alphaPart 246 33 = 4653755384940026724838083 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_34 : alphaPart 246 34 = 6778966685072426316188516 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_35 : alphaPart 246 35 = 5413734439834820649535813 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_36 : alphaPart 246 36 = 6913166853562758279983020 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_37 : alphaPart 246 37 = 5110046483895449872877663 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_38 : alphaPart 246 38 = 5581157088946092301003926 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_39 : alphaPart 246 39 = 5538089068634655904078688 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_40 : alphaPart 246 40 = 4151184498405500355108861 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_41 : alphaPart 246 41 = 6157126471877709810158650 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_42 : alphaPart 246 42 = 4802171893928677553754795 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_43 : alphaPart 246 43 = 4867162145769092576240666 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_44 : alphaPart 246 44 = 6606802147383774629420983 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_45 : alphaPart 246 45 = 4342190969429299925344912 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_46 : alphaPart 246 46 = 5321426987606499350548742 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_47 : alphaPart 246 47 = 6927796412890715956248611 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_48 : alphaPart 246 48 = 6275111955610809707131453 := by
  rw [alpha_special_eq_246]
  decide +kernel
theorem alpha_part_246_49 : alphaPart 246 49 = 4798533413331611367382887 := by
  rw [alpha_special_eq_246]
  decide +kernel

def alphaValues246 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5693620545848628218001709 else (if b < 2 then 5412330644121353806645578 else 5839054601930805502295188)) else (if b < 4 then 5954250712459241674230081 else (if b < 5 then 4910295611064937860277894 else 5698822810954632777617034))) else (if b < 9 then (if b < 7 then 4324636501293698696828576 else (if b < 8 then 4302685947146072641290132 else 5930786668870527672012007)) else (if b < 10 then 5865161665065949454094523 else (if b < 11 then 5954836754336292577528232 else 3524618017577743185460606)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3827313943343417514694968 else (if b < 14 then 5521587634347884813891174 else 5064489297096153350763468)) else (if b < 16 then 5503594369295628642262961 else (if b < 17 then 5515152204135973483337605 else 5540979426939687232852694))) else (if b < 21 then (if b < 19 then 4376932266903416289748467 else (if b < 20 then 5198129285962111328987254 else 4730346494625715546923756)) else (if b < 23 then (if b < 22 then 5049742950233886277455776 else 5615623927768956044088775) else (if b < 24 then 5914562378459251412538284 else 4878918573281681966926644))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5754208379698629725790435 else (if b < 27 then 5601380958515323770065072 else 6101193083506557767053018)) else (if b < 29 then 5926134445301032647148075 else (if b < 30 then 4825327774012951175033197 else 5823850989194937044082539))) else (if b < 34 then (if b < 32 then 6574508200153434249135060 else (if b < 33 then 4203614006503053765963949 else 4653755384940026724838083)) else (if b < 35 then 6778966685072426316188516 else (if b < 36 then 5413734439834820649535813 else 6913166853562758279983020)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5110046483895449872877663 else (if b < 39 then 5581157088946092301003926 else 5538089068634655904078688)) else (if b < 41 then 4151184498405500355108861 else (if b < 42 then 6157126471877709810158650 else 4802171893928677553754795))) else (if b < 46 then (if b < 44 then 4867162145769092576240666 else (if b < 45 then 6606802147383774629420983 else 4342190969429299925344912)) else (if b < 48 then (if b < 47 then 5321426987606499350548742 else 6927796412890715956248611) else (if b < 49 then 6275111955610809707131453 else 4798533413331611367382887))))))

theorem alpha_row_246 : alphaRow 246 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 246 380000000000000000000000000 alphaValues246
  · intro b
    fin_cases b
    · exact alpha_part_246_0
    · exact alpha_part_246_1
    · exact alpha_part_246_2
    · exact alpha_part_246_3
    · exact alpha_part_246_4
    · exact alpha_part_246_5
    · exact alpha_part_246_6
    · exact alpha_part_246_7
    · exact alpha_part_246_8
    · exact alpha_part_246_9
    · exact alpha_part_246_10
    · exact alpha_part_246_11
    · exact alpha_part_246_12
    · exact alpha_part_246_13
    · exact alpha_part_246_14
    · exact alpha_part_246_15
    · exact alpha_part_246_16
    · exact alpha_part_246_17
    · exact alpha_part_246_18
    · exact alpha_part_246_19
    · exact alpha_part_246_20
    · exact alpha_part_246_21
    · exact alpha_part_246_22
    · exact alpha_part_246_23
    · exact alpha_part_246_24
    · exact alpha_part_246_25
    · exact alpha_part_246_26
    · exact alpha_part_246_27
    · exact alpha_part_246_28
    · exact alpha_part_246_29
    · exact alpha_part_246_30
    · exact alpha_part_246_31
    · exact alpha_part_246_32
    · exact alpha_part_246_33
    · exact alpha_part_246_34
    · exact alpha_part_246_35
    · exact alpha_part_246_36
    · exact alpha_part_246_37
    · exact alpha_part_246_38
    · exact alpha_part_246_39
    · exact alpha_part_246_40
    · exact alpha_part_246_41
    · exact alpha_part_246_42
    · exact alpha_part_246_43
    · exact alpha_part_246_44
    · exact alpha_part_246_45
    · exact alpha_part_246_46
    · exact alpha_part_246_47
    · exact alpha_part_246_48
    · exact alpha_part_246_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
