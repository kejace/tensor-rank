module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized601 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 179386825051411634054851327 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_601 (col : Nat) : specialized601 col = jrNat 601 col := by
  rfl

def alphaSpecial601 (b : Nat) : Nat :=
  sumNat (fun j => (specialized601 (20*b+j) - if 601 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_601 (b : Nat) : alphaPart 601 b = alphaSpecial601 b := by
  unfold alphaPart alphaSpecial601
  simp only [specialized_correct_601]

theorem alpha_part_601_0 : alphaPart 601 0 = 6376376472951619511082871 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_1 : alphaPart 601 1 = 6132764942782279397925777 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_2 : alphaPart 601 2 = 5714886850491568044605813 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_3 : alphaPart 601 3 = 5610043599991645072423677 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_4 : alphaPart 601 4 = 4357897878868050603901326 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_5 : alphaPart 601 5 = 4662898404111522992633507 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_6 : alphaPart 601 6 = 6983741568455545060468665 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_7 : alphaPart 601 7 = 5833225189292396894243604 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_8 : alphaPart 601 8 = 6348120048719923088493689 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_9 : alphaPart 601 9 = 4576314647409127027987255 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_10 : alphaPart 601 10 = 6583635595059358350478320 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_11 : alphaPart 601 11 = 6227525515468248212158862 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_12 : alphaPart 601 12 = 5550099542451484511925460 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_13 : alphaPart 601 13 = 7143034475623945176260007 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_14 : alphaPart 601 14 = 7605729358956120885136073 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_15 : alphaPart 601 15 = 6289824431128714245961428 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_16 : alphaPart 601 16 = 6489055702678528704784042 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_17 : alphaPart 601 17 = 4426533372446971668818322 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_18 : alphaPart 601 18 = 6765369915962908245268049 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_19 : alphaPart 601 19 = 7703885956902479152656186 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_20 : alphaPart 601 20 = 6297546398480059207164040 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_21 : alphaPart 601 21 = 7883837426741270666167802 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_22 : alphaPart 601 22 = 6448485946689524142890314 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_23 : alphaPart 601 23 = 6428503814658028967596206 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_24 : alphaPart 601 24 = 6913102631483890760648161 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_25 : alphaPart 601 25 = 6608810882031306485301881 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_26 : alphaPart 601 26 = 6614424926322369857227786 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_27 : alphaPart 601 27 = 7679725352213458610058656 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_28 : alphaPart 601 28 = 6153439493805555952696340 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_29 : alphaPart 601 29 = 6091489137669330031915980 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_30 : alphaPart 601 30 = 6745845565100387434241490 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_31 : alphaPart 601 31 = 5979063332851527266179031 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_32 : alphaPart 601 32 = 5731555690261728661960448 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_33 : alphaPart 601 33 = 6063163042909839601302969 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_34 : alphaPart 601 34 = 5889068808968266303664902 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_35 : alphaPart 601 35 = 7500861717306791701495619 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_36 : alphaPart 601 36 = 6439318345941673234311783 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_37 : alphaPart 601 37 = 5639264588433762138708676 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_38 : alphaPart 601 38 = 7465657717104349863770666 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_39 : alphaPart 601 39 = 5178014421227715167988949 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_40 : alphaPart 601 40 = 7972276448997742100404334 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_41 : alphaPart 601 41 = 6830548074969951886136845 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_42 : alphaPart 601 42 = 5933401524288212850602900 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_43 : alphaPart 601 43 = 5724667293047526627327699 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_44 : alphaPart 601 44 = 6041169164787463071022892 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_45 : alphaPart 601 45 = 7910798093953368402665725 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_46 : alphaPart 601 46 = 7164691055816299899553855 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_47 : alphaPart 601 47 = 5819344323140370489843374 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_48 : alphaPart 601 48 = 6911506938859314843644036 := by
  rw [alpha_special_eq_601]
  decide +kernel
theorem alpha_part_601_49 : alphaPart 601 49 = 5629339702263153510669210 := by
  rw [alpha_special_eq_601]
  decide +kernel

def alphaValues601 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6376376472951619511082871 else (if b < 2 then 6132764942782279397925777 else 5714886850491568044605813)) else (if b < 4 then 5610043599991645072423677 else (if b < 5 then 4357897878868050603901326 else 4662898404111522992633507))) else (if b < 9 then (if b < 7 then 6983741568455545060468665 else (if b < 8 then 5833225189292396894243604 else 6348120048719923088493689)) else (if b < 10 then 4576314647409127027987255 else (if b < 11 then 6583635595059358350478320 else 6227525515468248212158862)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5550099542451484511925460 else (if b < 14 then 7143034475623945176260007 else 7605729358956120885136073)) else (if b < 16 then 6289824431128714245961428 else (if b < 17 then 6489055702678528704784042 else 4426533372446971668818322))) else (if b < 21 then (if b < 19 then 6765369915962908245268049 else (if b < 20 then 7703885956902479152656186 else 6297546398480059207164040)) else (if b < 23 then (if b < 22 then 7883837426741270666167802 else 6448485946689524142890314) else (if b < 24 then 6428503814658028967596206 else 6913102631483890760648161))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6608810882031306485301881 else (if b < 27 then 6614424926322369857227786 else 7679725352213458610058656)) else (if b < 29 then 6153439493805555952696340 else (if b < 30 then 6091489137669330031915980 else 6745845565100387434241490))) else (if b < 34 then (if b < 32 then 5979063332851527266179031 else (if b < 33 then 5731555690261728661960448 else 6063163042909839601302969)) else (if b < 35 then 5889068808968266303664902 else (if b < 36 then 7500861717306791701495619 else 6439318345941673234311783)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5639264588433762138708676 else (if b < 39 then 7465657717104349863770666 else 5178014421227715167988949)) else (if b < 41 then 7972276448997742100404334 else (if b < 42 then 6830548074969951886136845 else 5933401524288212850602900))) else (if b < 46 then (if b < 44 then 5724667293047526627327699 else (if b < 45 then 6041169164787463071022892 else 7910798093953368402665725)) else (if b < 48 then (if b < 47 then 7164691055816299899553855 else 5819344323140370489843374) else (if b < 49 then 6911506938859314843644036 else 5629339702263153510669210))))))

