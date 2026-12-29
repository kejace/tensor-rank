module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized100 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175540847883413367794887847 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_100 (col : Nat) : specialized100 col = jrNat 100 col := by
  rfl

def alphaSpecial100 (b : Nat) : Nat :=
  sumNat (fun j => (specialized100 (20*b+j) - if 100 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_100 (b : Nat) : alphaPart 100 b = alphaSpecial100 b := by
  unfold alphaPart alphaSpecial100
  simp only [specialized_correct_100]

theorem alpha_part_100_0 : alphaPart 100 0 = 6037442138587031314971976 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_1 : alphaPart 100 1 = 5077653719791609889900175 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_2 : alphaPart 100 2 = 6791040663928831480089111 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_3 : alphaPart 100 3 = 5592561040597310021202515 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_4 : alphaPart 100 4 = 5610560540168981245149443 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_5 : alphaPart 100 5 = 6900303209428542419076192 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_6 : alphaPart 100 6 = 9264093789007555535499851 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_7 : alphaPart 100 7 = 8910093977842640414337362 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_8 : alphaPart 100 8 = 5965788223026030816741173 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_9 : alphaPart 100 9 = 7581111860087279638736579 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_10 : alphaPart 100 10 = 6916761410847571427099825 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_11 : alphaPart 100 11 = 7000536361808770185405569 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_12 : alphaPart 100 12 = 5375816735281190010005418 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_13 : alphaPart 100 13 = 6111083806681255887766770 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_14 : alphaPart 100 14 = 7092451471716180259157542 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_15 : alphaPart 100 15 = 6451113122252570544634121 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_16 : alphaPart 100 16 = 7012263401690810900074788 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_17 : alphaPart 100 17 = 5383782980927966939061894 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_18 : alphaPart 100 18 = 5798041325443381070020556 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_19 : alphaPart 100 19 = 7596709179095053502563585 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_20 : alphaPart 100 20 = 6437181273773365228298398 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_21 : alphaPart 100 21 = 7248233143429429075937357 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_22 : alphaPart 100 22 = 6271711410058710896767799 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_23 : alphaPart 100 23 = 5124767336020982804445872 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_24 : alphaPart 100 24 = 5856804323040112813644766 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_25 : alphaPart 100 25 = 7376974967404854036116504 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_26 : alphaPart 100 26 = 6087931266131769603670922 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_27 : alphaPart 100 27 = 6226483042854081708965904 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_28 : alphaPart 100 28 = 7194979409315970829680000 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_29 : alphaPart 100 29 = 5048361476629332292635670 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_30 : alphaPart 100 30 = 5285151099129036612249315 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_31 : alphaPart 100 31 = 5418465857467402341586293 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_32 : alphaPart 100 32 = 4809824296607077976346369 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_33 : alphaPart 100 33 = 6779504167098447594722824 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_34 : alphaPart 100 34 = 6519435483953946802631713 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_35 : alphaPart 100 35 = 8017304813707040579805303 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_36 : alphaPart 100 36 = 5594682076775931740544466 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_37 : alphaPart 100 37 = 7497689360906019557006101 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_38 : alphaPart 100 38 = 4981185443330924959676873 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_39 : alphaPart 100 39 = 4841830375371119853531387 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_40 : alphaPart 100 40 = 6406589937598342312066859 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_41 : alphaPart 100 41 = 7876111862384974692354120 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_42 : alphaPart 100 42 = 5038773970068142383766854 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_43 : alphaPart 100 43 = 5195987266871860000240960 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_44 : alphaPart 100 44 = 4340343437735581166210249 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_45 : alphaPart 100 45 = 6207989100411042923616654 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_46 : alphaPart 100 46 = 8573299523305283134588137 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_47 : alphaPart 100 47 = 6383496683207836106027821 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_48 : alphaPart 100 48 = 5604837675113806573063368 := by
  rw [alpha_special_eq_100]
  decide +kernel
theorem alpha_part_100_49 : alphaPart 100 49 = 6344755168810503415806962 := by
  rw [alpha_special_eq_100]
  decide +kernel

def alphaValues100 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6037442138587031314971976 else (if b < 2 then 5077653719791609889900175 else 6791040663928831480089111)) else (if b < 4 then 5592561040597310021202515 else (if b < 5 then 5610560540168981245149443 else 6900303209428542419076192))) else (if b < 9 then (if b < 7 then 9264093789007555535499851 else (if b < 8 then 8910093977842640414337362 else 5965788223026030816741173)) else (if b < 10 then 7581111860087279638736579 else (if b < 11 then 6916761410847571427099825 else 7000536361808770185405569)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5375816735281190010005418 else (if b < 14 then 6111083806681255887766770 else 7092451471716180259157542)) else (if b < 16 then 6451113122252570544634121 else (if b < 17 then 7012263401690810900074788 else 5383782980927966939061894))) else (if b < 21 then (if b < 19 then 5798041325443381070020556 else (if b < 20 then 7596709179095053502563585 else 6437181273773365228298398)) else (if b < 23 then (if b < 22 then 7248233143429429075937357 else 6271711410058710896767799) else (if b < 24 then 5124767336020982804445872 else 5856804323040112813644766))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7376974967404854036116504 else (if b < 27 then 6087931266131769603670922 else 6226483042854081708965904)) else (if b < 29 then 7194979409315970829680000 else (if b < 30 then 5048361476629332292635670 else 5285151099129036612249315))) else (if b < 34 then (if b < 32 then 5418465857467402341586293 else (if b < 33 then 4809824296607077976346369 else 6779504167098447594722824)) else (if b < 35 then 6519435483953946802631713 else (if b < 36 then 8017304813707040579805303 else 5594682076775931740544466)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7497689360906019557006101 else (if b < 39 then 4981185443330924959676873 else 4841830375371119853531387)) else (if b < 41 then 6406589937598342312066859 else (if b < 42 then 7876111862384974692354120 else 5038773970068142383766854))) else (if b < 46 then (if b < 44 then 5195987266871860000240960 else (if b < 45 then 4340343437735581166210249 else 6207989100411042923616654)) else (if b < 48 then (if b < 47 then 8573299523305283134588137 else 6383496683207836106027821) else (if b < 49 then 5604837675113806573063368 else 6344755168810503415806962))))))

