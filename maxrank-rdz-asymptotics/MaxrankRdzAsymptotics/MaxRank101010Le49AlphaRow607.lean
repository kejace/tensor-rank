module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized607 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r6 col / rDen col % 65536) + 1331652956830799266193128 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r16 col / rDen col % 65536) + 1253116018981058658527952 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r26 col / rDen col % 65536) + 1257151047794355434883691 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r36 col / rDen col % 65536) + 1198036587774211314528600 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r46 col / rDen col % 65536) + 1030992676135127638004656 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r56 col / rDen col % 65536) + 1268424566938020981055000 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r66 col / rDen col % 65536) + 1269453414348917429239851 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r76 col / rDen col % 65536) + 1196214120780854924040366 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r86 col / rDen col % 65536) + 1245380552669024476131626 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r96 col / rDen col % 65536) + 1210671941463217332597717 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r106 col / rDen col % 65536) + 1182304788048000355428526 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r116 col / rDen col % 65536) + 804915559065626397942044 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r126 col / rDen col % 65536) + 1297769513953484979003496 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r136 col / rDen col % 65536) + 1249324585561588088382410 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r146 col / rDen col % 65536) + 1314508914492752295020619 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r156 col / rDen col % 65536) + 1195438417421907127785281 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r166 col / rDen col % 65536) + 1160668960880434582270144 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r176 col / rDen col % 65536) + 1165736100866241454461460 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r186 col / rDen col % 65536) + 1371936370745681617749826 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r196 col / rDen col % 65536) + 1197333174720080187240320 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r206 col / rDen col % 65536) + 1239531480666453994894788 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r216 col / rDen col % 65536) + 1282409997661271824721712 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r226 col / rDen col % 65536) + 1208473744153013601545168 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r236 col / rDen col % 65536) + 1108134428785353425569687 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r246 col / rDen col % 65536) + 1241090667527597769773482 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r256 col / rDen col % 65536) + 1187733851210661548174506 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r266 col / rDen col % 65536) + 1207062346021832227362304 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r276 col / rDen col % 65536) + 1219093151793035682686326 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r286 col / rDen col % 65536) + 1212712689016276628827015 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r296 col / rDen col % 65536) + 1086567505228621657568762 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r306 col / rDen col % 65536) + 1201653882700649503077416 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r316 col / rDen col % 65536) + 1203820518179286616570618 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r326 col / rDen col % 65536) + 1216149499106667024844076 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r336 col / rDen col % 65536) + 1107835104922683844525116 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r346 col / rDen col % 65536) + 1202985000904633095770329 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r356 col / rDen col % 65536) + 1187258540554480706900992 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r366 col / rDen col % 65536) + 817933823463503009722354 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r376 col / rDen col % 65536) + 1342597442392095023736436 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r386 col / rDen col % 65536) + 1168205525633257264090201 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r396 col / rDen col % 65536) + 1267473555997066359113962 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r406 col / rDen col % 65536) + 1203697497230904590561308 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r416 col / rDen col % 65536) + 1227496131235363781332351 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r426 col / rDen col % 65536) + 1359622517147393357317264 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r436 col / rDen col % 65536) + 1175811513015916724840916 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r446 col / rDen col % 65536) + 1052265432802548487366852 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r456 col / rDen col % 65536) + 1199005068109908952654851 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r466 col / rDen col % 65536) + 1192622132534926235890796 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r476 col / rDen col % 65536) + 1034589892537409025710058 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r486 col / rDen col % 65536) + 1175000152504500387687546 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177973888773148741671304360 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_607 (col : Nat) : specialized607 col = jrNat 607 col := by
  rfl

