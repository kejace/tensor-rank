module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized3 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176891229837388644607640509 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_3 (col : Nat) : specialized3 col = jrNat 3 col := by
  rfl

def alphaSpecial3 (b : Nat) : Nat :=
  sumNat (fun j => (specialized3 (20*b+j) - if 3 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_3 (b : Nat) : alphaPart 3 b = alphaSpecial3 b := by
  unfold alphaPart alphaSpecial3
  simp only [specialized_correct_3]

theorem alpha_part_3_0 : alphaPart 3 0 = 4118591857888640583450941 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_1 : alphaPart 3 1 = 6001893791198361632020432 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_2 : alphaPart 3 2 = 6972719236760547993475902 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_3 : alphaPart 3 3 = 6027819115351657409794317 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_4 : alphaPart 3 4 = 6694639267068846986703795 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_5 : alphaPart 3 5 = 6179374703381894222675783 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_6 : alphaPart 3 6 = 4248280489455793091390164 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_7 : alphaPart 3 7 = 5605687575023145316680473 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_8 : alphaPart 3 8 = 6714840305400420677498595 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_9 : alphaPart 3 9 = 5401655735273291641887305 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_10 : alphaPart 3 10 = 5056275799598191046450473 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_11 : alphaPart 3 11 = 4430968890472788713645864 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_12 : alphaPart 3 12 = 6929402193319579065983095 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_13 : alphaPart 3 13 = 4568388243541997320741295 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_14 : alphaPart 3 14 = 6779884657462529403103620 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_15 : alphaPart 3 15 = 4091817214413684337201659 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_16 : alphaPart 3 16 = 6612757115296098998641666 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_17 : alphaPart 3 17 = 8322230519166545145243454 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_18 : alphaPart 3 18 = 4424056379299712238332502 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_19 : alphaPart 3 19 = 6648400662029752251184394 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_20 : alphaPart 3 20 = 4858477555927528479118768 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_21 : alphaPart 3 21 = 5600783970672109049027708 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_22 : alphaPart 3 22 = 5060028112982961054234717 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_23 : alphaPart 3 23 = 4728080303680442499414420 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_24 : alphaPart 3 24 = 5734114298079381271065606 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_25 : alphaPart 3 25 = 5359857132319461558064324 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_26 : alphaPart 3 26 = 5938439974524196179826585 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_27 : alphaPart 3 27 = 6773979245032493821052532 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_28 : alphaPart 3 28 = 6127477088962448994339961 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_29 : alphaPart 3 29 = 6750286667407269887377631 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_30 : alphaPart 3 30 = 5193977289143377707556495 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_31 : alphaPart 3 31 = 8410783634541576836455845 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_32 : alphaPart 3 32 = 5232038895785605051226046 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_33 : alphaPart 3 33 = 5179081815715855490685862 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_34 : alphaPart 3 34 = 5183054337022847179139002 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_35 : alphaPart 3 35 = 5659819538403797545627840 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_36 : alphaPart 3 36 = 5490138537623553387630269 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_37 : alphaPart 3 37 = 6528544896242081409049601 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_38 : alphaPart 3 38 = 5031649315491818157976390 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_39 : alphaPart 3 39 = 7068478447997474259624510 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_40 : alphaPart 3 40 = 5096058282834217651787649 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_41 : alphaPart 3 41 = 5972436379753151933167809 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_42 : alphaPart 3 42 = 3069127760739762537659051 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_43 : alphaPart 3 43 = 5271471937961418586521683 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_44 : alphaPart 3 44 = 7429865995183204500797910 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_45 : alphaPart 3 45 = 5439979373149787335967750 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_46 : alphaPart 3 46 = 6056505068700471099201371 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_47 : alphaPart 3 47 = 5903097072256488593268954 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_48 : alphaPart 3 48 = 6217123464060510100104431 := by
  rw [alpha_special_eq_3]
  decide +kernel
theorem alpha_part_3_49 : alphaPart 3 49 = 4847002741850310047894725 := by
  rw [alpha_special_eq_3]
  decide +kernel

def alphaValues3 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4118591857888640583450941 else (if b < 2 then 6001893791198361632020432 else 6972719236760547993475902)) else (if b < 4 then 6027819115351657409794317 else (if b < 5 then 6694639267068846986703795 else 6179374703381894222675783))) else (if b < 9 then (if b < 7 then 4248280489455793091390164 else (if b < 8 then 5605687575023145316680473 else 6714840305400420677498595)) else (if b < 10 then 5401655735273291641887305 else (if b < 11 then 5056275799598191046450473 else 4430968890472788713645864)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6929402193319579065983095 else (if b < 14 then 4568388243541997320741295 else 6779884657462529403103620)) else (if b < 16 then 4091817214413684337201659 else (if b < 17 then 6612757115296098998641666 else 8322230519166545145243454))) else (if b < 21 then (if b < 19 then 4424056379299712238332502 else (if b < 20 then 6648400662029752251184394 else 4858477555927528479118768)) else (if b < 23 then (if b < 22 then 5600783970672109049027708 else 5060028112982961054234717) else (if b < 24 then 4728080303680442499414420 else 5734114298079381271065606))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5359857132319461558064324 else (if b < 27 then 5938439974524196179826585 else 6773979245032493821052532)) else (if b < 29 then 6127477088962448994339961 else (if b < 30 then 6750286667407269887377631 else 5193977289143377707556495))) else (if b < 34 then (if b < 32 then 8410783634541576836455845 else (if b < 33 then 5232038895785605051226046 else 5179081815715855490685862)) else (if b < 35 then 5183054337022847179139002 else (if b < 36 then 5659819538403797545627840 else 5490138537623553387630269)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6528544896242081409049601 else (if b < 39 then 5031649315491818157976390 else 7068478447997474259624510)) else (if b < 41 then 5096058282834217651787649 else (if b < 42 then 5972436379753151933167809 else 3069127760739762537659051))) else (if b < 46 then (if b < 44 then 5271471937961418586521683 else (if b < 45 then 7429865995183204500797910 else 5439979373149787335967750)) else (if b < 48 then (if b < 47 then 6056505068700471099201371 else 5903097072256488593268954) else (if b < 49 then 6217123464060510100104431 else 4847002741850310047894725))))))

