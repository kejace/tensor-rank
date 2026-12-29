module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized730 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r493 col / rDen col % 65536) + 1221608044155500042863402 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r503 col / rDen col % 65536) + 1144333936191800482048782 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r513 col / rDen col % 65536) + 1356591761058719155256292 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r523 col / rDen col % 65536) + 1171423116167305982580592 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r533 col / rDen col % 65536) + 1340314435224106461820372 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r543 col / rDen col % 65536) + 1211060162451853371368866 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r553 col / rDen col % 65536) + 1430999671155142521472279 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r563 col / rDen col % 65536) + 1186051069621093443171270 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r573 col / rDen col % 65536) + 1179973207947522064107616 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r583 col / rDen col % 65536) + 1203259670503801868950246 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r593 col / rDen col % 65536) + 1211106324692618420901754 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r603 col / rDen col % 65536) + 1197806195154543761013944 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r613 col / rDen col % 65536) + 1207419243904785986261108 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r623 col / rDen col % 65536) + 1293136517867803301600704 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r633 col / rDen col % 65536) + 1472107086778043360074046 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r643 col / rDen col % 65536) + 1199791955489522394798964 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r653 col / rDen col % 65536) + 1164260254949896943814217 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r663 col / rDen col % 65536) + 1214312821402528892523724 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r673 col / rDen col % 65536) + 1119826744459638384985123 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r683 col / rDen col % 65536) + 1092500965824207118524244 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r693 col / rDen col % 65536) + 1208020998313911641439637 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r703 col / rDen col % 65536) + 1197928344100907681465952 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r713 col / rDen col % 65536) + 1001943376984105670241656 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r723 col / rDen col % 65536) + 831587614527965276509847 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r733 col / rDen col % 65536) + 1339863769293574799844840 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r743 col / rDen col % 65536) + 1250756859726308540242288 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r753 col / rDen col % 65536) + 1185623288990837014748110 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r763 col / rDen col % 65536) + 1146865351379211867630732 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r773 col / rDen col % 65536) + 1205924769818399968293160 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r783 col / rDen col % 65536) + 1216541722954249211450368 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r793 col / rDen col % 65536) + 1098099977933747902068616 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r803 col / rDen col % 65536) + 1208113512726603494956165 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r813 col / rDen col % 65536) + 1080270718916803010738854 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r823 col / rDen col % 65536) + 1206372510275367467495155 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r833 col / rDen col % 65536) + 1198272821029356539045552 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r843 col / rDen col % 65536) + 1267860354011299939620104 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r853 col / rDen col % 65536) + 1273259369462121840550566 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r863 col / rDen col % 65536) + 1332883972147436860221616 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r873 col / rDen col % 65536) + 1179300467604595038983512 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r883 col / rDen col % 65536) + 1200737405695025379600402 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r893 col / rDen col % 65536) + 885161767327222647373504 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r903 col / rDen col % 65536) + 1131082519762263066518031 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r913 col / rDen col % 65536) + 1225233342332110527838501 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r923 col / rDen col % 65536) + 1296266451966400375658822 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r933 col / rDen col % 65536) + 1447182421652942850453223 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r943 col / rDen col % 65536) + 1204662145987614906037114 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r953 col / rDen col % 65536) + 1172171512407590853112612 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r963 col / rDen col % 65536) + 1174541472299194811241555 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r973 col / rDen col % 65536) + 1142449708597290696036820 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177358973197112207185605267 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_730 (col : Nat) : specialized730 col = jrNat 730 col := by
  rfl