def alphaSpecial607 (b : Nat) : Nat :=
  sumNat (fun j => (specialized607 (20*b+j) - if 607 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_607 (b : Nat) : alphaPart 607 b = alphaSpecial607 b := by
  unfold alphaPart alphaSpecial607
  simp only [specialized_correct_607]

theorem alpha_part_607_0 : alphaPart 607 0 = 4983083332646621894208992 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_1 : alphaPart 607 1 = 3692713109667325776378775 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_2 : alphaPart 607 2 = 6229411014722229520969668 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_3 : alphaPart 607 3 = 5219403545967766316912837 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_4 : alphaPart 607 4 = 5285128545496174652939412 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_5 : alphaPart 607 5 = 5293498199942409501425206 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_6 : alphaPart 607 6 = 4530687574346786968315062 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_7 : alphaPart 607 7 = 6669739430622203965822827 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_8 : alphaPart 607 8 = 6373428148194006060336815 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_9 : alphaPart 607 9 = 5722563119200176130572693 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_10 : alphaPart 607 10 = 5469463870316910792270436 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_11 : alphaPart 607 11 = 4581719366014725670198074 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_12 : alphaPart 607 12 = 5136266759663133645750744 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_13 : alphaPart 607 13 = 6374709085190676355373513 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_14 : alphaPart 607 14 = 3348713911743124866173589 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_15 : alphaPart 607 15 = 7093729768863945940031443 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_16 : alphaPart 607 16 = 5817752760899837249707107 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_17 : alphaPart 607 17 = 7674719463074696600313543 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_18 : alphaPart 607 18 = 6510657350962585552718333 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_19 : alphaPart 607 19 = 7513596768759569352562954 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_20 : alphaPart 607 20 = 6273542913594937769463657 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_21 : alphaPart 607 21 = 4648094117485052552328445 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_22 : alphaPart 607 22 = 6115471986741559936909311 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_23 : alphaPart 607 23 = 6298602451946601034862775 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_24 : alphaPart 607 24 = 5201934412472859437534460 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_25 : alphaPart 607 25 = 6835780893714888960336943 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_26 : alphaPart 607 26 = 7906289908182019422096899 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_27 : alphaPart 607 27 = 6933146007367294984796100 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_28 : alphaPart 607 28 = 5788333311420902716048412 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_29 : alphaPart 607 29 = 4817499874814646482011656 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_30 : alphaPart 607 30 = 7642968704244710728499489 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_31 : alphaPart 607 31 = 5421887827855279758184949 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_32 : alphaPart 607 32 = 6843952875903668011606183 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_33 : alphaPart 607 33 = 5530604863608007439362272 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_34 : alphaPart 607 34 = 5972742497741670672769404 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_35 : alphaPart 607 35 = 7038168239542966647689698 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_36 : alphaPart 607 36 = 4719494181982173335828821 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_37 : alphaPart 607 37 = 6057353069369661733134820 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_38 : alphaPart 607 38 = 5774762600437225576592147 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_39 : alphaPart 607 39 = 6958447869748511262736815 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_40 : alphaPart 607 40 = 4698919568240284080148453 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_41 : alphaPart 607 41 = 6872384299328445352925949 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_42 : alphaPart 607 42 = 5481509102475015885613175 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_43 : alphaPart 607 43 = 6869881298775048557063637 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_44 : alphaPart 607 44 = 4923178707732481837274923 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_45 : alphaPart 607 45 = 5337630703016602518235045 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_46 : alphaPart 607 46 = 7163438984871084716305965 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_47 : alphaPart 607 47 = 5572499367470303078042576 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_48 : alphaPart 607 48 = 6391996969952695141436355 := by
  rw [alpha_special_eq_607]
  decide +kernel
theorem alpha_part_607_49 : alphaPart 607 49 = 4764870869958043896978989 := by
  rw [alpha_special_eq_607]
  decide +kernel

def alphaValues607 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4983083332646621894208992 else (if b < 2 then 3692713109667325776378775 else 6229411014722229520969668)) else (if b < 4 then 5219403545967766316912837 else (if b < 5 then 5285128545496174652939412 else 5293498199942409501425206))) else (if b < 9 then (if b < 7 then 4530687574346786968315062 else (if b < 8 then 6669739430622203965822827 else 6373428148194006060336815)) else (if b < 10 then 5722563119200176130572693 else (if b < 11 then 5469463870316910792270436 else 4581719366014725670198074)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5136266759663133645750744 else (if b < 14 then 6374709085190676355373513 else 3348713911743124866173589)) else (if b < 16 then 7093729768863945940031443 else (if b < 17 then 5817752760899837249707107 else 7674719463074696600313543))) else (if b < 21 then (if b < 19 then 6510657350962585552718333 else (if b < 20 then 7513596768759569352562954 else 6273542913594937769463657)) else (if b < 23 then (if b < 22 then 4648094117485052552328445 else 6115471986741559936909311) else (if b < 24 then 6298602451946601034862775 else 5201934412472859437534460))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6835780893714888960336943 else (if b < 27 then 7906289908182019422096899 else 6933146007367294984796100)) else (if b < 29 then 5788333311420902716048412 else (if b < 30 then 4817499874814646482011656 else 7642968704244710728499489))) else (if b < 34 then (if b < 32 then 5421887827855279758184949 else (if b < 33 then 6843952875903668011606183 else 5530604863608007439362272)) else (if b < 35 then 5972742497741670672769404 else (if b < 36 then 7038168239542966647689698 else 4719494181982173335828821)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6057353069369661733134820 else (if b < 39 then 5774762600437225576592147 else 6958447869748511262736815)) else (if b < 41 then 4698919568240284080148453 else (if b < 42 then 6872384299328445352925949 else 5481509102475015885613175))) else (if b < 46 then (if b < 44 then 6869881298775048557063637 else (if b < 45 then 4923178707732481837274923 else 5337630703016602518235045)) else (if b < 48 then (if b < 47 then 7163438984871084716305965 else 5572499367470303078042576) else (if b < 49 then 6391996969952695141436355 else 4764870869958043896978989))))))

