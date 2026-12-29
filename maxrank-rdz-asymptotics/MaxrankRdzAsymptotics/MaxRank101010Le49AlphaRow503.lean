module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized503 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176134401900956239851529688 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_503 (col : Nat) : specialized503 col = jrNat 503 col := by
  rfl

def alphaSpecial503 (b : Nat) : Nat :=
  sumNat (fun j => (specialized503 (20*b+j) - if 503 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_503 (b : Nat) : alphaPart 503 b = alphaSpecial503 b := by
  unfold alphaPart alphaSpecial503
  simp only [specialized_correct_503]

theorem alpha_part_503_0 : alphaPart 503 0 = 6660744831557190817778235 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_1 : alphaPart 503 1 = 8033980771594713812146680 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_2 : alphaPart 503 2 = 7996135517324146989463285 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_3 : alphaPart 503 3 = 7946978647047399012199073 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_4 : alphaPart 503 4 = 5971619393861704001120181 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_5 : alphaPart 503 5 = 7437811566648120831677868 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_6 : alphaPart 503 6 = 4642295193516440199285721 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_7 : alphaPart 503 7 = 6659237088506308117331186 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_8 : alphaPart 503 8 = 7262720510955991613783436 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_9 : alphaPart 503 9 = 6681172335284038574533265 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_10 : alphaPart 503 10 = 6225204606123054800080798 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_11 : alphaPart 503 11 = 5138624720973582784068555 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_12 : alphaPart 503 12 = 5732623220807644839449815 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_13 : alphaPart 503 13 = 7388456520352963835234809 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_14 : alphaPart 503 14 = 8432994121085563879810607 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_15 : alphaPart 503 15 = 8083360638302657249914625 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_16 : alphaPart 503 16 = 6259919627816785120234724 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_17 : alphaPart 503 17 = 6118032044018976012573599 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_18 : alphaPart 503 18 = 9148409356848589378131723 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_19 : alphaPart 503 19 = 5885728736012586234593922 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_20 : alphaPart 503 20 = 7868491165950405133072578 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_21 : alphaPart 503 21 = 7918231632536574464717985 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_22 : alphaPart 503 22 = 5165088062956119893753881 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_23 : alphaPart 503 23 = 5440673390372375475309447 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_24 : alphaPart 503 24 = 7997466840497979215967498 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_25 : alphaPart 503 25 = 6837945895229069583744544 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_26 : alphaPart 503 26 = 7046446230498101969262247 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_27 : alphaPart 503 27 = 8416444089870520865624713 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_28 : alphaPart 503 28 = 6507350018786501437795477 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_29 : alphaPart 503 29 = 6570003885486505205585442 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_30 : alphaPart 503 30 = 7086195285238666378868823 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_31 : alphaPart 503 31 = 8211722857725805790702076 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_32 : alphaPart 503 32 = 9060240870460433624686779 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_33 : alphaPart 503 33 = 8704313671418095570244775 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_34 : alphaPart 503 34 = 6458086276185490277524666 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_35 : alphaPart 503 35 = 5771693250137522160972936 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_36 : alphaPart 503 36 = 8365618657339641786869438 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_37 : alphaPart 503 37 = 7288964078750437858224746 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_38 : alphaPart 503 38 = 5755949115084415575092650 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_39 : alphaPart 503 39 = 6756792179578037459312035 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_40 : alphaPart 503 40 = 8150815307936394681860447 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_41 : alphaPart 503 41 = 9488657566765106778185723 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_42 : alphaPart 503 42 = 9897022171370432967636184 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_43 : alphaPart 503 43 = 8066540258770501497320379 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_44 : alphaPart 503 44 = 6134425992585965787486258 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_45 : alphaPart 503 45 = 4571748183444910631619181 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_46 : alphaPart 503 46 = 7723934892403292467355815 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_47 : alphaPart 503 47 = 6190689149445344407558584 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_48 : alphaPart 503 48 = 9396699342611681725502126 := by
  rw [alpha_special_eq_503]
  decide +kernel
theorem alpha_part_503_49 : alphaPart 503 49 = 6829390936876749496706557 := by
  rw [alpha_special_eq_503]
  decide +kernel

def alphaValues503 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6660744831557190817778235 else (if b < 2 then 8033980771594713812146680 else 7996135517324146989463285)) else (if b < 4 then 7946978647047399012199073 else (if b < 5 then 5971619393861704001120181 else 7437811566648120831677868))) else (if b < 9 then (if b < 7 then 4642295193516440199285721 else (if b < 8 then 6659237088506308117331186 else 7262720510955991613783436)) else (if b < 10 then 6681172335284038574533265 else (if b < 11 then 6225204606123054800080798 else 5138624720973582784068555)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5732623220807644839449815 else (if b < 14 then 7388456520352963835234809 else 8432994121085563879810607)) else (if b < 16 then 8083360638302657249914625 else (if b < 17 then 6259919627816785120234724 else 6118032044018976012573599))) else (if b < 21 then (if b < 19 then 9148409356848589378131723 else (if b < 20 then 5885728736012586234593922 else 7868491165950405133072578)) else (if b < 23 then (if b < 22 then 7918231632536574464717985 else 5165088062956119893753881) else (if b < 24 then 5440673390372375475309447 else 7997466840497979215967498))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6837945895229069583744544 else (if b < 27 then 7046446230498101969262247 else 8416444089870520865624713)) else (if b < 29 then 6507350018786501437795477 else (if b < 30 then 6570003885486505205585442 else 7086195285238666378868823))) else (if b < 34 then (if b < 32 then 8211722857725805790702076 else (if b < 33 then 9060240870460433624686779 else 8704313671418095570244775)) else (if b < 35 then 6458086276185490277524666 else (if b < 36 then 5771693250137522160972936 else 8365618657339641786869438)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7288964078750437858224746 else (if b < 39 then 5755949115084415575092650 else 6756792179578037459312035)) else (if b < 41 then 8150815307936394681860447 else (if b < 42 then 9488657566765106778185723 else 9897022171370432967636184))) else (if b < 46 then (if b < 44 then 8066540258770501497320379 else (if b < 45 then 6134425992585965787486258 else 4571748183444910631619181)) else (if b < 48 then (if b < 47 then 7723934892403292467355815 else 6190689149445344407558584) else (if b < 49 then 9396699342611681725502126 else 6829390936876749496706557))))))

