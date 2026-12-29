module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized900 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r490 col / rDen col % 65536) + 1205518428268554597672696 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r500 col / rDen col % 65536) + 1403830887625082232325120 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r510 col / rDen col % 65536) + 1195163900611880537225359 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r520 col / rDen col % 65536) + 1244567743676957131547239 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r530 col / rDen col % 65536) + 1302731985505035481931923 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r540 col / rDen col % 65536) + 1190111865039618783831872 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r550 col / rDen col % 65536) + 1305454985594076922071646 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r560 col / rDen col % 65536) + 1087967959953438546307480 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r570 col / rDen col % 65536) + 1159880086161418226001088 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r580 col / rDen col % 65536) + 1220779722623055919694464 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r590 col / rDen col % 65536) + 1060148766860431232458706 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r600 col / rDen col % 65536) + 1221569054869694624980316 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r610 col / rDen col % 65536) + 1213476718198276585766598 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r620 col / rDen col % 65536) + 1113131795587510961637072 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r630 col / rDen col % 65536) + 1147185167321170460358556 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r640 col / rDen col % 65536) + 1169601573143979817780488 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r650 col / rDen col % 65536) + 1291284389203471815000280 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r660 col / rDen col % 65536) + 1232906180252091320132224 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r670 col / rDen col % 65536) + 1262769217439481493749104 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r680 col / rDen col % 65536) + 1173990744680038360387972 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r690 col / rDen col % 65536) + 1209914002209447510273562 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r700 col / rDen col % 65536) + 1352651199815376744718248 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r710 col / rDen col % 65536) + 1187844197999529647957545 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r720 col / rDen col % 65536) + 1241189558090781903235821 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r730 col / rDen col % 65536) + 1147465725533026549396281 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r740 col / rDen col % 65536) + 1330199161321925419273258 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r750 col / rDen col % 65536) + 1135634515559723824617116 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r760 col / rDen col % 65536) + 1229143729554091237489152 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r770 col / rDen col % 65536) + 1070488448553042849653718 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r780 col / rDen col % 65536) + 1206934877738346727737464 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r790 col / rDen col % 65536) + 1152870741581271040740892 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r800 col / rDen col % 65536) + 1193691296341611225120288 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r810 col / rDen col % 65536) + 1205778518517048576542532 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r820 col / rDen col % 65536) + 1205454545309507725604320 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r830 col / rDen col % 65536) + 1338270200943613856268256 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r840 col / rDen col % 65536) + 1294749590096726378735836 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r850 col / rDen col % 65536) + 1106001806431337867280640 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r860 col / rDen col % 65536) + 1172375500237159157774924 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r870 col / rDen col % 65536) + 1250757630976086743758270 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r880 col / rDen col % 65536) + 1329839714799589453133488 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r890 col / rDen col % 65536) + 1166380494738333631517456 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r900 col / rDen col % 65536) + 1109926939081780048016776 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r910 col / rDen col % 65536) + 1314690784996329882782596 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r920 col / rDen col % 65536) + 1197283487156477883109920 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r930 col / rDen col % 65536) + 1321508822769552416935386 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r940 col / rDen col % 65536) + 1172537302040237542771794 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r950 col / rDen col % 65536) + 1217263750881855670465476 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r960 col / rDen col % 65536) + 1319887638600465829867384 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r970 col / rDen col % 65536) + 1185794792956246598925236 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177802687269731660352352001 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_900 (col : Nat) : specialized900 col = jrNat 900 col := by
  rfl

