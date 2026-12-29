module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized646 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178063471293204117360480964 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_646 (col : Nat) : specialized646 col = jrNat 646 col := by
  rfl

def alphaSpecial646 (b : Nat) : Nat :=
  sumNat (fun j => (specialized646 (20*b+j) - if 646 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_646 (b : Nat) : alphaPart 646 b = alphaSpecial646 b := by
  unfold alphaPart alphaSpecial646
  simp only [specialized_correct_646]

theorem alpha_part_646_0 : alphaPart 646 0 = 5471217485219664908421948 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_1 : alphaPart 646 1 = 6503664031584471446735155 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_2 : alphaPart 646 2 = 5530947317065310324432638 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_3 : alphaPart 646 3 = 5100288757507843585833828 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_4 : alphaPart 646 4 = 6462949736769680605677248 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_5 : alphaPart 646 5 = 6181772705877341010269773 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_6 : alphaPart 646 6 = 6527917701591391428453095 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_7 : alphaPart 646 7 = 6898539072224280537481678 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_8 : alphaPart 646 8 = 5607246061874324323930235 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_9 : alphaPart 646 9 = 6790524085775961961857877 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_10 : alphaPart 646 10 = 5314395200308534578644548 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_11 : alphaPart 646 11 = 5110913421900802401991009 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_12 : alphaPart 646 12 = 6826597360415374415924204 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_13 : alphaPart 646 13 = 4675411173190471330821911 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_14 : alphaPart 646 14 = 3844198902445163447947128 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_15 : alphaPart 646 15 = 5681335892098122521140410 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_16 : alphaPart 646 16 = 5747074567773070916540403 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_17 : alphaPart 646 17 = 6471280199091730981695121 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_18 : alphaPart 646 18 = 5876314756824009490141396 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_19 : alphaPart 646 19 = 5470687751800793672578378 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_20 : alphaPart 646 20 = 6400467943420435227342459 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_21 : alphaPart 646 21 = 4739071878371574280336586 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_22 : alphaPart 646 22 = 7108556866825092841971019 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_23 : alphaPart 646 23 = 6295095787141015927345289 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_24 : alphaPart 646 24 = 4886324360599906184363530 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_25 : alphaPart 646 25 = 6935000735318641905387727 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_26 : alphaPart 646 26 = 6453511049712757433993696 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_27 : alphaPart 646 27 = 5974173249537480627204208 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_28 : alphaPart 646 28 = 6172600896787967693744918 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_29 : alphaPart 646 29 = 4615304868286680901012979 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_30 : alphaPart 646 30 = 7151967385914033642178493 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_31 : alphaPart 646 31 = 5710566927729043271029202 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_32 : alphaPart 646 32 = 4985437758784713139214521 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_33 : alphaPart 646 33 = 6556930737884725072353032 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_34 : alphaPart 646 34 = 4636099312435173148044965 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_35 : alphaPart 646 35 = 6703614548296551650303638 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_36 : alphaPart 646 36 = 5097464279683272202640345 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_37 : alphaPart 646 37 = 4480101203043698883114772 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_38 : alphaPart 646 38 = 7698465361587712791029017 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_39 : alphaPart 646 39 = 3901115874136778312965717 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_40 : alphaPart 646 40 = 5245538650435780095909527 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_41 : alphaPart 646 41 = 7792446625394007367833428 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_42 : alphaPart 646 42 = 5648552368770725012341317 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_43 : alphaPart 646 43 = 6085442545394405352470323 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_44 : alphaPart 646 44 = 6519715438957653746610262 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_45 : alphaPart 646 45 = 5073639378217363000504551 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_46 : alphaPart 646 46 = 4423706182406867257223920 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_47 : alphaPart 646 47 = 5612083213876222352519216 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_48 : alphaPart 646 48 = 4668547941246364861004541 := by
  rw [alpha_special_eq_646]
  decide +kernel
theorem alpha_part_646_49 : alphaPart 646 49 = 6954875942133528057166978 := by
  rw [alpha_special_eq_646]
  decide +kernel

def alphaValues646 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5471217485219664908421948 else (if b < 2 then 6503664031584471446735155 else 5530947317065310324432638)) else (if b < 4 then 5100288757507843585833828 else (if b < 5 then 6462949736769680605677248 else 6181772705877341010269773))) else (if b < 9 then (if b < 7 then 6527917701591391428453095 else (if b < 8 then 6898539072224280537481678 else 5607246061874324323930235)) else (if b < 10 then 6790524085775961961857877 else (if b < 11 then 5314395200308534578644548 else 5110913421900802401991009)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6826597360415374415924204 else (if b < 14 then 4675411173190471330821911 else 3844198902445163447947128)) else (if b < 16 then 5681335892098122521140410 else (if b < 17 then 5747074567773070916540403 else 6471280199091730981695121))) else (if b < 21 then (if b < 19 then 5876314756824009490141396 else (if b < 20 then 5470687751800793672578378 else 6400467943420435227342459)) else (if b < 23 then (if b < 22 then 4739071878371574280336586 else 7108556866825092841971019) else (if b < 24 then 6295095787141015927345289 else 4886324360599906184363530))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6935000735318641905387727 else (if b < 27 then 6453511049712757433993696 else 5974173249537480627204208)) else (if b < 29 then 6172600896787967693744918 else (if b < 30 then 4615304868286680901012979 else 7151967385914033642178493))) else (if b < 34 then (if b < 32 then 5710566927729043271029202 else (if b < 33 then 4985437758784713139214521 else 6556930737884725072353032)) else (if b < 35 then 4636099312435173148044965 else (if b < 36 then 6703614548296551650303638 else 5097464279683272202640345)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4480101203043698883114772 else (if b < 39 then 7698465361587712791029017 else 3901115874136778312965717)) else (if b < 41 then 5245538650435780095909527 else (if b < 42 then 7792446625394007367833428 else 5648552368770725012341317))) else (if b < 46 then (if b < 44 then 6085442545394405352470323 else (if b < 45 then 6519715438957653746610262 else 5073639378217363000504551)) else (if b < 48 then (if b < 47 then 4423706182406867257223920 else 5612083213876222352519216) else (if b < 49 then 4668547941246364861004541 else 6954875942133528057166978))))))

