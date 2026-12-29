module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized683 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178428280353897429988752864 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_683 (col : Nat) : specialized683 col = jrNat 683 col := by
  rfl

def alphaSpecial683 (b : Nat) : Nat :=
  sumNat (fun j => (specialized683 (20*b+j) - if 683 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_683 (b : Nat) : alphaPart 683 b = alphaSpecial683 b := by
  unfold alphaPart alphaSpecial683
  simp only [specialized_correct_683]

theorem alpha_part_683_0 : alphaPart 683 0 = 4085904176908471778116379 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_1 : alphaPart 683 1 = 5415817241356666477595755 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_2 : alphaPart 683 2 = 4229083159235809913717945 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_3 : alphaPart 683 3 = 4880830430532062952557698 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_4 : alphaPart 683 4 = 4619304037886315970521837 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_5 : alphaPart 683 5 = 5256806985721413879482527 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_6 : alphaPart 683 6 = 4359497735783219473051619 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_7 : alphaPart 683 7 = 5163644849848077508296853 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_8 : alphaPart 683 8 = 4656387837621615962101582 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_9 : alphaPart 683 9 = 5909611931658792755742224 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_10 : alphaPart 683 10 = 4978246288339727500461521 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_11 : alphaPart 683 11 = 4495711252976482387228791 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_12 : alphaPart 683 12 = 4547622660293949663925991 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_13 : alphaPart 683 13 = 6615411368554843112647478 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_14 : alphaPart 683 14 = 4763145434098534339694094 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_15 : alphaPart 683 15 = 4662931919001846832218947 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_16 : alphaPart 683 16 = 5681906807565046372384547 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_17 : alphaPart 683 17 = 5689496860952100652217188 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_18 : alphaPart 683 18 = 5064167188620996804553926 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_19 : alphaPart 683 19 = 5498795742392005025864469 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_20 : alphaPart 683 20 = 6771585141959413697117046 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_21 : alphaPart 683 21 = 5387447430583026607192817 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_22 : alphaPart 683 22 = 6077908325690403867837226 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_23 : alphaPart 683 23 = 5843037851603549702344382 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_24 : alphaPart 683 24 = 4019937423595306995400697 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_25 : alphaPart 683 25 = 5384585794801492796062346 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_26 : alphaPart 683 26 = 5196101816267606080714925 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_27 : alphaPart 683 27 = 6456649699895429580816515 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_28 : alphaPart 683 28 = 4641541755633861028712127 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_29 : alphaPart 683 29 = 6213708136195395988950616 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_30 : alphaPart 683 30 = 3580391027221803895627518 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_31 : alphaPart 683 31 = 4546722078933893725389849 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_32 : alphaPart 683 32 = 4535115513554303087697836 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_33 : alphaPart 683 33 = 3795697897559047661263419 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_34 : alphaPart 683 34 = 4812546311534299730915026 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_35 : alphaPart 683 35 = 5365464739583421243896031 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_36 : alphaPart 683 36 = 5545550920125262299588340 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_37 : alphaPart 683 37 = 3960531235217504769870630 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_38 : alphaPart 683 38 = 5545445309844455277124285 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_39 : alphaPart 683 39 = 4486912249291733140750417 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_40 : alphaPart 683 40 = 7562280153342453236032012 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_41 : alphaPart 683 41 = 4085709084732418849811445 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_42 : alphaPart 683 42 = 4871721382510171648658391 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_43 : alphaPart 683 43 = 3666104502546191998543560 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_44 : alphaPart 683 44 = 5454647128911852796931722 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_45 : alphaPart 683 45 = 6134359150781020846621266 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_46 : alphaPart 683 46 = 4394495212201147928560987 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_47 : alphaPart 683 47 = 5709921997191061432927045 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_48 : alphaPart 683 48 = 4509957995895640146048193 := by
  rw [alpha_special_eq_683]
  decide +kernel
theorem alpha_part_683_49 : alphaPart 683 49 = 5504967142777859293679295 := by
  rw [alpha_special_eq_683]
  decide +kernel

def alphaValues683 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4085904176908471778116379 else (if b < 2 then 5415817241356666477595755 else 4229083159235809913717945)) else (if b < 4 then 4880830430532062952557698 else (if b < 5 then 4619304037886315970521837 else 5256806985721413879482527))) else (if b < 9 then (if b < 7 then 4359497735783219473051619 else (if b < 8 then 5163644849848077508296853 else 4656387837621615962101582)) else (if b < 10 then 5909611931658792755742224 else (if b < 11 then 4978246288339727500461521 else 4495711252976482387228791)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4547622660293949663925991 else (if b < 14 then 6615411368554843112647478 else 4763145434098534339694094)) else (if b < 16 then 4662931919001846832218947 else (if b < 17 then 5681906807565046372384547 else 5689496860952100652217188))) else (if b < 21 then (if b < 19 then 5064167188620996804553926 else (if b < 20 then 5498795742392005025864469 else 6771585141959413697117046)) else (if b < 23 then (if b < 22 then 5387447430583026607192817 else 6077908325690403867837226) else (if b < 24 then 5843037851603549702344382 else 4019937423595306995400697))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5384585794801492796062346 else (if b < 27 then 5196101816267606080714925 else 6456649699895429580816515)) else (if b < 29 then 4641541755633861028712127 else (if b < 30 then 6213708136195395988950616 else 3580391027221803895627518))) else (if b < 34 then (if b < 32 then 4546722078933893725389849 else (if b < 33 then 4535115513554303087697836 else 3795697897559047661263419)) else (if b < 35 then 4812546311534299730915026 else (if b < 36 then 5365464739583421243896031 else 5545550920125262299588340)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3960531235217504769870630 else (if b < 39 then 5545445309844455277124285 else 4486912249291733140750417)) else (if b < 41 then 7562280153342453236032012 else (if b < 42 then 4085709084732418849811445 else 4871721382510171648658391))) else (if b < 46 then (if b < 44 then 3666104502546191998543560 else (if b < 45 then 5454647128911852796931722 else 6134359150781020846621266)) else (if b < 48 then (if b < 47 then 4394495212201147928560987 else 5709921997191061432927045) else (if b < 49 then 4509957995895640146048193 else 5504967142777859293679295))))))

