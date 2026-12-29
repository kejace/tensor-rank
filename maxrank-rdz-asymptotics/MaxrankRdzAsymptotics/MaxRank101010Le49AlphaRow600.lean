module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized600 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176557704997595086853133141 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_600 (col : Nat) : specialized600 col = jrNat 600 col := by
  rfl

def alphaSpecial600 (b : Nat) : Nat :=
  sumNat (fun j => (specialized600 (20*b+j) - if 600 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_600 (b : Nat) : alphaPart 600 b = alphaSpecial600 b := by
  unfold alphaPart alphaSpecial600
  simp only [specialized_correct_600]

theorem alpha_part_600_0 : alphaPart 600 0 = 7532087543703575449266240 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_1 : alphaPart 600 1 = 7927155214617924039063421 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_2 : alphaPart 600 2 = 7125118535365871669801771 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_3 : alphaPart 600 3 = 6177708906400777926112596 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_4 : alphaPart 600 4 = 5087211042152797704691092 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_5 : alphaPart 600 5 = 5742627879042239456972801 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_6 : alphaPart 600 6 = 5991837860672207119868137 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_7 : alphaPart 600 7 = 5288881925792043491020398 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_8 : alphaPart 600 8 = 6029660268699046184211316 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_9 : alphaPart 600 9 = 5388421949434333225569905 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_10 : alphaPart 600 10 = 7152740061886512322647549 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_11 : alphaPart 600 11 = 6882982231177037870295085 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_12 : alphaPart 600 12 = 5276017962762897992341622 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_13 : alphaPart 600 13 = 5295414848637787552918020 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_14 : alphaPart 600 14 = 6397083656505903552264507 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_15 : alphaPart 600 15 = 5383679883955365894503246 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_16 : alphaPart 600 16 = 4125963452912131442589786 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_17 : alphaPart 600 17 = 6118786254955239707428362 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_18 : alphaPart 600 18 = 5380041117251114292607868 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_19 : alphaPart 600 19 = 5689557803334389238537094 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_20 : alphaPart 600 20 = 6135717930229784542545650 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_21 : alphaPart 600 21 = 6589201362129885667009999 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_22 : alphaPart 600 22 = 4500258891935996872974987 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_23 : alphaPart 600 23 = 6820768023919670944293946 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_24 : alphaPart 600 24 = 6248910330355894370369539 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_25 : alphaPart 600 25 = 5478962417263155560862800 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_26 : alphaPart 600 26 = 5992576887460831891595256 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_27 : alphaPart 600 27 = 5668555949803886949808873 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_28 : alphaPart 600 28 = 7624294926782678038700739 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_29 : alphaPart 600 29 = 5928840250719830600720804 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_30 : alphaPart 600 30 = 7093773161765674513315098 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_31 : alphaPart 600 31 = 6932302323326068883168258 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_32 : alphaPart 600 32 = 4810088539039172695903314 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_33 : alphaPart 600 33 = 4887862105973649051027638 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_34 : alphaPart 600 34 = 6613774373344598816311101 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_35 : alphaPart 600 35 = 5965270468178368548659729 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_36 : alphaPart 600 36 = 6412484696977955271977468 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_37 : alphaPart 600 37 = 4873350225031815638789091 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_38 : alphaPart 600 38 = 5487577998730189326616489 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_39 : alphaPart 600 39 = 4724755023032554366251341 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_40 : alphaPart 600 40 = 6432645395161946802720838 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_41 : alphaPart 600 41 = 5651148722846786302198821 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_42 : alphaPart 600 42 = 7208594785093697814181868 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_43 : alphaPart 600 43 = 6792000820861816206568017 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_44 : alphaPart 600 44 = 7285828722845017997957618 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_45 : alphaPart 600 45 = 7152591563642893512830743 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_46 : alphaPart 600 46 = 5036946438256472876807482 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_47 : alphaPart 600 47 = 6867683974125571920465311 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_48 : alphaPart 600 48 = 6467921336221691385006399 := by
  rw [alpha_special_eq_600]
  decide +kernel
theorem alpha_part_600_49 : alphaPart 600 49 = 4964021927938945840402214 := by
  rw [alpha_special_eq_600]
  decide +kernel

def alphaValues600 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7532087543703575449266240 else (if b < 2 then 7927155214617924039063421 else 7125118535365871669801771)) else (if b < 4 then 6177708906400777926112596 else (if b < 5 then 5087211042152797704691092 else 5742627879042239456972801))) else (if b < 9 then (if b < 7 then 5991837860672207119868137 else (if b < 8 then 5288881925792043491020398 else 6029660268699046184211316)) else (if b < 10 then 5388421949434333225569905 else (if b < 11 then 7152740061886512322647549 else 6882982231177037870295085)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5276017962762897992341622 else (if b < 14 then 5295414848637787552918020 else 6397083656505903552264507)) else (if b < 16 then 5383679883955365894503246 else (if b < 17 then 4125963452912131442589786 else 6118786254955239707428362))) else (if b < 21 then (if b < 19 then 5380041117251114292607868 else (if b < 20 then 5689557803334389238537094 else 6135717930229784542545650)) else (if b < 23 then (if b < 22 then 6589201362129885667009999 else 4500258891935996872974987) else (if b < 24 then 6820768023919670944293946 else 6248910330355894370369539))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5478962417263155560862800 else (if b < 27 then 5992576887460831891595256 else 5668555949803886949808873)) else (if b < 29 then 7624294926782678038700739 else (if b < 30 then 5928840250719830600720804 else 7093773161765674513315098))) else (if b < 34 then (if b < 32 then 6932302323326068883168258 else (if b < 33 then 4810088539039172695903314 else 4887862105973649051027638)) else (if b < 35 then 6613774373344598816311101 else (if b < 36 then 5965270468178368548659729 else 6412484696977955271977468)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4873350225031815638789091 else (if b < 39 then 5487577998730189326616489 else 4724755023032554366251341)) else (if b < 41 then 6432645395161946802720838 else (if b < 42 then 5651148722846786302198821 else 7208594785093697814181868))) else (if b < 46 then (if b < 44 then 6792000820861816206568017 else (if b < 45 then 7285828722845017997957618 else 7152591563642893512830743)) else (if b < 48 then (if b < 47 then 5036946438256472876807482 else 6867683974125571920465311) else (if b < 49 then 6467921336221691385006399 else 4964021927938945840402214))))))