theorem alpha_row_646 : alphaRow 646 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 646 380000000000000000000000000 alphaValues646
  · intro b
    fin_cases b
    · exact alpha_part_646_0
    · exact alpha_part_646_1
    · exact alpha_part_646_2
    · exact alpha_part_646_3
    · exact alpha_part_646_4
    · exact alpha_part_646_5
    · exact alpha_part_646_6
    · exact alpha_part_646_7
    · exact alpha_part_646_8
    · exact alpha_part_646_9
    · exact alpha_part_646_10
    · exact alpha_part_646_11
    · exact alpha_part_646_12
    · exact alpha_part_646_13
    · exact alpha_part_646_14
    · exact alpha_part_646_15
    · exact alpha_part_646_16
    · exact alpha_part_646_17
    · exact alpha_part_646_18
    · exact alpha_part_646_19
    · exact alpha_part_646_20
    · exact alpha_part_646_21
    · exact alpha_part_646_22
    · exact alpha_part_646_23
    · exact alpha_part_646_24
    · exact alpha_part_646_25
    · exact alpha_part_646_26
    · exact alpha_part_646_27
    · exact alpha_part_646_28
    · exact alpha_part_646_29
    · exact alpha_part_646_30
    · exact alpha_part_646_31
    · exact alpha_part_646_32
    · exact alpha_part_646_33
    · exact alpha_part_646_34
    · exact alpha_part_646_35
    · exact alpha_part_646_36
    · exact alpha_part_646_37
    · exact alpha_part_646_38
    · exact alpha_part_646_39
    · exact alpha_part_646_40
    · exact alpha_part_646_41
    · exact alpha_part_646_42
    · exact alpha_part_646_43
    · exact alpha_part_646_44
    · exact alpha_part_646_45
    · exact alpha_part_646_46
    · exact alpha_part_646_47
    · exact alpha_part_646_48
    · exact alpha_part_646_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