theorem alpha_row_607 : alphaRow 607 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 607 380000000000000000000000000 alphaValues607
  · intro b
    fin_cases b
    · exact alpha_part_607_0
    · exact alpha_part_607_1
    · exact alpha_part_607_2
    · exact alpha_part_607_3
    · exact alpha_part_607_4
    · exact alpha_part_607_5
    · exact alpha_part_607_6
    · exact alpha_part_607_7
    · exact alpha_part_607_8
    · exact alpha_part_607_9
    · exact alpha_part_607_10
    · exact alpha_part_607_11
    · exact alpha_part_607_12
    · exact alpha_part_607_13
    · exact alpha_part_607_14
    · exact alpha_part_607_15
    · exact alpha_part_607_16
    · exact alpha_part_607_17
    · exact alpha_part_607_18
    · exact alpha_part_607_19
    · exact alpha_part_607_20
    · exact alpha_part_607_21
    · exact alpha_part_607_22
    · exact alpha_part_607_23
    · exact alpha_part_607_24
    · exact alpha_part_607_25
    · exact alpha_part_607_26
    · exact alpha_part_607_27
    · exact alpha_part_607_28
    · exact alpha_part_607_29
    · exact alpha_part_607_30
    · exact alpha_part_607_31
    · exact alpha_part_607_32
    · exact alpha_part_607_33
    · exact alpha_part_607_34
    · exact alpha_part_607_35
    · exact alpha_part_607_36
    · exact alpha_part_607_37
    · exact alpha_part_607_38
    · exact alpha_part_607_39
    · exact alpha_part_607_40
    · exact alpha_part_607_41
    · exact alpha_part_607_42
    · exact alpha_part_607_43
    · exact alpha_part_607_44
    · exact alpha_part_607_45
    · exact alpha_part_607_46
    · exact alpha_part_607_47
    · exact alpha_part_607_48
    · exact alpha_part_607_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