theorem alpha_row_683 : alphaRow 683 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 683 380000000000000000000000000 alphaValues683
  · intro b
    fin_cases b
    · exact alpha_part_683_0
    · exact alpha_part_683_1
    · exact alpha_part_683_2
    · exact alpha_part_683_3
    · exact alpha_part_683_4
    · exact alpha_part_683_5
    · exact alpha_part_683_6
    · exact alpha_part_683_7
    · exact alpha_part_683_8
    · exact alpha_part_683_9
    · exact alpha_part_683_10
    · exact alpha_part_683_11
    · exact alpha_part_683_12
    · exact alpha_part_683_13
    · exact alpha_part_683_14
    · exact alpha_part_683_15
    · exact alpha_part_683_16
    · exact alpha_part_683_17
    · exact alpha_part_683_18
    · exact alpha_part_683_19
    · exact alpha_part_683_20
    · exact alpha_part_683_21
    · exact alpha_part_683_22
    · exact alpha_part_683_23
    · exact alpha_part_683_24
    · exact alpha_part_683_25
    · exact alpha_part_683_26
    · exact alpha_part_683_27
    · exact alpha_part_683_28
    · exact alpha_part_683_29
    · exact alpha_part_683_30
    · exact alpha_part_683_31
    · exact alpha_part_683_32
    · exact alpha_part_683_33
    · exact alpha_part_683_34
    · exact alpha_part_683_35
    · exact alpha_part_683_36
    · exact alpha_part_683_37
    · exact alpha_part_683_38
    · exact alpha_part_683_39
    · exact alpha_part_683_40
    · exact alpha_part_683_41
    · exact alpha_part_683_42
    · exact alpha_part_683_43
    · exact alpha_part_683_44
    · exact alpha_part_683_45
    · exact alpha_part_683_46
    · exact alpha_part_683_47
    · exact alpha_part_683_48
    · exact alpha_part_683_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