theorem alpha_row_503 : alphaRow 503 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 503 380000000000000000000000000 alphaValues503
  · intro b
    fin_cases b
    · exact alpha_part_503_0
    · exact alpha_part_503_1
    · exact alpha_part_503_2
    · exact alpha_part_503_3
    · exact alpha_part_503_4
    · exact alpha_part_503_5
    · exact alpha_part_503_6
    · exact alpha_part_503_7
    · exact alpha_part_503_8
    · exact alpha_part_503_9
    · exact alpha_part_503_10
    · exact alpha_part_503_11
    · exact alpha_part_503_12
    · exact alpha_part_503_13
    · exact alpha_part_503_14
    · exact alpha_part_503_15
    · exact alpha_part_503_16
    · exact alpha_part_503_17
    · exact alpha_part_503_18
    · exact alpha_part_503_19
    · exact alpha_part_503_20
    · exact alpha_part_503_21
    · exact alpha_part_503_22
    · exact alpha_part_503_23
    · exact alpha_part_503_24
    · exact alpha_part_503_25
    · exact alpha_part_503_26
    · exact alpha_part_503_27
    · exact alpha_part_503_28
    · exact alpha_part_503_29
    · exact alpha_part_503_30
    · exact alpha_part_503_31
    · exact alpha_part_503_32
    · exact alpha_part_503_33
    · exact alpha_part_503_34
    · exact alpha_part_503_35
    · exact alpha_part_503_36
    · exact alpha_part_503_37
    · exact alpha_part_503_38
    · exact alpha_part_503_39
    · exact alpha_part_503_40
    · exact alpha_part_503_41
    · exact alpha_part_503_42
    · exact alpha_part_503_43
    · exact alpha_part_503_44
    · exact alpha_part_503_45
    · exact alpha_part_503_46
    · exact alpha_part_503_47
    · exact alpha_part_503_48
    · exact alpha_part_503_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
