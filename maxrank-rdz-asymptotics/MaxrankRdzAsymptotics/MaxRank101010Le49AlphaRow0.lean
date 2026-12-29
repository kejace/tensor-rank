module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized0 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1343038029199169870764616 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r980 col / rDen col % 65536))) + (1254648600252274085113432 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r990 col / rDen col % 65536))) + (1201457760957528325767769 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1000 col / rDen col % 65536))) + (1280922495454584903232147 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1010 col / rDen col % 65536))) + (1264943659842447873815449 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1020 col / rDen col % 65536))) + (1192234237441883361685056 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1030 col / rDen col % 65536))) + (1162544480301629611566805 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1040 col / rDen col % 65536))) + (1179786202910160870073108 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1050 col / rDen col % 65536))) + (1073472888347473001126356 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1060 col / rDen col % 65536))) + (1214915767570086683970128 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1070 col / rDen col % 65536))) + (1174833976039225377442746 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1080 col / rDen col % 65536))) + (1192433170493375391207716 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1090 col / rDen col % 65536))) + (1228207328768062549018011 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1100 col / rDen col % 65536))) + (1369796787236285971736765 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1110 col / rDen col % 65536))) + (1100322923882868038103016 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1120 col / rDen col % 65536))) + (1121219558826022554249504 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1130 col / rDen col % 65536))) + (1170435595220434409854990 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1140 col / rDen col % 65536))) + (1199431390876262820274912 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1150 col / rDen col % 65536))) + (1319654648540504887147024 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1160 col / rDen col % 65536))) + (1179752895410989184805100 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1170 col / rDen col % 65536))) + (1206867013860807945362794 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1180 col / rDen col % 65536))) + (793684090016697056019528 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1190 col / rDen col % 65536))) + (1222303488696294563791215 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1200 col / rDen col % 65536))) + (1182608338832343413458104 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1210 col / rDen col % 65536))) + (1180184148704030606802361 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1220 col / rDen col % 65536))) + (1241082378557017858800634 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1230 col / rDen col % 65536))) + (1241209739453604132320648 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1240 col / rDen col % 65536))) + (1201052844885018687149095 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1250 col / rDen col % 65536))) + (1157213833403754467749166 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1260 col / rDen col % 65536))) + (1209767148094870779828488 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1270 col / rDen col % 65536))) + (1152237762945260399352229 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1280 col / rDen col % 65536))) + (1204164404293282756012574 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1290 col / rDen col % 65536))) + (1197722715187467786089752 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1300 col / rDen col % 65536))) + (1281984024271197611362354 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1310 col / rDen col % 65536))) + (1131224499490436801493280 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1320 col / rDen col % 65536))) + (1171855420857696165632088 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1330 col / rDen col % 65536))) + (1215142754114315007280128 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1340 col / rDen col % 65536))) + (1099370516692202183441409 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1350 col / rDen col % 65536))) + (1524382253368472221431133 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1360 col / rDen col % 65536))) + (784080427709267727829792 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1370 col / rDen col % 65536))) + (1185857951009570890633446 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1380 col / rDen col % 65536))) + (1202049225015675000343168 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1390 col / rDen col % 65536))) + (811386480310202309172519 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1400 col / rDen col % 65536))) + (1219595201117350473106006 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1410 col / rDen col % 65536))) + (1275919152113481160808734 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1420 col / rDen col % 65536))) + (1130819100189223500406770 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1430 col / rDen col % 65536))) + (1204840231220278807040443 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1440 col / rDen col % 65536))) + (1157180324463011694943444 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1450 col / rDen col % 65536))) + (1358411390348590813875096 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177512731892228919824192117 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_0 (col : Nat) : specialized0 col = jrNat 0 col := by
  rfl

def alphaSpecial0 (b : Nat) : Nat :=
  sumNat (fun j => (specialized0 (20*b+j) - if 0 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_0 (b : Nat) : alphaPart 0 b = alphaSpecial0 b := by
  unfold alphaPart alphaSpecial0
  simp only [specialized_correct_0]

theorem alpha_part_0_0 : alphaPart 0 0 = 5763206809822362327488550 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_1 : alphaPart 0 1 = 7979649384899990644634467 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_2 : alphaPart 0 2 = 7148107162411468104304882 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_3 : alphaPart 0 3 = 5407782278007842116297437 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_4 : alphaPart 0 4 = 5859327984946825226498366 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_5 : alphaPart 0 5 = 6487875362864192798553932 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_6 : alphaPart 0 6 = 6722495576883218684272526 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_7 : alphaPart 0 7 = 4839018671908771883451303 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_8 : alphaPart 0 8 = 6703461556015561531279399 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_9 : alphaPart 0 9 = 6814913716776646839964844 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_10 : alphaPart 0 10 = 4937296937271952559588749 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_11 : alphaPart 0 11 = 5680037236736207183814704 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_12 : alphaPart 0 12 = 6681685114073687576259567 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_13 : alphaPart 0 13 = 7649649965688867354118036 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_14 : alphaPart 0 14 = 4688197421827383043370501 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_15 : alphaPart 0 15 = 6476078979319890469119630 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_16 : alphaPart 0 16 = 4734789928934081416378209 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_17 : alphaPart 0 17 = 6422999996710450196884620 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_18 : alphaPart 0 18 = 4298907722869926342847564 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_19 : alphaPart 0 19 = 6881001689063051758142414 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_20 : alphaPart 0 20 = 5191237889508934004527587 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_21 : alphaPart 0 21 = 5109391497373385305532602 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_22 : alphaPart 0 22 = 6021758480950040544496846 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_23 : alphaPart 0 23 = 6987625825343660427338308 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_24 : alphaPart 0 24 = 6450416141497070246249578 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_25 : alphaPart 0 25 = 6291788292839277584899723 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_26 : alphaPart 0 26 = 5426482878942552895508472 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_27 : alphaPart 0 27 = 7408298363382203575718057 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_28 : alphaPart 0 28 = 7090337562882120375308411 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_29 : alphaPart 0 29 = 7176116122365320447901967 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_30 : alphaPart 0 30 = 3884157167560375916313244 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_31 : alphaPart 0 31 = 7533402753863957540373961 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_32 : alphaPart 0 32 = 5237718259720621206683009 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_33 : alphaPart 0 33 = 3233786365178589195237680 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_34 : alphaPart 0 34 = 5876915491483204317551633 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_35 : alphaPart 0 35 = 6549012885930380902456519 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_36 : alphaPart 0 36 = 3813317905803358140561212 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_37 : alphaPart 0 37 = 5859921404382686353446177 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_38 : alphaPart 0 38 = 6091423890775425488049920 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_39 : alphaPart 0 39 = 4343205782559700957007154 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_40 : alphaPart 0 40 = 5590397308662620641001135 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_41 : alphaPart 0 41 = 6336881542449302900213419 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_42 : alphaPart 0 42 = 5102384154597200862854392 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_43 : alphaPart 0 43 = 5249060667051938284195024 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_44 : alphaPart 0 44 = 6024511483023206467352410 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_45 : alphaPart 0 45 = 6192109475410437701361445 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_46 : alphaPart 0 46 = 5529874783141815169275350 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_47 : alphaPart 0 47 = 5390872391769611414700460 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_48 : alphaPart 0 48 = 6060010650386957947733928 := by
  rw [alpha_special_eq_0]
  decide +kernel
theorem alpha_part_0_49 : alphaPart 0 49 = 9155592441909067215513884 := by
  rw [alpha_special_eq_0]
  decide +kernel

def alphaValues0 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5763206809822362327488550 else (if b < 2 then 7979649384899990644634467 else 7148107162411468104304882)) else (if b < 4 then 5407782278007842116297437 else (if b < 5 then 5859327984946825226498366 else 6487875362864192798553932))) else (if b < 9 then (if b < 7 then 6722495576883218684272526 else (if b < 8 then 4839018671908771883451303 else 6703461556015561531279399)) else (if b < 10 then 6814913716776646839964844 else (if b < 11 then 4937296937271952559588749 else 5680037236736207183814704)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6681685114073687576259567 else (if b < 14 then 7649649965688867354118036 else 4688197421827383043370501)) else (if b < 16 then 6476078979319890469119630 else (if b < 17 then 4734789928934081416378209 else 6422999996710450196884620))) else (if b < 21 then (if b < 19 then 4298907722869926342847564 else (if b < 20 then 6881001689063051758142414 else 5191237889508934004527587)) else (if b < 23 then (if b < 22 then 5109391497373385305532602 else 6021758480950040544496846) else (if b < 24 then 6987625825343660427338308 else 6450416141497070246249578))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6291788292839277584899723 else (if b < 27 then 5426482878942552895508472 else 7408298363382203575718057)) else (if b < 29 then 7090337562882120375308411 else (if b < 30 then 7176116122365320447901967 else 3884157167560375916313244))) else (if b < 34 then (if b < 32 then 7533402753863957540373961 else (if b < 33 then 5237718259720621206683009 else 3233786365178589195237680)) else (if b < 35 then 5876915491483204317551633 else (if b < 36 then 6549012885930380902456519 else 3813317905803358140561212)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5859921404382686353446177 else (if b < 39 then 6091423890775425488049920 else 4343205782559700957007154)) else (if b < 41 then 5590397308662620641001135 else (if b < 42 then 6336881542449302900213419 else 5102384154597200862854392))) else (if b < 46 then (if b < 44 then 5249060667051938284195024 else (if b < 45 then 6024511483023206467352410 else 6192109475410437701361445)) else (if b < 48 then (if b < 47 then 5529874783141815169275350 else 5390872391769611414700460) else (if b < 49 then 6060010650386957947733928 else 9155592441909067215513884))))))