theorem alpha_row_601 : alphaRow 601 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 601 380000000000000000000000000 alphaValues601
  · intro b
    fin_cases b
    · exact alpha_part_601_0
    · exact alpha_part_601_1
    · exact alpha_part_601_2
    · exact alpha_part_601_3
    · exact alpha_part_601_4
    · exact alpha_part_601_5
    · exact alpha_part_601_6
    · exact alpha_part_601_7
    · exact alpha_part_601_8
    · exact alpha_part_601_9
    · exact alpha_part_601_10
    · exact alpha_part_601_11
    · exact alpha_part_601_12
    · exact alpha_part_601_13
    · exact alpha_part_601_14
    · exact alpha_part_601_15
    · exact alpha_part_601_16
    · exact alpha_part_601_17
    · exact alpha_part_601_18
    · exact alpha_part_601_19
    · exact alpha_part_601_20
    · exact alpha_part_601_21
    · exact alpha_part_601_22
    · exact alpha_part_601_23
    · exact alpha_part_601_24
    · exact alpha_part_601_25
    · exact alpha_part_601_26
    · exact alpha_part_601_27
    · exact alpha_part_601_28
    · exact alpha_part_601_29
    · exact alpha_part_601_30
    · exact alpha_part_601_31
    · exact alpha_part_601_32
    · exact alpha_part_601_33
    · exact alpha_part_601_34
    · exact alpha_part_601_35
    · exact alpha_part_601_36
    · exact alpha_part_601_37
    · exact alpha_part_601_38
    · exact alpha_part_601_39
    · exact alpha_part_601_40
    · exact alpha_part_601_41
    · exact alpha_part_601_42
    · exact alpha_part_601_43
    · exact alpha_part_601_44
    · exact alpha_part_601_45
    · exact alpha_part_601_46
    · exact alpha_part_601_47
    · exact alpha_part_601_48
    · exact alpha_part_601_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
