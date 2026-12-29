module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized606 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178778415240405100086322634 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_606 (col : Nat) : specialized606 col = jrNat 606 col := by
  rfl

def alphaSpecial606 (b : Nat) : Nat :=
  sumNat (fun j => (specialized606 (20*b+j) - if 606 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_606 (b : Nat) : alphaPart 606 b = alphaSpecial606 b := by
  unfold alphaPart alphaSpecial606
  simp only [specialized_correct_606]

theorem alpha_part_606_0 : alphaPart 606 0 = 4860527760394181025831187 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_1 : alphaPart 606 1 = 6693574264178333386846932 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_2 : alphaPart 606 2 = 5373757676855967094316123 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_3 : alphaPart 606 3 = 5658629596958059294040357 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_4 : alphaPart 606 4 = 4018660948011789114514195 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_5 : alphaPart 606 5 = 6467848653052405559670284 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_6 : alphaPart 606 6 = 3868350718201049322613061 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_7 : alphaPart 606 7 = 6277946681812769365683415 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_8 : alphaPart 606 8 = 4334407320786868535379800 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_9 : alphaPart 606 9 = 5612204444928912477125385 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_10 : alphaPart 606 10 = 6083015138729282536554228 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_11 : alphaPart 606 11 = 4451416428822052093272705 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_12 : alphaPart 606 12 = 5275260465107801099155275 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_13 : alphaPart 606 13 = 6237838116298265227993404 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_14 : alphaPart 606 14 = 4613271670144209595127975 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_15 : alphaPart 606 15 = 5391886653992814374668406 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_16 : alphaPart 606 16 = 6282438819835894886659026 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_17 : alphaPart 606 17 = 6154821712320444865083238 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_18 : alphaPart 606 18 = 4519255254432242166453654 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_19 : alphaPart 606 19 = 5800243818871535421523115 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_20 : alphaPart 606 20 = 6276881746923053314443402 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_21 : alphaPart 606 21 = 4306317747788085210603726 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_22 : alphaPart 606 22 = 4866735049007712803568486 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_23 : alphaPart 606 23 = 5440476788988712377438686 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_24 : alphaPart 606 24 = 5482457927961940722380599 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_25 : alphaPart 606 25 = 7662585766776712284393171 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_26 : alphaPart 606 26 = 3523068396103207644760943 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_27 : alphaPart 606 27 = 5243357661780857383562559 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_28 : alphaPart 606 28 = 3843070147192703637951901 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_29 : alphaPart 606 29 = 5874983387929771776591914 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_30 : alphaPart 606 30 = 5953235689293532051395532 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_31 : alphaPart 606 31 = 5954037747580560302194339 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_32 : alphaPart 606 32 = 5932477242938683243112230 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_33 : alphaPart 606 33 = 4979670855490666445697523 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_34 : alphaPart 606 34 = 5497876946385378418218834 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_35 : alphaPart 606 35 = 6029659115696924316783814 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_36 : alphaPart 606 36 = 5931191891561326375952139 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_37 : alphaPart 606 37 = 6234845119688993197899372 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_38 : alphaPart 606 38 = 4193385927556138941356369 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_39 : alphaPart 606 39 = 4354400625171144818349396 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_40 : alphaPart 606 40 = 4693122734779074655173458 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_41 : alphaPart 606 41 = 3751915844690840254294433 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_42 : alphaPart 606 42 = 5076558424266507368152407 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_43 : alphaPart 606 43 = 5475519826467584113366090 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_44 : alphaPart 606 44 = 6428030150160978044990070 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_45 : alphaPart 606 45 = 5648082299075444114713639 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_46 : alphaPart 606 46 = 5751816730934632763329591 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_47 : alphaPart 606 47 = 5660127769012702815914264 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_48 : alphaPart 606 48 = 4418931327767105119265073 := by
  rw [alpha_special_eq_606]
  decide +kernel
theorem alpha_part_606_49 : alphaPart 606 49 = 6675521086399865652874377 := by
  rw [alpha_special_eq_606]
  decide +kernel

def alphaValues606 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4860527760394181025831187 else (if b < 2 then 6693574264178333386846932 else 5373757676855967094316123)) else (if b < 4 then 5658629596958059294040357 else (if b < 5 then 4018660948011789114514195 else 6467848653052405559670284))) else (if b < 9 then (if b < 7 then 3868350718201049322613061 else (if b < 8 then 6277946681812769365683415 else 4334407320786868535379800)) else (if b < 10 then 5612204444928912477125385 else (if b < 11 then 6083015138729282536554228 else 4451416428822052093272705)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5275260465107801099155275 else (if b < 14 then 6237838116298265227993404 else 4613271670144209595127975)) else (if b < 16 then 5391886653992814374668406 else (if b < 17 then 6282438819835894886659026 else 6154821712320444865083238))) else (if b < 21 then (if b < 19 then 4519255254432242166453654 else (if b < 20 then 5800243818871535421523115 else 6276881746923053314443402)) else (if b < 23 then (if b < 22 then 4306317747788085210603726 else 4866735049007712803568486) else (if b < 24 then 5440476788988712377438686 else 5482457927961940722380599))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7662585766776712284393171 else (if b < 27 then 3523068396103207644760943 else 5243357661780857383562559)) else (if b < 29 then 3843070147192703637951901 else (if b < 30 then 5874983387929771776591914 else 5953235689293532051395532))) else (if b < 34 then (if b < 32 then 5954037747580560302194339 else (if b < 33 then 5932477242938683243112230 else 4979670855490666445697523)) else (if b < 35 then 5497876946385378418218834 else (if b < 36 then 6029659115696924316783814 else 5931191891561326375952139)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6234845119688993197899372 else (if b < 39 then 4193385927556138941356369 else 4354400625171144818349396)) else (if b < 41 then 4693122734779074655173458 else (if b < 42 then 3751915844690840254294433 else 5076558424266507368152407))) else (if b < 46 then (if b < 44 then 5475519826467584113366090 else (if b < 45 then 6428030150160978044990070 else 5648082299075444114713639)) else (if b < 48 then (if b < 47 then 5751816730934632763329591 else 5660127769012702815914264) else (if b < 49 then 4418931327767105119265073 else 6675521086399865652874377))))))

