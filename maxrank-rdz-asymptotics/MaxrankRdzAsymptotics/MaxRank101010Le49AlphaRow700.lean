module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized700 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177903261561458913735054668 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_700 (col : Nat) : specialized700 col = jrNat 700 col := by
  rfl

def alphaSpecial700 (b : Nat) : Nat :=
  sumNat (fun j => (specialized700 (20*b+j) - if 700 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_700 (b : Nat) : alphaPart 700 b = alphaSpecial700 b := by
  unfold alphaPart alphaSpecial700
  simp only [specialized_correct_700]

theorem alpha_part_700_0 : alphaPart 700 0 = 5639376114776745180868605 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_1 : alphaPart 700 1 = 5009527064734854399592943 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_2 : alphaPart 700 2 = 5319006393215159680804876 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_3 : alphaPart 700 3 = 5215053395836659047110885 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_4 : alphaPart 700 4 = 5599766640561876233009116 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_5 : alphaPart 700 5 = 5387031554108678266766576 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_6 : alphaPart 700 6 = 4750736665109286179943453 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_7 : alphaPart 700 7 = 3979835893041900963070363 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_8 : alphaPart 700 8 = 6582155808229905498724858 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_9 : alphaPart 700 9 = 5450227254087676976460958 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_10 : alphaPart 700 10 = 6101660542221884562711038 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_11 : alphaPart 700 11 = 6979520511975928460546570 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_12 : alphaPart 700 12 = 7168829613141930237444246 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_13 : alphaPart 700 13 = 5410498133939575688144687 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_14 : alphaPart 700 14 = 4136906390856033638102001 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_15 : alphaPart 700 15 = 4412386047825254506064873 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_16 : alphaPart 700 16 = 6041161120835594584767762 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_17 : alphaPart 700 17 = 5148020207627310221719653 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_18 : alphaPart 700 18 = 6820144998584553208635804 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_19 : alphaPart 700 19 = 5693438498690748045351728 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_20 : alphaPart 700 20 = 8213349520800646414058381 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_21 : alphaPart 700 21 = 5647388816477898469158590 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_22 : alphaPart 700 22 = 6056329143667448876096619 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_23 : alphaPart 700 23 = 5536130685585606545338690 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_24 : alphaPart 700 24 = 7252059983655515817653516 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_25 : alphaPart 700 25 = 6297181894653530296947765 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_26 : alphaPart 700 26 = 7539738493553968359930895 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_27 : alphaPart 700 27 = 4930932015518364294568706 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_28 : alphaPart 700 28 = 5593770150562980689104944 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_29 : alphaPart 700 29 = 5776834800441961942658925 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_30 : alphaPart 700 30 = 5750787519051937363056706 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_31 : alphaPart 700 31 = 5913619750043634302160471 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_32 : alphaPart 700 32 = 6231899431359005458166182 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_33 : alphaPart 700 33 = 6237068808474519074627593 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_34 : alphaPart 700 34 = 5394213962423308348478585 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_35 : alphaPart 700 35 = 7006211625649575811661987 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_36 : alphaPart 700 36 = 8210464500342129647743478 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_37 : alphaPart 700 37 = 6477042804184365401870367 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_38 : alphaPart 700 38 = 6995707300481504654025525 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_39 : alphaPart 700 39 = 5502767236923786906666232 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_40 : alphaPart 700 40 = 5075311594770724256934787 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_41 : alphaPart 700 41 = 5442237157787412847310122 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_42 : alphaPart 700 42 = 6160480414817557876377873 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_43 : alphaPart 700 43 = 6891430364793369560335216 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_44 : alphaPart 700 44 = 6197345212903728460331896 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_45 : alphaPart 700 45 = 7426678243139590278115108 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_46 : alphaPart 700 46 = 5421276769937112625752618 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_47 : alphaPart 700 47 = 6189510514150357656220071 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_48 : alphaPart 700 48 = 4904087418617760515502402 := by
  rw [alpha_special_eq_700]
  decide +kernel
theorem alpha_part_700_49 : alphaPart 700 49 = 6957627321965175852076393 := by
  rw [alpha_special_eq_700]
  decide +kernel

def alphaValues700 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5639376114776745180868605 else (if b < 2 then 5009527064734854399592943 else 5319006393215159680804876)) else (if b < 4 then 5215053395836659047110885 else (if b < 5 then 5599766640561876233009116 else 5387031554108678266766576))) else (if b < 9 then (if b < 7 then 4750736665109286179943453 else (if b < 8 then 3979835893041900963070363 else 6582155808229905498724858)) else (if b < 10 then 5450227254087676976460958 else (if b < 11 then 6101660542221884562711038 else 6979520511975928460546570)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7168829613141930237444246 else (if b < 14 then 5410498133939575688144687 else 4136906390856033638102001)) else (if b < 16 then 4412386047825254506064873 else (if b < 17 then 6041161120835594584767762 else 5148020207627310221719653))) else (if b < 21 then (if b < 19 then 6820144998584553208635804 else (if b < 20 then 5693438498690748045351728 else 8213349520800646414058381)) else (if b < 23 then (if b < 22 then 5647388816477898469158590 else 6056329143667448876096619) else (if b < 24 then 5536130685585606545338690 else 7252059983655515817653516))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6297181894653530296947765 else (if b < 27 then 7539738493553968359930895 else 4930932015518364294568706)) else (if b < 29 then 5593770150562980689104944 else (if b < 30 then 5776834800441961942658925 else 5750787519051937363056706))) else (if b < 34 then (if b < 32 then 5913619750043634302160471 else (if b < 33 then 6231899431359005458166182 else 6237068808474519074627593)) else (if b < 35 then 5394213962423308348478585 else (if b < 36 then 7006211625649575811661987 else 8210464500342129647743478)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6477042804184365401870367 else (if b < 39 then 6995707300481504654025525 else 5502767236923786906666232)) else (if b < 41 then 5075311594770724256934787 else (if b < 42 then 5442237157787412847310122 else 6160480414817557876377873))) else (if b < 46 then (if b < 44 then 6891430364793369560335216 else (if b < 45 then 6197345212903728460331896 else 7426678243139590278115108)) else (if b < 48 then (if b < 47 then 5421276769937112625752618 else 6189510514150357656220071) else (if b < 49 then 4904087418617760515502402 else 6957627321965175852076393))))))

