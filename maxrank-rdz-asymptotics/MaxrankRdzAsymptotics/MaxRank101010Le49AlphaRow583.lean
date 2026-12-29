module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized583 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178012238751909228678901248 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_583 (col : Nat) : specialized583 col = jrNat 583 col := by
  rfl

def alphaSpecial583 (b : Nat) : Nat :=
  sumNat (fun j => (specialized583 (20*b+j) - if 583 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_583 (b : Nat) : alphaPart 583 b = alphaSpecial583 b := by
  unfold alphaPart alphaSpecial583
  simp only [specialized_correct_583]

theorem alpha_part_583_0 : alphaPart 583 0 = 5243636716501563365425506 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_1 : alphaPart 583 1 = 4860572548523999652434424 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_2 : alphaPart 583 2 = 6243317155192888760154382 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_3 : alphaPart 583 3 = 6001264409460649394898793 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_4 : alphaPart 583 4 = 4369618366194060332128841 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_5 : alphaPart 583 5 = 6491995810841340814573724 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_6 : alphaPart 583 6 = 6351173058490508890965527 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_7 : alphaPart 583 7 = 5450138454320390262564479 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_8 : alphaPart 583 8 = 5326599820555077498854515 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_9 : alphaPart 583 9 = 5547973756498617757677292 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_10 : alphaPart 583 10 = 4431452533404027132942202 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_11 : alphaPart 583 11 = 6348026428121259627630728 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_12 : alphaPart 583 12 = 4795814882212515305599164 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_13 : alphaPart 583 13 = 5025490821422134972585955 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_14 : alphaPart 583 14 = 5999727125529294514288325 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_15 : alphaPart 583 15 = 5494231556231521033560762 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_16 : alphaPart 583 16 = 5436214674544569572483464 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_17 : alphaPart 583 17 = 5502480522239331804506457 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_18 : alphaPart 583 18 = 5846508094123179279418198 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_19 : alphaPart 583 19 = 6309381421192144748745857 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_20 : alphaPart 583 20 = 6338635949141498418717278 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_21 : alphaPart 583 21 = 8259292879916035573090670 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_22 : alphaPart 583 22 = 4919723045068987253794594 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_23 : alphaPart 583 23 = 6924072020942901900870946 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_24 : alphaPart 583 24 = 6102789729280242808802249 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_25 : alphaPart 583 25 = 6450608160967850304638933 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_26 : alphaPart 583 26 = 7979472035645836533715612 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_27 : alphaPart 583 27 = 5216071888924193505307848 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_28 : alphaPart 583 28 = 6272550357062597672961082 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_29 : alphaPart 583 29 = 6572505484828558122884060 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_30 : alphaPart 583 30 = 4849012187918130323592647 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_31 : alphaPart 583 31 = 5881758576403925699698937 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_32 : alphaPart 583 32 = 3640965661601593743572436 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_33 : alphaPart 583 33 = 7971131683144358675007088 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_34 : alphaPart 583 34 = 5386565081999323794412885 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_35 : alphaPart 583 35 = 7014940712992279572926674 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_36 : alphaPart 583 36 = 6596871218894815513244151 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_37 : alphaPart 583 37 = 6012594294128240495909526 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_38 : alphaPart 583 38 = 5472467204271167801657797 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_39 : alphaPart 583 39 = 5507556119465201694141377 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_40 : alphaPart 583 40 = 7655801325081386938655730 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_41 : alphaPart 583 41 = 6762201441666805964147122 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_42 : alphaPart 583 42 = 5003171842473015307783063 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_43 : alphaPart 583 43 = 7974580691731364225026995 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_44 : alphaPart 583 44 = 6163494777846142803480714 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_45 : alphaPart 583 45 = 7030777337550811590935583 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_46 : alphaPart 583 46 = 6362560843713373425217198 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_47 : alphaPart 583 47 = 6293872453885887747068362 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_48 : alphaPart 583 48 = 7023440694968472741620601 := by
  rw [alpha_special_eq_583]
  decide +kernel
theorem alpha_part_583_49 : alphaPart 583 49 = 7975792284053273388327663 := by
  rw [alpha_special_eq_583]
  decide +kernel

def alphaValues583 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5243636716501563365425506 else (if b < 2 then 4860572548523999652434424 else 6243317155192888760154382)) else (if b < 4 then 6001264409460649394898793 else (if b < 5 then 4369618366194060332128841 else 6491995810841340814573724))) else (if b < 9 then (if b < 7 then 6351173058490508890965527 else (if b < 8 then 5450138454320390262564479 else 5326599820555077498854515)) else (if b < 10 then 5547973756498617757677292 else (if b < 11 then 4431452533404027132942202 else 6348026428121259627630728)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4795814882212515305599164 else (if b < 14 then 5025490821422134972585955 else 5999727125529294514288325)) else (if b < 16 then 5494231556231521033560762 else (if b < 17 then 5436214674544569572483464 else 5502480522239331804506457))) else (if b < 21 then (if b < 19 then 5846508094123179279418198 else (if b < 20 then 6309381421192144748745857 else 6338635949141498418717278)) else (if b < 23 then (if b < 22 then 8259292879916035573090670 else 4919723045068987253794594) else (if b < 24 then 6924072020942901900870946 else 6102789729280242808802249))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6450608160967850304638933 else (if b < 27 then 7979472035645836533715612 else 5216071888924193505307848)) else (if b < 29 then 6272550357062597672961082 else (if b < 30 then 6572505484828558122884060 else 4849012187918130323592647))) else (if b < 34 then (if b < 32 then 5881758576403925699698937 else (if b < 33 then 3640965661601593743572436 else 7971131683144358675007088)) else (if b < 35 then 5386565081999323794412885 else (if b < 36 then 7014940712992279572926674 else 6596871218894815513244151)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6012594294128240495909526 else (if b < 39 then 5472467204271167801657797 else 5507556119465201694141377)) else (if b < 41 then 7655801325081386938655730 else (if b < 42 then 6762201441666805964147122 else 5003171842473015307783063))) else (if b < 46 then (if b < 44 then 7974580691731364225026995 else (if b < 45 then 6163494777846142803480714 else 7030777337550811590935583)) else (if b < 48 then (if b < 47 then 6362560843713373425217198 else 6293872453885887747068362) else (if b < 49 then 7023440694968472741620601 else 7975792284053273388327663))))))