def alphaSpecial900 (b : Nat) : Nat :=
  sumNat (fun j => (specialized900 (20*b+j) - if 900 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_900 (b : Nat) : alphaPart 900 b = alphaSpecial900 b := by
  unfold alphaPart alphaSpecial900
  simp only [specialized_correct_900]

theorem alpha_part_900_0 : alphaPart 900 0 = 3676688148863558476044822 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_1 : alphaPart 900 1 = 5875293753207585514900573 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_2 : alphaPart 900 2 = 6447227822389471868097136 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_3 : alphaPart 900 3 = 5230859253056630847681072 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_4 : alphaPart 900 4 = 5551573490600581219238009 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_5 : alphaPart 900 5 = 5427763127411258035183089 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_6 : alphaPart 900 6 = 5433397016717125589059021 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_7 : alphaPart 900 7 = 7187450359263152050442260 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_8 : alphaPart 900 8 = 5658262196948872887742923 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_9 : alphaPart 900 9 = 4046493149944974820946464 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_10 : alphaPart 900 10 = 6374459839955716695563862 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_11 : alphaPart 900 11 = 6179093268906470815497812 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_12 : alphaPart 900 12 = 6233465437212881690149749 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_13 : alphaPart 900 13 = 6768920525958038582573645 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_14 : alphaPart 900 14 = 7485566800546434437579281 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_15 : alphaPart 900 15 = 7400175462423748142358255 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_16 : alphaPart 900 16 = 4999001115865317718661191 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_17 : alphaPart 900 17 = 5381354424533031694663362 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_18 : alphaPart 900 18 = 6179497615965141983042823 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_19 : alphaPart 900 19 = 4596832008567540465198955 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_20 : alphaPart 900 20 = 5063824383827517267078855 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_21 : alphaPart 900 21 = 7134992644885301270418077 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_22 : alphaPart 900 22 = 5693917253470134802547392 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_23 : alphaPart 900 23 = 5844914489356371761057750 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_24 : alphaPart 900 24 = 5300883172211988660422544 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_25 : alphaPart 900 25 = 5668969410703351573136449 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_26 : alphaPart 900 26 = 4199462309541568584351884 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_27 : alphaPart 900 27 = 6255946512403196971360854 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_28 : alphaPart 900 28 = 5528132106226593089625752 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_29 : alphaPart 900 29 = 7899752532210124558557489 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_30 : alphaPart 900 30 = 5507588250024462352350409 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_31 : alphaPart 900 31 = 4131000400662088111289706 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_32 : alphaPart 900 32 = 7394663965126316505517656 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_33 : alphaPart 900 33 = 5549947376349705643727261 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_34 : alphaPart 900 34 = 6015307772233455559408975 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_35 : alphaPart 900 35 = 5838062214026585161229891 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_36 : alphaPart 900 36 = 5879789000795532896784608 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_37 : alphaPart 900 37 = 6730169635275974350154597 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_38 : alphaPart 900 38 = 5071553451229067333579971 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_39 : alphaPart 900 39 = 5651888003211609469386425 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_40 : alphaPart 900 40 = 7926615725903598768464269 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_41 : alphaPart 900 41 = 5035785038486727205233469 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_42 : alphaPart 900 42 = 6730428303483472248283562 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_43 : alphaPart 900 43 = 5485273407094507991285325 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_44 : alphaPart 900 44 = 5302045006110108099223481 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_45 : alphaPart 900 45 = 5359171263129031368102948 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_46 : alphaPart 900 46 = 6368227004353518449400326 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_47 : alphaPart 900 47 = 5432875183239391664887016 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_48 : alphaPart 900 48 = 4596850872408774225463361 := by
  rw [alpha_special_eq_900]
  decide +kernel
theorem alpha_part_900_49 : alphaPart 900 49 = 5834146277595412630499791 := by
  rw [alpha_special_eq_900]
  decide +kernel

def alphaValues900 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3676688148863558476044822 else (if b < 2 then 5875293753207585514900573 else 6447227822389471868097136)) else (if b < 4 then 5230859253056630847681072 else (if b < 5 then 5551573490600581219238009 else 5427763127411258035183089))) else (if b < 9 then (if b < 7 then 5433397016717125589059021 else (if b < 8 then 7187450359263152050442260 else 5658262196948872887742923)) else (if b < 10 then 4046493149944974820946464 else (if b < 11 then 6374459839955716695563862 else 6179093268906470815497812)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6233465437212881690149749 else (if b < 14 then 6768920525958038582573645 else 7485566800546434437579281)) else (if b < 16 then 7400175462423748142358255 else (if b < 17 then 4999001115865317718661191 else 5381354424533031694663362))) else (if b < 21 then (if b < 19 then 6179497615965141983042823 else (if b < 20 then 4596832008567540465198955 else 5063824383827517267078855)) else (if b < 23 then (if b < 22 then 7134992644885301270418077 else 5693917253470134802547392) else (if b < 24 then 5844914489356371761057750 else 5300883172211988660422544))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5668969410703351573136449 else (if b < 27 then 4199462309541568584351884 else 6255946512403196971360854)) else (if b < 29 then 5528132106226593089625752 else (if b < 30 then 7899752532210124558557489 else 5507588250024462352350409))) else (if b < 34 then (if b < 32 then 4131000400662088111289706 else (if b < 33 then 7394663965126316505517656 else 5549947376349705643727261)) else (if b < 35 then 6015307772233455559408975 else (if b < 36 then 5838062214026585161229891 else 5879789000795532896784608)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6730169635275974350154597 else (if b < 39 then 5071553451229067333579971 else 5651888003211609469386425)) else (if b < 41 then 7926615725903598768464269 else (if b < 42 then 5035785038486727205233469 else 6730428303483472248283562))) else (if b < 46 then (if b < 44 then 5485273407094507991285325 else (if b < 45 then 5302045006110108099223481 else 5359171263129031368102948)) else (if b < 48 then (if b < 47 then 6368227004353518449400326 else 5432875183239391664887016) else (if b < 49 then 4596850872408774225463361 else 5834146277595412630499791))))))

theorem alpha_row_900 : alphaRow 900 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 900 380000000000000000000000000 alphaValues900
  · intro b
    fin_cases b
    · exact alpha_part_900_0
    · exact alpha_part_900_1
    · exact alpha_part_900_2
    · exact alpha_part_900_3
    · exact alpha_part_900_4
    · exact alpha_part_900_5
    · exact alpha_part_900_6
    · exact alpha_part_900_7
    · exact alpha_part_900_8
    · exact alpha_part_900_9
    · exact alpha_part_900_10
    · exact alpha_part_900_11
    · exact alpha_part_900_12
    · exact alpha_part_900_13
    · exact alpha_part_900_14
    · exact alpha_part_900_15
    · exact alpha_part_900_16
    · exact alpha_part_900_17
    · exact alpha_part_900_18
    · exact alpha_part_900_19
    · exact alpha_part_900_20
    · exact alpha_part_900_21
    · exact alpha_part_900_22
    · exact alpha_part_900_23
    · exact alpha_part_900_24
    · exact alpha_part_900_25
    · exact alpha_part_900_26
    · exact alpha_part_900_27
    · exact alpha_part_900_28
    · exact alpha_part_900_29
    · exact alpha_part_900_30
    · exact alpha_part_900_31
    · exact alpha_part_900_32
    · exact alpha_part_900_33
    · exact alpha_part_900_34
    · exact alpha_part_900_35
    · exact alpha_part_900_36
    · exact alpha_part_900_37
    · exact alpha_part_900_38
    · exact alpha_part_900_39
    · exact alpha_part_900_40
    · exact alpha_part_900_41
    · exact alpha_part_900_42
    · exact alpha_part_900_43
    · exact alpha_part_900_44
    · exact alpha_part_900_45
    · exact alpha_part_900_46
    · exact alpha_part_900_47
    · exact alpha_part_900_48
    · exact alpha_part_900_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
