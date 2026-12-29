module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized682 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177675317157854433233912752 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_682 (col : Nat) : specialized682 col = jrNat 682 col := by
  rfl

def alphaSpecial682 (b : Nat) : Nat :=
  sumNat (fun j => (specialized682 (20*b+j) - if 682 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_682 (b : Nat) : alphaPart 682 b = alphaSpecial682 b := by
  unfold alphaPart alphaSpecial682
  simp only [specialized_correct_682]

theorem alpha_part_682_0 : alphaPart 682 0 = 4729706238244614384238281 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_1 : alphaPart 682 1 = 4721644106849312341293136 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_2 : alphaPart 682 2 = 6264641016747010333377330 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_3 : alphaPart 682 3 = 4160747824282908236487754 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_4 : alphaPart 682 4 = 4744721480147531197587264 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_5 : alphaPart 682 5 = 7437726878177013663822314 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_6 : alphaPart 682 6 = 5220766766032305807936640 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_7 : alphaPart 682 7 = 6573661491483376058321952 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_8 : alphaPart 682 8 = 6782691558831152541462688 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_9 : alphaPart 682 9 = 5212247468661751976322963 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_10 : alphaPart 682 10 = 7888337482030238096702587 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_11 : alphaPart 682 11 = 3863036035446004138552496 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_12 : alphaPart 682 12 = 4966294216547971483454069 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_13 : alphaPart 682 13 = 4497941681596814563334994 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_14 : alphaPart 682 14 = 5324806131401677284751901 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_15 : alphaPart 682 15 = 5353012223829087399720837 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_16 : alphaPart 682 16 = 6561845526918663030439979 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_17 : alphaPart 682 17 = 7054667904214400153408853 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_18 : alphaPart 682 18 = 4809992163890307761626465 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_19 : alphaPart 682 19 = 4671765176989612489943919 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_20 : alphaPart 682 20 = 5948888932317107473136588 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_21 : alphaPart 682 21 = 7514126851707572947072920 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_22 : alphaPart 682 22 = 4163239213476119041194024 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_23 : alphaPart 682 23 = 7404495908103921998910907 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_24 : alphaPart 682 24 = 7593353789512189376576573 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_25 : alphaPart 682 25 = 4781578919191210668447707 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_26 : alphaPart 682 26 = 6415763511369034414324358 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_27 : alphaPart 682 27 = 4239488612323612683071939 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_28 : alphaPart 682 28 = 4790784599861250797830742 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_29 : alphaPart 682 29 = 6011059256953884658568622 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_30 : alphaPart 682 30 = 3433745426862534597953634 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_31 : alphaPart 682 31 = 5342967122139814362338409 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_32 : alphaPart 682 32 = 5652423273868045894575451 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_33 : alphaPart 682 33 = 5948455060699973848589128 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_34 : alphaPart 682 34 = 5888043080320685735185515 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_35 : alphaPart 682 35 = 4257690030825422471406956 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_36 : alphaPart 682 36 = 5059226028989378458238086 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_37 : alphaPart 682 37 = 4833187995431667248607140 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_38 : alphaPart 682 38 = 5436323542519393976415874 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_39 : alphaPart 682 39 = 6354874305003830405133279 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_40 : alphaPart 682 40 = 7519454582564206457301363 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_41 : alphaPart 682 41 = 5355005430584452993831541 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_42 : alphaPart 682 42 = 6241999841681691199417295 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_43 : alphaPart 682 43 = 4368446700443250723746068 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_44 : alphaPart 682 44 = 4838448009256196099555250 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_45 : alphaPart 682 45 = 4578762788588982611372979 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_46 : alphaPart 682 46 = 6503230901923967402580702 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_47 : alphaPart 682 47 = 4697991273658290736520765 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_48 : alphaPart 682 48 = 5599667859934805911664620 := by
  rw [alpha_special_eq_682]
  decide +kernel
theorem alpha_part_682_49 : alphaPart 682 49 = 6775014852276995170858721 := by
  rw [alpha_special_eq_682]
  decide +kernel

def alphaValues682 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4729706238244614384238281 else (if b < 2 then 4721644106849312341293136 else 6264641016747010333377330)) else (if b < 4 then 4160747824282908236487754 else (if b < 5 then 4744721480147531197587264 else 7437726878177013663822314))) else (if b < 9 then (if b < 7 then 5220766766032305807936640 else (if b < 8 then 6573661491483376058321952 else 6782691558831152541462688)) else (if b < 10 then 5212247468661751976322963 else (if b < 11 then 7888337482030238096702587 else 3863036035446004138552496)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4966294216547971483454069 else (if b < 14 then 4497941681596814563334994 else 5324806131401677284751901)) else (if b < 16 then 5353012223829087399720837 else (if b < 17 then 6561845526918663030439979 else 7054667904214400153408853))) else (if b < 21 then (if b < 19 then 4809992163890307761626465 else (if b < 20 then 4671765176989612489943919 else 5948888932317107473136588)) else (if b < 23 then (if b < 22 then 7514126851707572947072920 else 4163239213476119041194024) else (if b < 24 then 7404495908103921998910907 else 7593353789512189376576573))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4781578919191210668447707 else (if b < 27 then 6415763511369034414324358 else 4239488612323612683071939)) else (if b < 29 then 4790784599861250797830742 else (if b < 30 then 6011059256953884658568622 else 3433745426862534597953634))) else (if b < 34 then (if b < 32 then 5342967122139814362338409 else (if b < 33 then 5652423273868045894575451 else 5948455060699973848589128)) else (if b < 35 then 5888043080320685735185515 else (if b < 36 then 4257690030825422471406956 else 5059226028989378458238086)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4833187995431667248607140 else (if b < 39 then 5436323542519393976415874 else 6354874305003830405133279)) else (if b < 41 then 7519454582564206457301363 else (if b < 42 then 5355005430584452993831541 else 6241999841681691199417295))) else (if b < 46 then (if b < 44 then 4368446700443250723746068 else (if b < 45 then 4838448009256196099555250 else 4578762788588982611372979)) else (if b < 48 then (if b < 47 then 6503230901923967402580702 else 4697991273658290736520765) else (if b < 49 then 5599667859934805911664620 else 6775014852276995170858721))))))

