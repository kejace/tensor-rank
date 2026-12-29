module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized703 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r7 col / rDen col % 65536) + 1239899181565738647299092 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r17 col / rDen col % 65536) + 1214352717945203452677370 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r27 col / rDen col % 65536) + 1416205622642598410591632 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r37 col / rDen col % 65536) + 1246310179031966950110092 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r47 col / rDen col % 65536) + 1192545577544885737846751 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r57 col / rDen col % 65536) + 1067592177028015939613611 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r67 col / rDen col % 65536) + 1094226466733624140007137 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r77 col / rDen col % 65536) + 1156837929829364239159686 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r87 col / rDen col % 65536) + 1222915608354069260824224 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r97 col / rDen col % 65536) + 1210767615301680078536740 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r107 col / rDen col % 65536) + 1216757054860460569765921 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r117 col / rDen col % 65536) + 1194248238987871960812954 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r127 col / rDen col % 65536) + 1207031280167614959628556 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r137 col / rDen col % 65536) + 1451627031711811714201362 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r147 col / rDen col % 65536) + 1344323648775142778436211 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r157 col / rDen col % 65536) + 1243627009582733250305060 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r167 col / rDen col % 65536) + 1200520305921638662315480 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r177 col / rDen col % 65536) + 1221508380515382146418344 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r187 col / rDen col % 65536) + 1226140226935392307563733 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r197 col / rDen col % 65536) + 1182668601671365725209164 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r207 col / rDen col % 65536) + 1199125606216603023035633 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r217 col / rDen col % 65536) + 1239568880212384936063752 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r227 col / rDen col % 65536) + 1169959581439649649136016 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r237 col / rDen col % 65536) + 1074207996103471705275454 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r247 col / rDen col % 65536) + 1265503909633104578361789 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r257 col / rDen col % 65536) + 1112570122091681627338840 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r267 col / rDen col % 65536) + 1196947204413965356807631 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r277 col / rDen col % 65536) + 1180745469403604832226969 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r287 col / rDen col % 65536) + 1197728591815726155064642 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r297 col / rDen col % 65536) + 1140125432792782870285312 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r307 col / rDen col % 65536) + 1176606224130394635120896 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r317 col / rDen col % 65536) + 1018897721626660666959004 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r327 col / rDen col % 65536) + 1245526135238195670185395 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r337 col / rDen col % 65536) + 1236384610199012053366357 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r347 col / rDen col % 65536) + 1226017260987430623734080 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r357 col / rDen col % 65536) + 1168003747450277883459496 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r367 col / rDen col % 65536) + 1219031129517556799019546 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r377 col / rDen col % 65536) + 1231171709143703363611132 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r387 col / rDen col % 65536) + 1237403030682321223421504 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r397 col / rDen col % 65536) + 1194983309562961772777046 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r407 col / rDen col % 65536) + 1418837446152052989459904 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r417 col / rDen col % 65536) + 1071984773966326755027964 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r427 col / rDen col % 65536) + 1200937575711826335699508 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r437 col / rDen col % 65536) + 1088668767250467169925355 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r447 col / rDen col % 65536) + 1182499210162704957609094 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r457 col / rDen col % 65536) + 1211181535476704010274364 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r467 col / rDen col % 65536) + 1224542955388320755666094 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r477 col / rDen col % 65536) + 1317922338588086470822506 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r487 col / rDen col % 65536) + 1028956342693540748202148 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177932886351960484355068998 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_703 (col : Nat) : specialized703 col = jrNat 703 col := by
  rfl