def alphaSpecial730 (b : Nat) : Nat :=
  sumNat (fun j => (specialized730 (20*b+j) - if 730 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_730 (b : Nat) : alphaPart 730 b = alphaSpecial730 b := by
  unfold alphaPart alphaSpecial730
  simp only [specialized_correct_730]

theorem alpha_part_730_0 : alphaPart 730 0 = 5240084025527075508045767 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_1 : alphaPart 730 1 = 4619995684145861032650918 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_2 : alphaPart 730 2 = 6740278269309269782077046 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_3 : alphaPart 730 3 = 4710274003750236978593554 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_4 : alphaPart 730 4 = 4408703372269402174919620 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_5 : alphaPart 730 5 = 6219718475676348009028790 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_6 : alphaPart 730 6 = 4288703666874144457960227 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_7 : alphaPart 730 7 = 6394207650470082908188158 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_8 : alphaPart 730 8 = 4740187160336133733989443 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_9 : alphaPart 730 9 = 6583016642787174608835416 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_10 : alphaPart 730 10 = 4623972726078597525439805 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_11 : alphaPart 730 11 = 7360257092260418455759431 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_12 : alphaPart 730 12 = 5888527661815318657056852 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_13 : alphaPart 730 13 = 4326345626135379040444020 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_14 : alphaPart 730 14 = 5581923544693633215853133 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_15 : alphaPart 730 15 = 5825060264232361039843354 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_16 : alphaPart 730 16 = 3990616745027544803514775 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_17 : alphaPart 730 17 = 5275065551664603818604872 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_18 : alphaPart 730 18 = 4579851762309800953934749 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_19 : alphaPart 730 19 = 5066240618108959523958558 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_20 : alphaPart 730 20 = 5052741464954237964351012 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_21 : alphaPart 730 21 = 5686973745579497913474076 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_22 : alphaPart 730 22 = 4902474487863454415450548 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_23 : alphaPart 730 23 = 4857963234963843069963048 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_24 : alphaPart 730 24 = 6401242326768553604879387 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_25 : alphaPart 730 25 = 7006638102038243228883590 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_26 : alphaPart 730 26 = 5219556546198253969181510 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_27 : alphaPart 730 27 = 6364607967673893770519602 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_28 : alphaPart 730 28 = 5449001026315931896801847 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_29 : alphaPart 730 29 = 4502514676027108067157437 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_30 : alphaPart 730 30 = 5100331052647162814535861 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_31 : alphaPart 730 31 = 5289360974432406998181331 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_32 : alphaPart 730 32 = 5996517199691618950768235 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_33 : alphaPart 730 33 = 5990426360484460123080622 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_34 : alphaPart 730 34 = 5881090502467838892289348 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_35 : alphaPart 730 35 = 6193565062692239313678909 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_36 : alphaPart 730 36 = 7269846545018043039697607 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_37 : alphaPart 730 37 = 7247090738791298353324460 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_38 : alphaPart 730 38 = 5656389151355283285057512 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_39 : alphaPart 730 39 = 5010699103250628579496621 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_40 : alphaPart 730 40 = 5112185281228158905032919 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_41 : alphaPart 730 41 = 5552924542761065922945405 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_42 : alphaPart 730 42 = 5652955110920246138449212 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_43 : alphaPart 730 43 = 5146127371457614431530536 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_44 : alphaPart 730 44 = 4811034623547047606013200 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_45 : alphaPart 730 45 = 7579814268594936622125206 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_46 : alphaPart 730 46 = 5724652104075083550073155 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_47 : alphaPart 730 47 = 5753224674246910523129400 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_48 : alphaPart 730 48 = 4992586123103378294846444 := by
  rw [alpha_special_eq_730]
  decide +kernel
theorem alpha_part_730_49 : alphaPart 730 49 = 5549664538124621395517850 := by
  rw [alpha_special_eq_730]
  decide +kernel

def alphaValues730 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5240084025527075508045767 else (if b < 2 then 4619995684145861032650918 else 6740278269309269782077046)) else (if b < 4 then 4710274003750236978593554 else (if b < 5 then 4408703372269402174919620 else 6219718475676348009028790))) else (if b < 9 then (if b < 7 then 4288703666874144457960227 else (if b < 8 then 6394207650470082908188158 else 4740187160336133733989443)) else (if b < 10 then 6583016642787174608835416 else (if b < 11 then 4623972726078597525439805 else 7360257092260418455759431)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5888527661815318657056852 else (if b < 14 then 4326345626135379040444020 else 5581923544693633215853133)) else (if b < 16 then 5825060264232361039843354 else (if b < 17 then 3990616745027544803514775 else 5275065551664603818604872))) else (if b < 21 then (if b < 19 then 4579851762309800953934749 else (if b < 20 then 5066240618108959523958558 else 5052741464954237964351012)) else (if b < 23 then (if b < 22 then 5686973745579497913474076 else 4902474487863454415450548) else (if b < 24 then 4857963234963843069963048 else 6401242326768553604879387))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7006638102038243228883590 else (if b < 27 then 5219556546198253969181510 else 6364607967673893770519602)) else (if b < 29 then 5449001026315931896801847 else (if b < 30 then 4502514676027108067157437 else 5100331052647162814535861))) else (if b < 34 then (if b < 32 then 5289360974432406998181331 else (if b < 33 then 5996517199691618950768235 else 5990426360484460123080622)) else (if b < 35 then 5881090502467838892289348 else (if b < 36 then 6193565062692239313678909 else 7269846545018043039697607)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7247090738791298353324460 else (if b < 39 then 5656389151355283285057512 else 5010699103250628579496621)) else (if b < 41 then 5112185281228158905032919 else (if b < 42 then 5552924542761065922945405 else 5652955110920246138449212))) else (if b < 46 then (if b < 44 then 5146127371457614431530536 else (if b < 45 then 4811034623547047606013200 else 7579814268594936622125206)) else (if b < 48 then (if b < 47 then 5724652104075083550073155 else 5753224674246910523129400) else (if b < 49 then 4992586123103378294846444 else 5549664538124621395517850))))))

theorem alpha_row_730 : alphaRow 730 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 730 380000000000000000000000000 alphaValues730
  · intro b
    fin_cases b
    · exact alpha_part_730_0
    · exact alpha_part_730_1
    · exact alpha_part_730_2
    · exact alpha_part_730_3
    · exact alpha_part_730_4
    · exact alpha_part_730_5
    · exact alpha_part_730_6
    · exact alpha_part_730_7
    · exact alpha_part_730_8
    · exact alpha_part_730_9
    · exact alpha_part_730_10
    · exact alpha_part_730_11
    · exact alpha_part_730_12
    · exact alpha_part_730_13
    · exact alpha_part_730_14
    · exact alpha_part_730_15
    · exact alpha_part_730_16
    · exact alpha_part_730_17
    · exact alpha_part_730_18
    · exact alpha_part_730_19
    · exact alpha_part_730_20
    · exact alpha_part_730_21
    · exact alpha_part_730_22
    · exact alpha_part_730_23
    · exact alpha_part_730_24
    · exact alpha_part_730_25
    · exact alpha_part_730_26
    · exact alpha_part_730_27
    · exact alpha_part_730_28
    · exact alpha_part_730_29
    · exact alpha_part_730_30
    · exact alpha_part_730_31
    · exact alpha_part_730_32
    · exact alpha_part_730_33
    · exact alpha_part_730_34
    · exact alpha_part_730_35
    · exact alpha_part_730_36
    · exact alpha_part_730_37
    · exact alpha_part_730_38
    · exact alpha_part_730_39
    · exact alpha_part_730_40
    · exact alpha_part_730_41
    · exact alpha_part_730_42
    · exact alpha_part_730_43
    · exact alpha_part_730_44
    · exact alpha_part_730_45
    · exact alpha_part_730_46
    · exact alpha_part_730_47
    · exact alpha_part_730_48
    · exact alpha_part_730_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