theorem alpha_row_583 : alphaRow 583 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 583 380000000000000000000000000 alphaValues583
  · intro b
    fin_cases b
    · exact alpha_part_583_0
    · exact alpha_part_583_1
    · exact alpha_part_583_2
    · exact alpha_part_583_3
    · exact alpha_part_583_4
    · exact alpha_part_583_5
    · exact alpha_part_583_6
    · exact alpha_part_583_7
    · exact alpha_part_583_8
    · exact alpha_part_583_9
    · exact alpha_part_583_10
    · exact alpha_part_583_11
    · exact alpha_part_583_12
    · exact alpha_part_583_13
    · exact alpha_part_583_14
    · exact alpha_part_583_15
    · exact alpha_part_583_16
    · exact alpha_part_583_17
    · exact alpha_part_583_18
    · exact alpha_part_583_19
    · exact alpha_part_583_20
    · exact alpha_part_583_21
    · exact alpha_part_583_22
    · exact alpha_part_583_23
    · exact alpha_part_583_24
    · exact alpha_part_583_25
    · exact alpha_part_583_26
    · exact alpha_part_583_27
    · exact alpha_part_583_28
    · exact alpha_part_583_29
    · exact alpha_part_583_30
    · exact alpha_part_583_31
    · exact alpha_part_583_32
    · exact alpha_part_583_33
    · exact alpha_part_583_34
    · exact alpha_part_583_35
    · exact alpha_part_583_36
    · exact alpha_part_583_37
    · exact alpha_part_583_38
    · exact alpha_part_583_39
    · exact alpha_part_583_40
    · exact alpha_part_583_41
    · exact alpha_part_583_42
    · exact alpha_part_583_43
    · exact alpha_part_583_44
    · exact alpha_part_583_45
    · exact alpha_part_583_46
    · exact alpha_part_583_47
    · exact alpha_part_583_48
    · exact alpha_part_583_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