def alphaSpecial703 (b : Nat) : Nat :=
  sumNat (fun j => (specialized703 (20*b+j) - if 703 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_703 (b : Nat) : alphaPart 703 b = alphaSpecial703 b := by
  unfold alphaPart alphaSpecial703
  simp only [specialized_correct_703]

theorem alpha_part_703_0 : alphaPart 703 0 = 4873147386926940233291512 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_1 : alphaPart 703 1 = 5603206838900046118374890 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_2 : alphaPart 703 2 = 5276038650512345183666409 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_3 : alphaPart 703 3 = 5470645493465819237577816 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_4 : alphaPart 703 4 = 5545521237645456603391584 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_5 : alphaPart 703 5 = 5966595086133823644021506 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_6 : alphaPart 703 6 = 5353509047534785670801028 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_7 : alphaPart 703 7 = 5658411860741597494075176 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_8 : alphaPart 703 8 = 5501461012774422685888949 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_9 : alphaPart 703 9 = 6473794539778667183316245 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_10 : alphaPart 703 10 = 5480045602017432574647068 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_11 : alphaPart 703 11 = 6210613618895055632383877 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_12 : alphaPart 703 12 = 5755920094773458589962170 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_13 : alphaPart 703 13 = 4464666048459085315993849 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_14 : alphaPart 703 14 = 5670344222747422907597221 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_15 : alphaPart 703 15 = 5849425812083309254710370 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_16 : alphaPart 703 16 = 6285304998407464903313896 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_17 : alphaPart 703 17 = 6038838565944400769517562 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_18 : alphaPart 703 18 = 5828938631446613206778361 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_19 : alphaPart 703 19 = 5871213884665686857743932 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_20 : alphaPart 703 20 = 5349829038623127823791751 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_21 : alphaPart 703 21 = 4690800273281620031667536 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_22 : alphaPart 703 22 = 6747403161154961770931191 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_23 : alphaPart 703 23 = 4816441828192585956715399 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_24 : alphaPart 703 24 = 4174599505536205669263762 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_25 : alphaPart 703 25 = 4694414959221082845216466 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_26 : alphaPart 703 26 = 5574427951509839383608671 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_27 : alphaPart 703 27 = 7476951337640950042105721 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_28 : alphaPart 703 28 = 5882559865725877274724817 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_29 : alphaPart 703 29 = 6329586608871443556284493 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_30 : alphaPart 703 30 = 6237480872103451650261613 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_31 : alphaPart 703 31 = 4633853194045010074772210 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_32 : alphaPart 703 32 = 6512275961052526812873676 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_33 : alphaPart 703 33 = 6966089562706885341021893 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_34 : alphaPart 703 34 = 5066845673174077227302807 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_35 : alphaPart 703 35 = 7495161808070555887740577 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_36 : alphaPart 703 36 = 4898074487238710499994696 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_37 : alphaPart 703 37 = 5119277631249836048477201 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_38 : alphaPart 703 38 = 5506196292365863402485563 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_39 : alphaPart 703 39 = 5400679429041085897672410 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_40 : alphaPart 703 40 = 5171193804828440825518587 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_41 : alphaPart 703 41 = 5694936435755105614012360 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_42 : alphaPart 703 42 = 6219330705877475583670910 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_43 : alphaPart 703 43 = 5744342912475881773211152 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_44 : alphaPart 703 44 = 6796482721015569502175043 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_45 : alphaPart 703 45 = 7037948439504523906046773 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_46 : alphaPart 703 46 = 6732611362440272853927493 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_47 : alphaPart 703 47 = 6403389143254582273868879 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_48 : alphaPart 703 48 = 5394749947692546865508159 := by
  rw [alpha_special_eq_703]
  decide +kernel
theorem alpha_part_703_49 : alphaPart 703 49 = 4899638999623433454668042 := by
  rw [alpha_special_eq_703]
  decide +kernel

def alphaValues703 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4873147386926940233291512 else (if b < 2 then 5603206838900046118374890 else 5276038650512345183666409)) else (if b < 4 then 5470645493465819237577816 else (if b < 5 then 5545521237645456603391584 else 5966595086133823644021506))) else (if b < 9 then (if b < 7 then 5353509047534785670801028 else (if b < 8 then 5658411860741597494075176 else 5501461012774422685888949)) else (if b < 10 then 6473794539778667183316245 else (if b < 11 then 5480045602017432574647068 else 6210613618895055632383877)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5755920094773458589962170 else (if b < 14 then 4464666048459085315993849 else 5670344222747422907597221)) else (if b < 16 then 5849425812083309254710370 else (if b < 17 then 6285304998407464903313896 else 6038838565944400769517562))) else (if b < 21 then (if b < 19 then 5828938631446613206778361 else (if b < 20 then 5871213884665686857743932 else 5349829038623127823791751)) else (if b < 23 then (if b < 22 then 4690800273281620031667536 else 6747403161154961770931191) else (if b < 24 then 4816441828192585956715399 else 4174599505536205669263762))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4694414959221082845216466 else (if b < 27 then 5574427951509839383608671 else 7476951337640950042105721)) else (if b < 29 then 5882559865725877274724817 else (if b < 30 then 6329586608871443556284493 else 6237480872103451650261613))) else (if b < 34 then (if b < 32 then 4633853194045010074772210 else (if b < 33 then 6512275961052526812873676 else 6966089562706885341021893)) else (if b < 35 then 5066845673174077227302807 else (if b < 36 then 7495161808070555887740577 else 4898074487238710499994696)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5119277631249836048477201 else (if b < 39 then 5506196292365863402485563 else 5400679429041085897672410)) else (if b < 41 then 5171193804828440825518587 else (if b < 42 then 5694936435755105614012360 else 6219330705877475583670910))) else (if b < 46 then (if b < 44 then 5744342912475881773211152 else (if b < 45 then 6796482721015569502175043 else 7037948439504523906046773)) else (if b < 48 then (if b < 47 then 6732611362440272853927493 else 6403389143254582273868879) else (if b < 49 then 5394749947692546865508159 else 4899638999623433454668042))))))

theorem alpha_row_703 : alphaRow 703 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 703 380000000000000000000000000 alphaValues703
  · intro b
    fin_cases b
    · exact alpha_part_703_0
    · exact alpha_part_703_1
    · exact alpha_part_703_2
    · exact alpha_part_703_3
    · exact alpha_part_703_4
    · exact alpha_part_703_5
    · exact alpha_part_703_6
    · exact alpha_part_703_7
    · exact alpha_part_703_8
    · exact alpha_part_703_9
    · exact alpha_part_703_10
    · exact alpha_part_703_11
    · exact alpha_part_703_12
    · exact alpha_part_703_13
    · exact alpha_part_703_14
    · exact alpha_part_703_15
    · exact alpha_part_703_16
    · exact alpha_part_703_17
    · exact alpha_part_703_18
    · exact alpha_part_703_19
    · exact alpha_part_703_20
    · exact alpha_part_703_21
    · exact alpha_part_703_22
    · exact alpha_part_703_23
    · exact alpha_part_703_24
    · exact alpha_part_703_25
    · exact alpha_part_703_26
    · exact alpha_part_703_27
    · exact alpha_part_703_28
    · exact alpha_part_703_29
    · exact alpha_part_703_30
    · exact alpha_part_703_31
    · exact alpha_part_703_32
    · exact alpha_part_703_33
    · exact alpha_part_703_34
    · exact alpha_part_703_35
    · exact alpha_part_703_36
    · exact alpha_part_703_37
    · exact alpha_part_703_38
    · exact alpha_part_703_39
    · exact alpha_part_703_40
    · exact alpha_part_703_41
    · exact alpha_part_703_42
    · exact alpha_part_703_43
    · exact alpha_part_703_44
    · exact alpha_part_703_45
    · exact alpha_part_703_46
    · exact alpha_part_703_47
    · exact alpha_part_703_48
    · exact alpha_part_703_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