theorem alpha_row_682 : alphaRow 682 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 682 380000000000000000000000000 alphaValues682
  · intro b
    fin_cases b
    · exact alpha_part_682_0
    · exact alpha_part_682_1
    · exact alpha_part_682_2
    · exact alpha_part_682_3
    · exact alpha_part_682_4
    · exact alpha_part_682_5
    · exact alpha_part_682_6
    · exact alpha_part_682_7
    · exact alpha_part_682_8
    · exact alpha_part_682_9
    · exact alpha_part_682_10
    · exact alpha_part_682_11
    · exact alpha_part_682_12
    · exact alpha_part_682_13
    · exact alpha_part_682_14
    · exact alpha_part_682_15
    · exact alpha_part_682_16
    · exact alpha_part_682_17
    · exact alpha_part_682_18
    · exact alpha_part_682_19
    · exact alpha_part_682_20
    · exact alpha_part_682_21
    · exact alpha_part_682_22
    · exact alpha_part_682_23
    · exact alpha_part_682_24
    · exact alpha_part_682_25
    · exact alpha_part_682_26
    · exact alpha_part_682_27
    · exact alpha_part_682_28
    · exact alpha_part_682_29
    · exact alpha_part_682_30
    · exact alpha_part_682_31
    · exact alpha_part_682_32
    · exact alpha_part_682_33
    · exact alpha_part_682_34
    · exact alpha_part_682_35
    · exact alpha_part_682_36
    · exact alpha_part_682_37
    · exact alpha_part_682_38
    · exact alpha_part_682_39
    · exact alpha_part_682_40
    · exact alpha_part_682_41
    · exact alpha_part_682_42
    · exact alpha_part_682_43
    · exact alpha_part_682_44
    · exact alpha_part_682_45
    · exact alpha_part_682_46
    · exact alpha_part_682_47
    · exact alpha_part_682_48
    · exact alpha_part_682_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
