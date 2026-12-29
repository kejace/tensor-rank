module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized602 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178974732013040418541443721 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_602 (col : Nat) : specialized602 col = jrNat 602 col := by
  rfl

def alphaSpecial602 (b : Nat) : Nat :=
  sumNat (fun j => (specialized602 (20*b+j) - if 602 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_602 (b : Nat) : alphaPart 602 b = alphaSpecial602 b := by
  unfold alphaPart alphaSpecial602
  simp only [specialized_correct_602]

theorem alpha_part_602_0 : alphaPart 602 0 = 3106129851252601365434862 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_1 : alphaPart 602 1 = 5637534762813729165110561 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_2 : alphaPart 602 2 = 5511479194530667707084749 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_3 : alphaPart 602 3 = 4330396929491323627139411 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_4 : alphaPart 602 4 = 6388983017938345616711192 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_5 : alphaPart 602 5 = 6537751664868371987481534 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_6 : alphaPart 602 6 = 4959229836283207789994230 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_7 : alphaPart 602 7 = 5015167993830886661128687 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_8 : alphaPart 602 8 = 5209508017156151525528786 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_9 : alphaPart 602 9 = 5271132056441549852666638 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_10 : alphaPart 602 10 = 6576336263594956325584013 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_11 : alphaPart 602 11 = 5399426881249012986310764 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_12 : alphaPart 602 12 = 4096776743068750439759022 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_13 : alphaPart 602 13 = 5284475507649433681474462 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_14 : alphaPart 602 14 = 7687689999046428608341886 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_15 : alphaPart 602 15 = 5530206666086858265306758 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_16 : alphaPart 602 16 = 5687072302699773271609912 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_17 : alphaPart 602 17 = 5008389731318047931960219 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_18 : alphaPart 602 18 = 5272230858156185002934904 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_19 : alphaPart 602 19 = 5604945588570916588907104 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_20 : alphaPart 602 20 = 5773016422634511573773960 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_21 : alphaPart 602 21 = 6177754219915189451936766 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_22 : alphaPart 602 22 = 6332269990291563948807097 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_23 : alphaPart 602 23 = 4193052649797276785546562 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_24 : alphaPart 602 24 = 6110984405089222092373114 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_25 : alphaPart 602 25 = 5828122243469122705283814 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_26 : alphaPart 602 26 = 3923173064406869705497887 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_27 : alphaPart 602 27 = 4577550580276069050887805 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_28 : alphaPart 602 28 = 4814335778281895639745170 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_29 : alphaPart 602 29 = 6252526458874074190722798 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_30 : alphaPart 602 30 = 4209667867776070644991914 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_31 : alphaPart 602 31 = 4958495907521400659429967 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_32 : alphaPart 602 32 = 4643296636026512916957512 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_33 : alphaPart 602 33 = 7635173457311300710907885 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_34 : alphaPart 602 34 = 3454120801957949092486894 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_35 : alphaPart 602 35 = 4561342718258131345250350 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_36 : alphaPart 602 36 = 4708310946150207994769453 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_37 : alphaPart 602 37 = 6028894449753154041609739 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_38 : alphaPart 602 38 = 5960786134256491482455947 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_39 : alphaPart 602 39 = 6272582701745474730253232 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_40 : alphaPart 602 40 = 5744886237286234665958864 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_41 : alphaPart 602 41 = 6179449048383053421898131 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_42 : alphaPart 602 42 = 5950763429443292230170524 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_43 : alphaPart 602 43 = 6377299463840923873375381 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_44 : alphaPart 602 44 = 6272971727350378816945079 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_45 : alphaPart 602 45 = 6435229971087994548871358 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_46 : alphaPart 602 46 = 6065074907930588721586135 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_47 : alphaPart 602 47 = 4104208622668515656133847 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_48 : alphaPart 602 48 = 7991536523659759939971317 := by
  rw [alpha_special_eq_602]
  decide +kernel
theorem alpha_part_602_49 : alphaPart 602 49 = 7037636119153189285689406 := by
  rw [alpha_special_eq_602]
  decide +kernel

def alphaValues602 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3106129851252601365434862 else (if b < 2 then 5637534762813729165110561 else 5511479194530667707084749)) else (if b < 4 then 4330396929491323627139411 else (if b < 5 then 6388983017938345616711192 else 6537751664868371987481534))) else (if b < 9 then (if b < 7 then 4959229836283207789994230 else (if b < 8 then 5015167993830886661128687 else 5209508017156151525528786)) else (if b < 10 then 5271132056441549852666638 else (if b < 11 then 6576336263594956325584013 else 5399426881249012986310764)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4096776743068750439759022 else (if b < 14 then 5284475507649433681474462 else 7687689999046428608341886)) else (if b < 16 then 5530206666086858265306758 else (if b < 17 then 5687072302699773271609912 else 5008389731318047931960219))) else (if b < 21 then (if b < 19 then 5272230858156185002934904 else (if b < 20 then 5604945588570916588907104 else 5773016422634511573773960)) else (if b < 23 then (if b < 22 then 6177754219915189451936766 else 6332269990291563948807097) else (if b < 24 then 4193052649797276785546562 else 6110984405089222092373114))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5828122243469122705283814 else (if b < 27 then 3923173064406869705497887 else 4577550580276069050887805)) else (if b < 29 then 4814335778281895639745170 else (if b < 30 then 6252526458874074190722798 else 4209667867776070644991914))) else (if b < 34 then (if b < 32 then 4958495907521400659429967 else (if b < 33 then 4643296636026512916957512 else 7635173457311300710907885)) else (if b < 35 then 3454120801957949092486894 else (if b < 36 then 4561342718258131345250350 else 4708310946150207994769453)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6028894449753154041609739 else (if b < 39 then 5960786134256491482455947 else 6272582701745474730253232)) else (if b < 41 then 5744886237286234665958864 else (if b < 42 then 6179449048383053421898131 else 5950763429443292230170524))) else (if b < 46 then (if b < 44 then 6377299463840923873375381 else (if b < 45 then 6272971727350378816945079 else 6435229971087994548871358)) else (if b < 48 then (if b < 47 then 6065074907930588721586135 else 4104208622668515656133847) else (if b < 49 then 7991536523659759939971317 else 7037636119153189285689406))))))

