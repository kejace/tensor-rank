module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized200 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176924061544537225674989744 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_200 (col : Nat) : specialized200 col = jrNat 200 col := by
  rfl

def alphaSpecial200 (b : Nat) : Nat :=
  sumNat (fun j => (specialized200 (20*b+j) - if 200 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_200 (b : Nat) : alphaPart 200 b = alphaSpecial200 b := by
  unfold alphaPart alphaSpecial200
  simp only [specialized_correct_200]

theorem alpha_part_200_0 : alphaPart 200 0 = 5341871867423211409339654 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_1 : alphaPart 200 1 = 6351603575793324505469661 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_2 : alphaPart 200 2 = 6901733746585503095940454 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_3 : alphaPart 200 3 = 5868264620269548218086911 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_4 : alphaPart 200 4 = 7525685800364577918393125 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_5 : alphaPart 200 5 = 8041417614464653128168608 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_6 : alphaPart 200 6 = 5457376482338679563505573 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_7 : alphaPart 200 7 = 6315570894761494787526521 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_8 : alphaPart 200 8 = 7077473280222583487370982 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_9 : alphaPart 200 9 = 5300797272588309591174758 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_10 : alphaPart 200 10 = 6787636051883115169966463 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_11 : alphaPart 200 11 = 7279058742304879856673647 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_12 : alphaPart 200 12 = 5800363944138456373593246 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_13 : alphaPart 200 13 = 6306991363510458906131905 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_14 : alphaPart 200 14 = 6086472276208008007947919 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_15 : alphaPart 200 15 = 5978707376713893937554354 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_16 : alphaPart 200 16 = 7328687178023196440201211 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_17 : alphaPart 200 17 = 7058910594117198131284204 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_18 : alphaPart 200 18 = 8458214687364680869540929 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_19 : alphaPart 200 19 = 6462031969926031649179328 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_20 : alphaPart 200 20 = 7596328301653605853166669 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_21 : alphaPart 200 21 = 6567882764573340616481801 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_22 : alphaPart 200 22 = 5291741323554890941928430 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_23 : alphaPart 200 23 = 5087687139744553610591941 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_24 : alphaPart 200 24 = 6420033258204430002682937 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_25 : alphaPart 200 25 = 7458628651266916845181245 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_26 : alphaPart 200 26 = 8509267070792151416163628 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_27 : alphaPart 200 27 = 5330752165886152798276714 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_28 : alphaPart 200 28 = 5777747054073074065251422 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_29 : alphaPart 200 29 = 6471017555411653980487483 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_30 : alphaPart 200 30 = 7258974981986243880155759 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_31 : alphaPart 200 31 = 7526564466981055442054002 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_32 : alphaPart 200 32 = 5308241471553352596846367 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_33 : alphaPart 200 33 = 7625823959553938686603618 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_34 : alphaPart 200 34 = 7524764531673181757680273 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_35 : alphaPart 200 35 = 8791773761924416427195973 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_36 : alphaPart 200 36 = 6379358997977438596751303 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_37 : alphaPart 200 37 = 7593193333619332564012860 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_38 : alphaPart 200 38 = 8391776517710877197534529 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_39 : alphaPart 200 39 = 6525872056983616845225458 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_40 : alphaPart 200 40 = 5918159314974772537676051 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_41 : alphaPart 200 41 = 9282755476203400512560139 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_42 : alphaPart 200 42 = 7348245294655475117842392 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_43 : alphaPart 200 43 = 8902478634025785000680619 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_44 : alphaPart 200 44 = 4777158923201848878943486 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_45 : alphaPart 200 45 = 9538721746636484196159181 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_46 : alphaPart 200 46 = 6081113883558500556623308 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_47 : alphaPart 200 47 = 7792917431169378131704921 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_48 : alphaPart 200 48 = 6681232519913529130553369 := by
  rw [alpha_special_eq_200]
  decide +kernel
theorem alpha_part_200_49 : alphaPart 200 49 = 5176034625952995884843821 := by
  rw [alpha_special_eq_200]
  decide +kernel

def alphaValues200 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5341871867423211409339654 else (if b < 2 then 6351603575793324505469661 else 6901733746585503095940454)) else (if b < 4 then 5868264620269548218086911 else (if b < 5 then 7525685800364577918393125 else 8041417614464653128168608))) else (if b < 9 then (if b < 7 then 5457376482338679563505573 else (if b < 8 then 6315570894761494787526521 else 7077473280222583487370982)) else (if b < 10 then 5300797272588309591174758 else (if b < 11 then 6787636051883115169966463 else 7279058742304879856673647)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5800363944138456373593246 else (if b < 14 then 6306991363510458906131905 else 6086472276208008007947919)) else (if b < 16 then 5978707376713893937554354 else (if b < 17 then 7328687178023196440201211 else 7058910594117198131284204))) else (if b < 21 then (if b < 19 then 8458214687364680869540929 else (if b < 20 then 6462031969926031649179328 else 7596328301653605853166669)) else (if b < 23 then (if b < 22 then 6567882764573340616481801 else 5291741323554890941928430) else (if b < 24 then 5087687139744553610591941 else 6420033258204430002682937))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7458628651266916845181245 else (if b < 27 then 8509267070792151416163628 else 5330752165886152798276714)) else (if b < 29 then 5777747054073074065251422 else (if b < 30 then 6471017555411653980487483 else 7258974981986243880155759))) else (if b < 34 then (if b < 32 then 7526564466981055442054002 else (if b < 33 then 5308241471553352596846367 else 7625823959553938686603618)) else (if b < 35 then 7524764531673181757680273 else (if b < 36 then 8791773761924416427195973 else 6379358997977438596751303)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7593193333619332564012860 else (if b < 39 then 8391776517710877197534529 else 6525872056983616845225458)) else (if b < 41 then 5918159314974772537676051 else (if b < 42 then 9282755476203400512560139 else 7348245294655475117842392))) else (if b < 46 then (if b < 44 then 8902478634025785000680619 else (if b < 45 then 4777158923201848878943486 else 9538721746636484196159181)) else (if b < 48 then (if b < 47 then 6081113883558500556623308 else 7792917431169378131704921) else (if b < 49 then 6681232519913529130553369 else 5176034625952995884843821))))))

