module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized508 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177735004932334722075593583 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_508 (col : Nat) : specialized508 col = jrNat 508 col := by
  rfl

def alphaSpecial508 (b : Nat) : Nat :=
  sumNat (fun j => (specialized508 (20*b+j) - if 508 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_508 (b : Nat) : alphaPart 508 b = alphaSpecial508 b := by
  unfold alphaPart alphaSpecial508
  simp only [specialized_correct_508]

theorem alpha_part_508_0 : alphaPart 508 0 = 5782262734624566194955744 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_1 : alphaPart 508 1 = 5692212008845874161949959 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_2 : alphaPart 508 2 = 5834488472207962479860657 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_3 : alphaPart 508 3 = 6024107409652018116481413 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_4 : alphaPart 508 4 = 6262049279517240304909195 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_5 : alphaPart 508 5 = 9135970133226128621270682 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_6 : alphaPart 508 6 = 6829163026958229265966259 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_7 : alphaPart 508 7 = 6264150645082144862432841 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_8 : alphaPart 508 8 = 5877935807497790653848581 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_9 : alphaPart 508 9 = 4235096484120162873620961 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_10 : alphaPart 508 10 = 4165812623779703638038184 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_11 : alphaPart 508 11 = 8343340463065014054209003 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_12 : alphaPart 508 12 = 6413749279814265200532943 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_13 : alphaPart 508 13 = 6695258935174808376981018 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_14 : alphaPart 508 14 = 6305406992426598289538158 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_15 : alphaPart 508 15 = 6448472945695673681400419 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_16 : alphaPart 508 16 = 6393085481462018037131583 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_17 : alphaPart 508 17 = 7635359441977111846886815 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_18 : alphaPart 508 18 = 7635298904663006720731404 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_19 : alphaPart 508 19 = 5324235815296231504618364 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_20 : alphaPart 508 20 = 7926496252472870961387943 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_21 : alphaPart 508 21 = 6333923515290782904267254 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_22 : alphaPart 508 22 = 5771305928437075867583491 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_23 : alphaPart 508 23 = 6094661254010664769092385 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_24 : alphaPart 508 24 = 6619648890915212671424128 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_25 : alphaPart 508 25 = 8202676525363087297599089 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_26 : alphaPart 508 26 = 5263826698132256825106135 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_27 : alphaPart 508 27 = 6169361487097712594523897 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_28 : alphaPart 508 28 = 7053211703516378482944328 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_29 : alphaPart 508 29 = 6185570032531503689431877 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_30 : alphaPart 508 30 = 5295960528448206352733421 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_31 : alphaPart 508 31 = 5887603294111367702529995 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_32 : alphaPart 508 32 = 8621473581876943865182557 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_33 : alphaPart 508 33 = 6533942103214018014040208 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_34 : alphaPart 508 34 = 6745415160799240024621701 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_35 : alphaPart 508 35 = 7872458935646957218356018 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_36 : alphaPart 508 36 = 4879671859326160310782471 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_37 : alphaPart 508 37 = 6438527161066712380039848 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_38 : alphaPart 508 38 = 6221971708346425296182719 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_39 : alphaPart 508 39 = 5569750763031146402257743 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_40 : alphaPart 508 40 = 6171110042113684411923700 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_41 : alphaPart 508 41 = 6359030835423718154413446 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_42 : alphaPart 508 42 = 5461793509148508760675041 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_43 : alphaPart 508 43 = 6798049131875299485441142 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_44 : alphaPart 508 44 = 5605677606938011293396042 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_45 : alphaPart 508 45 = 5608404037452551571992779 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_46 : alphaPart 508 46 = 4672465035312019998074823 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_47 : alphaPart 508 47 = 4994857896238584510476671 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_48 : alphaPart 508 48 = 5545481282680266504644392 := by
  rw [alpha_special_eq_508]
  decide +kernel
theorem alpha_part_508_49 : alphaPart 508 49 = 5789710309501875567163342 := by
  rw [alpha_special_eq_508]
  decide +kernel

def alphaValues508 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5782262734624566194955744 else (if b < 2 then 5692212008845874161949959 else 5834488472207962479860657)) else (if b < 4 then 6024107409652018116481413 else (if b < 5 then 6262049279517240304909195 else 9135970133226128621270682))) else (if b < 9 then (if b < 7 then 6829163026958229265966259 else (if b < 8 then 6264150645082144862432841 else 5877935807497790653848581)) else (if b < 10 then 4235096484120162873620961 else (if b < 11 then 4165812623779703638038184 else 8343340463065014054209003)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6413749279814265200532943 else (if b < 14 then 6695258935174808376981018 else 6305406992426598289538158)) else (if b < 16 then 6448472945695673681400419 else (if b < 17 then 6393085481462018037131583 else 7635359441977111846886815))) else (if b < 21 then (if b < 19 then 7635298904663006720731404 else (if b < 20 then 5324235815296231504618364 else 7926496252472870961387943)) else (if b < 23 then (if b < 22 then 6333923515290782904267254 else 5771305928437075867583491) else (if b < 24 then 6094661254010664769092385 else 6619648890915212671424128))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8202676525363087297599089 else (if b < 27 then 5263826698132256825106135 else 6169361487097712594523897)) else (if b < 29 then 7053211703516378482944328 else (if b < 30 then 6185570032531503689431877 else 5295960528448206352733421))) else (if b < 34 then (if b < 32 then 5887603294111367702529995 else (if b < 33 then 8621473581876943865182557 else 6533942103214018014040208)) else (if b < 35 then 6745415160799240024621701 else (if b < 36 then 7872458935646957218356018 else 4879671859326160310782471)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6438527161066712380039848 else (if b < 39 then 6221971708346425296182719 else 5569750763031146402257743)) else (if b < 41 then 6171110042113684411923700 else (if b < 42 then 6359030835423718154413446 else 5461793509148508760675041))) else (if b < 46 then (if b < 44 then 6798049131875299485441142 else (if b < 45 then 5605677606938011293396042 else 5608404037452551571992779)) else (if b < 48 then (if b < 47 then 4672465035312019998074823 else 4994857896238584510476671) else (if b < 49 then 5545481282680266504644392 else 5789710309501875567163342))))))

