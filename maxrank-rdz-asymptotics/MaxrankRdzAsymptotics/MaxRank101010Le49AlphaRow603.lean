module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized603 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177535630302917331306813207 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_603 (col : Nat) : specialized603 col = jrNat 603 col := by
  rfl

def alphaSpecial603 (b : Nat) : Nat :=
  sumNat (fun j => (specialized603 (20*b+j) - if 603 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_603 (b : Nat) : alphaPart 603 b = alphaSpecial603 b := by
  unfold alphaPart alphaSpecial603
  simp only [specialized_correct_603]

theorem alpha_part_603_0 : alphaPart 603 0 = 7032230710073572061483686 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_1 : alphaPart 603 1 = 5397625776893838559321284 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_2 : alphaPart 603 2 = 9933192192802116792074858 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_3 : alphaPart 603 3 = 5604984672488193227656326 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_4 : alphaPart 603 4 = 4979496910844284284491675 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_5 : alphaPart 603 5 = 5240419598563375647329070 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_6 : alphaPart 603 6 = 5285072108017339925657924 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_7 : alphaPart 603 7 = 4990045177028627186319488 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_8 : alphaPart 603 8 = 6990753767863647637307658 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_9 : alphaPart 603 9 = 4822408701310094268281389 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_10 : alphaPart 603 10 = 7661655155055904336315141 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_11 : alphaPart 603 11 = 6812351483366035067554696 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_12 : alphaPart 603 12 = 7145987436792573891118487 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_13 : alphaPart 603 13 = 5792110888133641331556651 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_14 : alphaPart 603 14 = 7313235989710474828192399 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_15 : alphaPart 603 15 = 5813839658016297924161440 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_16 : alphaPart 603 16 = 7140615281874154327161372 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_17 : alphaPart 603 17 = 6905596534996950499908030 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_18 : alphaPart 603 18 = 7180902853975959032887153 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_19 : alphaPart 603 19 = 5855425004178765957990503 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_20 : alphaPart 603 20 = 6263211787669161894102452 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_21 : alphaPart 603 21 = 6314931818228621314819160 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_22 : alphaPart 603 22 = 6360827503588726711082218 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_23 : alphaPart 603 23 = 5719814499908288190530033 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_24 : alphaPart 603 24 = 4589174253630508982931031 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_25 : alphaPart 603 25 = 4563031207934829071498885 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_26 : alphaPart 603 26 = 7622531548252457302380502 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_27 : alphaPart 603 27 = 5987643724385209990875926 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_28 : alphaPart 603 28 = 6692245908421220184533670 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_29 : alphaPart 603 29 = 5451365659517248426023323 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_30 : alphaPart 603 30 = 6757910480716936470943150 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_31 : alphaPart 603 31 = 5005243370594214125971280 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_32 : alphaPart 603 32 = 4852433928540127613669712 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_33 : alphaPart 603 33 = 7110793870761759540022729 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_34 : alphaPart 603 34 = 6008884747415288850285699 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_35 : alphaPart 603 35 = 7529495384741229137274607 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_36 : alphaPart 603 36 = 5078229624644413345004207 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_37 : alphaPart 603 37 = 7096009800960452973628233 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_38 : alphaPart 603 38 = 5332419325327810466248536 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_39 : alphaPart 603 39 = 8182721082950560126040699 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_40 : alphaPart 603 40 = 4773158840361047318016738 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_41 : alphaPart 603 41 = 8164577981072511223438193 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_42 : alphaPart 603 42 = 5341063223200256669266273 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_43 : alphaPart 603 43 = 6816095433364163803764753 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_44 : alphaPart 603 44 = 9634723788384713321070579 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_45 : alphaPart 603 45 = 5577689654008210853191171 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_46 : alphaPart 603 46 = 6116865732834066952176915 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_47 : alphaPart 603 47 = 6164256873149836950426820 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_48 : alphaPart 603 48 = 6153380391820112235826468 := by
  rw [alpha_special_eq_603]
  decide +kernel
theorem alpha_part_603_49 : alphaPart 603 49 = 7754367856583952944013658 := by
  rw [alpha_special_eq_603]
  decide +kernel

def alphaValues603 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7032230710073572061483686 else (if b < 2 then 5397625776893838559321284 else 9933192192802116792074858)) else (if b < 4 then 5604984672488193227656326 else (if b < 5 then 4979496910844284284491675 else 5240419598563375647329070))) else (if b < 9 then (if b < 7 then 5285072108017339925657924 else (if b < 8 then 4990045177028627186319488 else 6990753767863647637307658)) else (if b < 10 then 4822408701310094268281389 else (if b < 11 then 7661655155055904336315141 else 6812351483366035067554696)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7145987436792573891118487 else (if b < 14 then 5792110888133641331556651 else 7313235989710474828192399)) else (if b < 16 then 5813839658016297924161440 else (if b < 17 then 7140615281874154327161372 else 6905596534996950499908030))) else (if b < 21 then (if b < 19 then 7180902853975959032887153 else (if b < 20 then 5855425004178765957990503 else 6263211787669161894102452)) else (if b < 23 then (if b < 22 then 6314931818228621314819160 else 6360827503588726711082218) else (if b < 24 then 5719814499908288190530033 else 4589174253630508982931031))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4563031207934829071498885 else (if b < 27 then 7622531548252457302380502 else 5987643724385209990875926)) else (if b < 29 then 6692245908421220184533670 else (if b < 30 then 5451365659517248426023323 else 6757910480716936470943150))) else (if b < 34 then (if b < 32 then 5005243370594214125971280 else (if b < 33 then 4852433928540127613669712 else 7110793870761759540022729)) else (if b < 35 then 6008884747415288850285699 else (if b < 36 then 7529495384741229137274607 else 5078229624644413345004207)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7096009800960452973628233 else (if b < 39 then 5332419325327810466248536 else 8182721082950560126040699)) else (if b < 41 then 4773158840361047318016738 else (if b < 42 then 8164577981072511223438193 else 5341063223200256669266273))) else (if b < 46 then (if b < 44 then 6816095433364163803764753 else (if b < 45 then 9634723788384713321070579 else 5577689654008210853191171)) else (if b < 48 then (if b < 47 then 6116865732834066952176915 else 6164256873149836950426820) else (if b < 49 then 6153380391820112235826468 else 7754367856583952944013658))))))