theorem alpha_row_200 : alphaRow 200 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 200 380000000000000000000000000 alphaValues200
  · intro b
    fin_cases b
    · exact alpha_part_200_0
    · exact alpha_part_200_1
    · exact alpha_part_200_2
    · exact alpha_part_200_3
    · exact alpha_part_200_4
    · exact alpha_part_200_5
    · exact alpha_part_200_6
    · exact alpha_part_200_7
    · exact alpha_part_200_8
    · exact alpha_part_200_9
    · exact alpha_part_200_10
    · exact alpha_part_200_11
    · exact alpha_part_200_12
    · exact alpha_part_200_13
    · exact alpha_part_200_14
    · exact alpha_part_200_15
    · exact alpha_part_200_16
    · exact alpha_part_200_17
    · exact alpha_part_200_18
    · exact alpha_part_200_19
    · exact alpha_part_200_20
    · exact alpha_part_200_21
    · exact alpha_part_200_22
    · exact alpha_part_200_23
    · exact alpha_part_200_24
    · exact alpha_part_200_25
    · exact alpha_part_200_26
    · exact alpha_part_200_27
    · exact alpha_part_200_28
    · exact alpha_part_200_29
    · exact alpha_part_200_30
    · exact alpha_part_200_31
    · exact alpha_part_200_32
    · exact alpha_part_200_33
    · exact alpha_part_200_34
    · exact alpha_part_200_35
    · exact alpha_part_200_36
    · exact alpha_part_200_37
    · exact alpha_part_200_38
    · exact alpha_part_200_39
    · exact alpha_part_200_40
    · exact alpha_part_200_41
    · exact alpha_part_200_42
    · exact alpha_part_200_43
    · exact alpha_part_200_44
    · exact alpha_part_200_45
    · exact alpha_part_200_46
    · exact alpha_part_200_47
    · exact alpha_part_200_48
    · exact alpha_part_200_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
