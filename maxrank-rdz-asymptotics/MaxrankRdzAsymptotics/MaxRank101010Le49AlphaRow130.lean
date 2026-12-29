module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized130 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176823756473854869819603274 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_130 (col : Nat) : specialized130 col = jrNat 130 col := by
  rfl

def alphaSpecial130 (b : Nat) : Nat :=
  sumNat (fun j => (specialized130 (20*b+j) - if 130 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_130 (b : Nat) : alphaPart 130 b = alphaSpecial130 b := by
  unfold alphaPart alphaSpecial130
  simp only [specialized_correct_130]

theorem alpha_part_130_0 : alphaPart 130 0 = 5376759041459026664211184 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_1 : alphaPart 130 1 = 4856681786971826863005130 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_2 : alphaPart 130 2 = 4969155312209949923771106 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_3 : alphaPart 130 3 = 4464399780317652252753497 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_4 : alphaPart 130 4 = 5201346622538371511317481 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_5 : alphaPart 130 5 = 5421740894937725905791968 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_6 : alphaPart 130 6 = 5609424812076289215086838 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_7 : alphaPart 130 7 = 5035006768288530974123213 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_8 : alphaPart 130 8 = 5942147434253646018882084 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_9 : alphaPart 130 9 = 5656826127374250397544801 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_10 : alphaPart 130 10 = 5375961562485499980129774 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_11 : alphaPart 130 11 = 5193627169590318732707293 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_12 : alphaPart 130 12 = 6102342376389023745469774 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_13 : alphaPart 130 13 = 6909782347131271046260424 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_14 : alphaPart 130 14 = 5209075905566320600220797 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_15 : alphaPart 130 15 = 6151317363809959208193688 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_16 : alphaPart 130 16 = 4330614983242562581280293 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_17 : alphaPart 130 17 = 4171407914564684489711738 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_18 : alphaPart 130 18 = 5622755889504129023447441 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_19 : alphaPart 130 19 = 5538030150908693436194929 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_20 : alphaPart 130 20 = 3849521077369295916594373 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_21 : alphaPart 130 21 = 6704623766036754210160680 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_22 : alphaPart 130 22 = 5675513005613426712225491 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_23 : alphaPart 130 23 = 5269313170224802833687949 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_24 : alphaPart 130 24 = 4442375041449675534457458 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_25 : alphaPart 130 25 = 4952914458949856254182578 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_26 : alphaPart 130 26 = 4732275670915932987746823 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_27 : alphaPart 130 27 = 6016017725284131214433067 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_28 : alphaPart 130 28 = 5756553826998256418087454 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_29 : alphaPart 130 29 = 5768628807985156429771590 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_30 : alphaPart 130 30 = 4177342489939155216872418 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_31 : alphaPart 130 31 = 6205873343068495402685688 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_32 : alphaPart 130 32 = 6206704674135512901884002 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_33 : alphaPart 130 33 = 5282681282292222616167945 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_34 : alphaPart 130 34 = 5752892738023482704466657 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_35 : alphaPart 130 35 = 5099076980634340953982631 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_36 : alphaPart 130 36 = 5319623912656171757190605 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_37 : alphaPart 130 37 = 5906616418911700839428960 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_38 : alphaPart 130 38 = 5467291894303352911418955 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_39 : alphaPart 130 39 = 4242029216761597852168363 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_40 : alphaPart 130 40 = 4793054954250132958754406 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_41 : alphaPart 130 41 = 4875617300508973691096530 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_42 : alphaPart 130 42 = 4863441822727174022594854 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_43 : alphaPart 130 43 = 5954025676865414040935104 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_44 : alphaPart 130 44 = 5034235348406689461733753 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_45 : alphaPart 130 45 = 5580951225413669903091632 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_46 : alphaPart 130 46 = 5056533173338899009680103 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_47 : alphaPart 130 47 = 5810861306157720956512735 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_48 : alphaPart 130 48 = 5600936162628645566297313 := by
  rw [alpha_special_eq_130]
  decide +kernel
theorem alpha_part_130_49 : alphaPart 130 49 = 5636393620675932863978567 := by
  rw [alpha_special_eq_130]
  decide +kernel

def alphaValues130 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5376759041459026664211184 else (if b < 2 then 4856681786971826863005130 else 4969155312209949923771106)) else (if b < 4 then 4464399780317652252753497 else (if b < 5 then 5201346622538371511317481 else 5421740894937725905791968))) else (if b < 9 then (if b < 7 then 5609424812076289215086838 else (if b < 8 then 5035006768288530974123213 else 5942147434253646018882084)) else (if b < 10 then 5656826127374250397544801 else (if b < 11 then 5375961562485499980129774 else 5193627169590318732707293)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6102342376389023745469774 else (if b < 14 then 6909782347131271046260424 else 5209075905566320600220797)) else (if b < 16 then 6151317363809959208193688 else (if b < 17 then 4330614983242562581280293 else 4171407914564684489711738))) else (if b < 21 then (if b < 19 then 5622755889504129023447441 else (if b < 20 then 5538030150908693436194929 else 3849521077369295916594373)) else (if b < 23 then (if b < 22 then 6704623766036754210160680 else 5675513005613426712225491) else (if b < 24 then 5269313170224802833687949 else 4442375041449675534457458))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4952914458949856254182578 else (if b < 27 then 4732275670915932987746823 else 6016017725284131214433067)) else (if b < 29 then 5756553826998256418087454 else (if b < 30 then 5768628807985156429771590 else 4177342489939155216872418))) else (if b < 34 then (if b < 32 then 6205873343068495402685688 else (if b < 33 then 6206704674135512901884002 else 5282681282292222616167945)) else (if b < 35 then 5752892738023482704466657 else (if b < 36 then 5099076980634340953982631 else 5319623912656171757190605)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5906616418911700839428960 else (if b < 39 then 5467291894303352911418955 else 4242029216761597852168363)) else (if b < 41 then 4793054954250132958754406 else (if b < 42 then 4875617300508973691096530 else 4863441822727174022594854))) else (if b < 46 then (if b < 44 then 5954025676865414040935104 else (if b < 45 then 5034235348406689461733753 else 5580951225413669903091632)) else (if b < 48 then (if b < 47 then 5056533173338899009680103 else 5810861306157720956512735) else (if b < 49 then 5600936162628645566297313 else 5636393620675932863978567))))))