theorem alpha_row_508 : alphaRow 508 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 508 380000000000000000000000000 alphaValues508
  · intro b
    fin_cases b
    · exact alpha_part_508_0
    · exact alpha_part_508_1
    · exact alpha_part_508_2
    · exact alpha_part_508_3
    · exact alpha_part_508_4
    · exact alpha_part_508_5
    · exact alpha_part_508_6
    · exact alpha_part_508_7
    · exact alpha_part_508_8
    · exact alpha_part_508_9
    · exact alpha_part_508_10
    · exact alpha_part_508_11
    · exact alpha_part_508_12
    · exact alpha_part_508_13
    · exact alpha_part_508_14
    · exact alpha_part_508_15
    · exact alpha_part_508_16
    · exact alpha_part_508_17
    · exact alpha_part_508_18
    · exact alpha_part_508_19
    · exact alpha_part_508_20
    · exact alpha_part_508_21
    · exact alpha_part_508_22
    · exact alpha_part_508_23
    · exact alpha_part_508_24
    · exact alpha_part_508_25
    · exact alpha_part_508_26
    · exact alpha_part_508_27
    · exact alpha_part_508_28
    · exact alpha_part_508_29
    · exact alpha_part_508_30
    · exact alpha_part_508_31
    · exact alpha_part_508_32
    · exact alpha_part_508_33
    · exact alpha_part_508_34
    · exact alpha_part_508_35
    · exact alpha_part_508_36
    · exact alpha_part_508_37
    · exact alpha_part_508_38
    · exact alpha_part_508_39
    · exact alpha_part_508_40
    · exact alpha_part_508_41
    · exact alpha_part_508_42
    · exact alpha_part_508_43
    · exact alpha_part_508_44
    · exact alpha_part_508_45
    · exact alpha_part_508_46
    · exact alpha_part_508_47
    · exact alpha_part_508_48
    · exact alpha_part_508_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