theorem alpha_row_100 : alphaRow 100 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 100 380000000000000000000000000 alphaValues100
  · intro b
    fin_cases b
    · exact alpha_part_100_0
    · exact alpha_part_100_1
    · exact alpha_part_100_2
    · exact alpha_part_100_3
    · exact alpha_part_100_4
    · exact alpha_part_100_5
    · exact alpha_part_100_6
    · exact alpha_part_100_7
    · exact alpha_part_100_8
    · exact alpha_part_100_9
    · exact alpha_part_100_10
    · exact alpha_part_100_11
    · exact alpha_part_100_12
    · exact alpha_part_100_13
    · exact alpha_part_100_14
    · exact alpha_part_100_15
    · exact alpha_part_100_16
    · exact alpha_part_100_17
    · exact alpha_part_100_18
    · exact alpha_part_100_19
    · exact alpha_part_100_20
    · exact alpha_part_100_21
    · exact alpha_part_100_22
    · exact alpha_part_100_23
    · exact alpha_part_100_24
    · exact alpha_part_100_25
    · exact alpha_part_100_26
    · exact alpha_part_100_27
    · exact alpha_part_100_28
    · exact alpha_part_100_29
    · exact alpha_part_100_30
    · exact alpha_part_100_31
    · exact alpha_part_100_32
    · exact alpha_part_100_33
    · exact alpha_part_100_34
    · exact alpha_part_100_35
    · exact alpha_part_100_36
    · exact alpha_part_100_37
    · exact alpha_part_100_38
    · exact alpha_part_100_39
    · exact alpha_part_100_40
    · exact alpha_part_100_41
    · exact alpha_part_100_42
    · exact alpha_part_100_43
    · exact alpha_part_100_44
    · exact alpha_part_100_45
    · exact alpha_part_100_46
    · exact alpha_part_100_47
    · exact alpha_part_100_48
    · exact alpha_part_100_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