theorem alpha_row_0 : alphaRow 0 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 0 380000000000000000000000000 alphaValues0
  · intro b
    fin_cases b
    · exact alpha_part_0_0
    · exact alpha_part_0_1
    · exact alpha_part_0_2
    · exact alpha_part_0_3
    · exact alpha_part_0_4
    · exact alpha_part_0_5
    · exact alpha_part_0_6
    · exact alpha_part_0_7
    · exact alpha_part_0_8
    · exact alpha_part_0_9
    · exact alpha_part_0_10
    · exact alpha_part_0_11
    · exact alpha_part_0_12
    · exact alpha_part_0_13
    · exact alpha_part_0_14
    · exact alpha_part_0_15
    · exact alpha_part_0_16
    · exact alpha_part_0_17
    · exact alpha_part_0_18
    · exact alpha_part_0_19
    · exact alpha_part_0_20
    · exact alpha_part_0_21
    · exact alpha_part_0_22
    · exact alpha_part_0_23
    · exact alpha_part_0_24
    · exact alpha_part_0_25
    · exact alpha_part_0_26
    · exact alpha_part_0_27
    · exact alpha_part_0_28
    · exact alpha_part_0_29
    · exact alpha_part_0_30
    · exact alpha_part_0_31
    · exact alpha_part_0_32
    · exact alpha_part_0_33
    · exact alpha_part_0_34
    · exact alpha_part_0_35
    · exact alpha_part_0_36
    · exact alpha_part_0_37
    · exact alpha_part_0_38
    · exact alpha_part_0_39
    · exact alpha_part_0_40
    · exact alpha_part_0_41
    · exact alpha_part_0_42
    · exact alpha_part_0_43
    · exact alpha_part_0_44
    · exact alpha_part_0_45
    · exact alpha_part_0_46
    · exact alpha_part_0_47
    · exact alpha_part_0_48
    · exact alpha_part_0_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