theorem alpha_row_602 : alphaRow 602 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 602 380000000000000000000000000 alphaValues602
  · intro b
    fin_cases b
    · exact alpha_part_602_0
    · exact alpha_part_602_1
    · exact alpha_part_602_2
    · exact alpha_part_602_3
    · exact alpha_part_602_4
    · exact alpha_part_602_5
    · exact alpha_part_602_6
    · exact alpha_part_602_7
    · exact alpha_part_602_8
    · exact alpha_part_602_9
    · exact alpha_part_602_10
    · exact alpha_part_602_11
    · exact alpha_part_602_12
    · exact alpha_part_602_13
    · exact alpha_part_602_14
    · exact alpha_part_602_15
    · exact alpha_part_602_16
    · exact alpha_part_602_17
    · exact alpha_part_602_18
    · exact alpha_part_602_19
    · exact alpha_part_602_20
    · exact alpha_part_602_21
    · exact alpha_part_602_22
    · exact alpha_part_602_23
    · exact alpha_part_602_24
    · exact alpha_part_602_25
    · exact alpha_part_602_26
    · exact alpha_part_602_27
    · exact alpha_part_602_28
    · exact alpha_part_602_29
    · exact alpha_part_602_30
    · exact alpha_part_602_31
    · exact alpha_part_602_32
    · exact alpha_part_602_33
    · exact alpha_part_602_34
    · exact alpha_part_602_35
    · exact alpha_part_602_36
    · exact alpha_part_602_37
    · exact alpha_part_602_38
    · exact alpha_part_602_39
    · exact alpha_part_602_40
    · exact alpha_part_602_41
    · exact alpha_part_602_42
    · exact alpha_part_602_43
    · exact alpha_part_602_44
    · exact alpha_part_602_45
    · exact alpha_part_602_46
    · exact alpha_part_602_47
    · exact alpha_part_602_48
    · exact alpha_part_602_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