theorem alpha_row_606 : alphaRow 606 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 606 380000000000000000000000000 alphaValues606
  · intro b
    fin_cases b
    · exact alpha_part_606_0
    · exact alpha_part_606_1
    · exact alpha_part_606_2
    · exact alpha_part_606_3
    · exact alpha_part_606_4
    · exact alpha_part_606_5
    · exact alpha_part_606_6
    · exact alpha_part_606_7
    · exact alpha_part_606_8
    · exact alpha_part_606_9
    · exact alpha_part_606_10
    · exact alpha_part_606_11
    · exact alpha_part_606_12
    · exact alpha_part_606_13
    · exact alpha_part_606_14
    · exact alpha_part_606_15
    · exact alpha_part_606_16
    · exact alpha_part_606_17
    · exact alpha_part_606_18
    · exact alpha_part_606_19
    · exact alpha_part_606_20
    · exact alpha_part_606_21
    · exact alpha_part_606_22
    · exact alpha_part_606_23
    · exact alpha_part_606_24
    · exact alpha_part_606_25
    · exact alpha_part_606_26
    · exact alpha_part_606_27
    · exact alpha_part_606_28
    · exact alpha_part_606_29
    · exact alpha_part_606_30
    · exact alpha_part_606_31
    · exact alpha_part_606_32
    · exact alpha_part_606_33
    · exact alpha_part_606_34
    · exact alpha_part_606_35
    · exact alpha_part_606_36
    · exact alpha_part_606_37
    · exact alpha_part_606_38
    · exact alpha_part_606_39
    · exact alpha_part_606_40
    · exact alpha_part_606_41
    · exact alpha_part_606_42
    · exact alpha_part_606_43
    · exact alpha_part_606_44
    · exact alpha_part_606_45
    · exact alpha_part_606_46
    · exact alpha_part_606_47
    · exact alpha_part_606_48
    · exact alpha_part_606_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