theorem alpha_row_3 : alphaRow 3 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 3 380000000000000000000000000 alphaValues3
  · intro b
    fin_cases b
    · exact alpha_part_3_0
    · exact alpha_part_3_1
    · exact alpha_part_3_2
    · exact alpha_part_3_3
    · exact alpha_part_3_4
    · exact alpha_part_3_5
    · exact alpha_part_3_6
    · exact alpha_part_3_7
    · exact alpha_part_3_8
    · exact alpha_part_3_9
    · exact alpha_part_3_10
    · exact alpha_part_3_11
    · exact alpha_part_3_12
    · exact alpha_part_3_13
    · exact alpha_part_3_14
    · exact alpha_part_3_15
    · exact alpha_part_3_16
    · exact alpha_part_3_17
    · exact alpha_part_3_18
    · exact alpha_part_3_19
    · exact alpha_part_3_20
    · exact alpha_part_3_21
    · exact alpha_part_3_22
    · exact alpha_part_3_23
    · exact alpha_part_3_24
    · exact alpha_part_3_25
    · exact alpha_part_3_26
    · exact alpha_part_3_27
    · exact alpha_part_3_28
    · exact alpha_part_3_29
    · exact alpha_part_3_30
    · exact alpha_part_3_31
    · exact alpha_part_3_32
    · exact alpha_part_3_33
    · exact alpha_part_3_34
    · exact alpha_part_3_35
    · exact alpha_part_3_36
    · exact alpha_part_3_37
    · exact alpha_part_3_38
    · exact alpha_part_3_39
    · exact alpha_part_3_40
    · exact alpha_part_3_41
    · exact alpha_part_3_42
    · exact alpha_part_3_43
    · exact alpha_part_3_44
    · exact alpha_part_3_45
    · exact alpha_part_3_46
    · exact alpha_part_3_47
    · exact alpha_part_3_48
    · exact alpha_part_3_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