theorem alpha_row_700 : alphaRow 700 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 700 380000000000000000000000000 alphaValues700
  · intro b
    fin_cases b
    · exact alpha_part_700_0
    · exact alpha_part_700_1
    · exact alpha_part_700_2
    · exact alpha_part_700_3
    · exact alpha_part_700_4
    · exact alpha_part_700_5
    · exact alpha_part_700_6
    · exact alpha_part_700_7
    · exact alpha_part_700_8
    · exact alpha_part_700_9
    · exact alpha_part_700_10
    · exact alpha_part_700_11
    · exact alpha_part_700_12
    · exact alpha_part_700_13
    · exact alpha_part_700_14
    · exact alpha_part_700_15
    · exact alpha_part_700_16
    · exact alpha_part_700_17
    · exact alpha_part_700_18
    · exact alpha_part_700_19
    · exact alpha_part_700_20
    · exact alpha_part_700_21
    · exact alpha_part_700_22
    · exact alpha_part_700_23
    · exact alpha_part_700_24
    · exact alpha_part_700_25
    · exact alpha_part_700_26
    · exact alpha_part_700_27
    · exact alpha_part_700_28
    · exact alpha_part_700_29
    · exact alpha_part_700_30
    · exact alpha_part_700_31
    · exact alpha_part_700_32
    · exact alpha_part_700_33
    · exact alpha_part_700_34
    · exact alpha_part_700_35
    · exact alpha_part_700_36
    · exact alpha_part_700_37
    · exact alpha_part_700_38
    · exact alpha_part_700_39
    · exact alpha_part_700_40
    · exact alpha_part_700_41
    · exact alpha_part_700_42
    · exact alpha_part_700_43
    · exact alpha_part_700_44
    · exact alpha_part_700_45
    · exact alpha_part_700_46
    · exact alpha_part_700_47
    · exact alpha_part_700_48
    · exact alpha_part_700_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