theorem alpha_row_603 : alphaRow 603 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 603 380000000000000000000000000 alphaValues603
  · intro b
    fin_cases b
    · exact alpha_part_603_0
    · exact alpha_part_603_1
    · exact alpha_part_603_2
    · exact alpha_part_603_3
    · exact alpha_part_603_4
    · exact alpha_part_603_5
    · exact alpha_part_603_6
    · exact alpha_part_603_7
    · exact alpha_part_603_8
    · exact alpha_part_603_9
    · exact alpha_part_603_10
    · exact alpha_part_603_11
    · exact alpha_part_603_12
    · exact alpha_part_603_13
    · exact alpha_part_603_14
    · exact alpha_part_603_15
    · exact alpha_part_603_16
    · exact alpha_part_603_17
    · exact alpha_part_603_18
    · exact alpha_part_603_19
    · exact alpha_part_603_20
    · exact alpha_part_603_21
    · exact alpha_part_603_22
    · exact alpha_part_603_23
    · exact alpha_part_603_24
    · exact alpha_part_603_25
    · exact alpha_part_603_26
    · exact alpha_part_603_27
    · exact alpha_part_603_28
    · exact alpha_part_603_29
    · exact alpha_part_603_30
    · exact alpha_part_603_31
    · exact alpha_part_603_32
    · exact alpha_part_603_33
    · exact alpha_part_603_34
    · exact alpha_part_603_35
    · exact alpha_part_603_36
    · exact alpha_part_603_37
    · exact alpha_part_603_38
    · exact alpha_part_603_39
    · exact alpha_part_603_40
    · exact alpha_part_603_41
    · exact alpha_part_603_42
    · exact alpha_part_603_43
    · exact alpha_part_603_44
    · exact alpha_part_603_45
    · exact alpha_part_603_46
    · exact alpha_part_603_47
    · exact alpha_part_603_48
    · exact alpha_part_603_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