theorem alpha_row_600 : alphaRow 600 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 600 380000000000000000000000000 alphaValues600
  · intro b
    fin_cases b
    · exact alpha_part_600_0
    · exact alpha_part_600_1
    · exact alpha_part_600_2
    · exact alpha_part_600_3
    · exact alpha_part_600_4
    · exact alpha_part_600_5
    · exact alpha_part_600_6
    · exact alpha_part_600_7
    · exact alpha_part_600_8
    · exact alpha_part_600_9
    · exact alpha_part_600_10
    · exact alpha_part_600_11
    · exact alpha_part_600_12
    · exact alpha_part_600_13
    · exact alpha_part_600_14
    · exact alpha_part_600_15
    · exact alpha_part_600_16
    · exact alpha_part_600_17
    · exact alpha_part_600_18
    · exact alpha_part_600_19
    · exact alpha_part_600_20
    · exact alpha_part_600_21
    · exact alpha_part_600_22
    · exact alpha_part_600_23
    · exact alpha_part_600_24
    · exact alpha_part_600_25
    · exact alpha_part_600_26
    · exact alpha_part_600_27
    · exact alpha_part_600_28
    · exact alpha_part_600_29
    · exact alpha_part_600_30
    · exact alpha_part_600_31
    · exact alpha_part_600_32
    · exact alpha_part_600_33
    · exact alpha_part_600_34
    · exact alpha_part_600_35
    · exact alpha_part_600_36
    · exact alpha_part_600_37
    · exact alpha_part_600_38
    · exact alpha_part_600_39
    · exact alpha_part_600_40
    · exact alpha_part_600_41
    · exact alpha_part_600_42
    · exact alpha_part_600_43
    · exact alpha_part_600_44
    · exact alpha_part_600_45
    · exact alpha_part_600_46
    · exact alpha_part_600_47
    · exact alpha_part_600_48
    · exact alpha_part_600_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