theorem alpha_row_130 : alphaRow 130 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 130 380000000000000000000000000 alphaValues130
  · intro b
    fin_cases b
    · exact alpha_part_130_0
    · exact alpha_part_130_1
    · exact alpha_part_130_2
    · exact alpha_part_130_3
    · exact alpha_part_130_4
    · exact alpha_part_130_5
    · exact alpha_part_130_6
    · exact alpha_part_130_7
    · exact alpha_part_130_8
    · exact alpha_part_130_9
    · exact alpha_part_130_10
    · exact alpha_part_130_11
    · exact alpha_part_130_12
    · exact alpha_part_130_13
    · exact alpha_part_130_14
    · exact alpha_part_130_15
    · exact alpha_part_130_16
    · exact alpha_part_130_17
    · exact alpha_part_130_18
    · exact alpha_part_130_19
    · exact alpha_part_130_20
    · exact alpha_part_130_21
    · exact alpha_part_130_22
    · exact alpha_part_130_23
    · exact alpha_part_130_24
    · exact alpha_part_130_25
    · exact alpha_part_130_26
    · exact alpha_part_130_27
    · exact alpha_part_130_28
    · exact alpha_part_130_29
    · exact alpha_part_130_30
    · exact alpha_part_130_31
    · exact alpha_part_130_32
    · exact alpha_part_130_33
    · exact alpha_part_130_34
    · exact alpha_part_130_35
    · exact alpha_part_130_36
    · exact alpha_part_130_37
    · exact alpha_part_130_38
    · exact alpha_part_130_39
    · exact alpha_part_130_40
    · exact alpha_part_130_41
    · exact alpha_part_130_42
    · exact alpha_part_130_43
    · exact alpha_part_130_44
    · exact alpha_part_130_45
    · exact alpha_part_130_46
    · exact alpha_part_130_47
    · exact alpha_part_130_48
    · exact alpha_part_130_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
