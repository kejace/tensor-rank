module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized523 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204317052759232404908550 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r983 col / rDen col % 65536))) + (1229024946494573238873556 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r993 col / rDen col % 65536))) + (1438268458707802269175216 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1003 col / rDen col % 65536))) + (1192531567960901997796841 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1013 col / rDen col % 65536))) + (1201563536299953976173676 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1023 col / rDen col % 65536))) + (997518297123758846634433 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1033 col / rDen col % 65536))) + (1283721021469023117421389 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1043 col / rDen col % 65536))) + (1277839049897332159122001 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1053 col / rDen col % 65536))) + (1211806857684571901589664 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1063 col / rDen col % 65536))) + (1196303318712667026271138 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1073 col / rDen col % 65536))) + (1120804430782091067753826 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1083 col / rDen col % 65536))) + (1181072305071963961465744 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1093 col / rDen col % 65536))) + (1351993321163978358425106 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1103 col / rDen col % 65536))) + (1248908005021026564870576 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1113 col / rDen col % 65536))) + (1130303100750258922823560 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1123 col / rDen col % 65536))) + (1376265480827642438748334 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1133 col / rDen col % 65536))) + (1221344608264775963330200 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1143 col / rDen col % 65536))) + (1287645283615499843159654 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1153 col / rDen col % 65536))) + (1178518291466579099499187 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1163 col / rDen col % 65536))) + (1234053751915386979154572 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1173 col / rDen col % 65536))) + (1229516930953765917383747 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1183 col / rDen col % 65536))) + (1275895973793061265278756 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1193 col / rDen col % 65536))) + (1244200062846244253291742 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1203 col / rDen col % 65536))) + (1109193141171405161245132 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1213 col / rDen col % 65536))) + (1294839338996032245980205 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1223 col / rDen col % 65536))) + (1005497888542391316418995 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1233 col / rDen col % 65536))) + (1206613227663325630861916 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1243 col / rDen col % 65536))) + (1045264429390298647314163 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1253 col / rDen col % 65536))) + (1065907211361103807048084 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1263 col / rDen col % 65536))) + (1219789335993403224102591 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1273 col / rDen col % 65536))) + (1235064219957169876590368 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1283 col / rDen col % 65536))) + (1010282215305015215584508 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1293 col / rDen col % 65536))) + (1183301276093058387532519 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1303 col / rDen col % 65536))) + (1225522160635602418490232 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1313 col / rDen col % 65536))) + (1209092977575888885263188 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1323 col / rDen col % 65536))) + (1282504309702443537311866 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1333 col / rDen col % 65536))) + (1184015212936172025777312 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1343 col / rDen col % 65536))) + (1236509382765487479923344 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1353 col / rDen col % 65536))) + (1210996775775964179606712 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1363 col / rDen col % 65536))) + (1226632142849692061674706 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1373 col / rDen col % 65536))) + (1259617518343598979826614 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1383 col / rDen col % 65536))) + (1168764252025260505072120 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1393 col / rDen col % 65536))) + (1236043982108009002484992 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1403 col / rDen col % 65536))) + (1021681941958064070453401 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1413 col / rDen col % 65536))) + (1204322615524040574550048 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1423 col / rDen col % 65536))) + (1204897380560396069353984 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1433 col / rDen col % 65536))) + (1212948377248778607220973 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1443 col / rDen col % 65536))) + (1219783380571972735772786 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1453 col / rDen col % 65536))) + (1122479178406203751176836 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176021427872022699346466246 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_523 (col : Nat) : specialized523 col = jrNat 523 col := by
  rfl

def alphaSpecial523 (b : Nat) : Nat :=
  sumNat (fun j => (specialized523 (20*b+j) - if 523 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_523 (b : Nat) : alphaPart 523 b = alphaSpecial523 b := by
  unfold alphaPart alphaSpecial523
  simp only [specialized_correct_523]

theorem alpha_part_523_0 : alphaPart 523 0 = 6041993952886056908305934 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_1 : alphaPart 523 1 = 5462283557959613998872244 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_2 : alphaPart 523 2 = 4721117513526342038540760 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_3 : alphaPart 523 3 = 4766933172114962210964542 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_4 : alphaPart 523 4 = 5504654945129848241123631 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_5 : alphaPart 523 5 = 7199320434028756712114334 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_6 : alphaPart 523 6 = 5131758604687841439095726 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_7 : alphaPart 523 7 = 7269983994412595264830454 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_8 : alphaPart 523 8 = 5529235077186422608502136 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_9 : alphaPart 523 9 = 5121209440813767432587435 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_10 : alphaPart 523 10 = 5921863877032300320551837 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_11 : alphaPart 523 11 = 6725637417728903892410265 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_12 : alphaPart 523 12 = 6189997683381984284188127 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_13 : alphaPart 523 13 = 7257610243916319890944476 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_14 : alphaPart 523 14 = 5682478551247279523784476 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_15 : alphaPart 523 15 = 6111108860488975875078271 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_16 : alphaPart 523 16 = 9093294745773124597776391 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_17 : alphaPart 523 17 = 6266894648848309107517037 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_18 : alphaPart 523 18 = 6508693954668163849397924 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_19 : alphaPart 523 19 = 6262129071052495603213964 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_20 : alphaPart 523 20 = 5942526578119792170579303 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_21 : alphaPart 523 21 = 9217078180592647476040478 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_22 : alphaPart 523 22 = 8127294207069952910949968 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_23 : alphaPart 523 23 = 6429552212126767739662661 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_24 : alphaPart 523 24 = 5915229151479777570547087 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_25 : alphaPart 523 25 = 8316910288768466624164601 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_26 : alphaPart 523 26 = 6380991675842235959310509 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_27 : alphaPart 523 27 = 6860749221901251024077507 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_28 : alphaPart 523 28 = 5581154574720253399378544 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_29 : alphaPart 523 29 = 5147728955099179967323318 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_30 : alphaPart 523 30 = 5719532266615303004205546 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_31 : alphaPart 523 31 = 5056757517431996937519830 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_32 : alphaPart 523 32 = 6990396179703736806041042 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_33 : alphaPart 523 33 = 6877246906846817931746719 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_34 : alphaPart 523 34 = 5823314573739853970404263 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_35 : alphaPart 523 35 = 7202771739314651272128262 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_36 : alphaPart 523 36 = 5889133841692455637102306 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_37 : alphaPart 523 37 = 8646211622372845790639407 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_38 : alphaPart 523 38 = 8442045342390921317876978 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_39 : alphaPart 523 39 = 5779691774824784719593968 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_40 : alphaPart 523 40 = 5931674056239564192001401 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_41 : alphaPart 523 41 = 6776535674073619107112274 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_42 : alphaPart 523 42 = 5303098506906349903926540 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_43 : alphaPart 523 43 = 4487607043248139348972806 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_44 : alphaPart 523 44 = 5334306357021847425857757 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_45 : alphaPart 523 45 = 5999287094296402853991403 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_46 : alphaPart 523 46 = 7868041008373770654584511 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_47 : alphaPart 523 47 = 5948882934799980105840949 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_48 : alphaPart 523 48 = 7162546139662402584008322 := by
  rw [alpha_special_eq_523]
  decide +kernel
theorem alpha_part_523_49 : alphaPart 523 49 = 5852429844933445618273086 := by
  rw [alpha_special_eq_523]
  decide +kernel

def alphaValues523 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6041993952886056908305934 else (if b < 2 then 5462283557959613998872244 else 4721117513526342038540760)) else (if b < 4 then 4766933172114962210964542 else (if b < 5 then 5504654945129848241123631 else 7199320434028756712114334))) else (if b < 9 then (if b < 7 then 5131758604687841439095726 else (if b < 8 then 7269983994412595264830454 else 5529235077186422608502136)) else (if b < 10 then 5121209440813767432587435 else (if b < 11 then 5921863877032300320551837 else 6725637417728903892410265)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6189997683381984284188127 else (if b < 14 then 7257610243916319890944476 else 5682478551247279523784476)) else (if b < 16 then 6111108860488975875078271 else (if b < 17 then 9093294745773124597776391 else 6266894648848309107517037))) else (if b < 21 then (if b < 19 then 6508693954668163849397924 else (if b < 20 then 6262129071052495603213964 else 5942526578119792170579303)) else (if b < 23 then (if b < 22 then 9217078180592647476040478 else 8127294207069952910949968) else (if b < 24 then 6429552212126767739662661 else 5915229151479777570547087))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8316910288768466624164601 else (if b < 27 then 6380991675842235959310509 else 6860749221901251024077507)) else (if b < 29 then 5581154574720253399378544 else (if b < 30 then 5147728955099179967323318 else 5719532266615303004205546))) else (if b < 34 then (if b < 32 then 5056757517431996937519830 else (if b < 33 then 6990396179703736806041042 else 6877246906846817931746719)) else (if b < 35 then 5823314573739853970404263 else (if b < 36 then 7202771739314651272128262 else 5889133841692455637102306)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8646211622372845790639407 else (if b < 39 then 8442045342390921317876978 else 5779691774824784719593968)) else (if b < 41 then 5931674056239564192001401 else (if b < 42 then 6776535674073619107112274 else 5303098506906349903926540))) else (if b < 46 then (if b < 44 then 4487607043248139348972806 else (if b < 45 then 5334306357021847425857757 else 5999287094296402853991403)) else (if b < 48 then (if b < 47 then 7868041008373770654584511 else 5948882934799980105840949) else (if b < 49 then 7162546139662402584008322 else 5852429844933445618273086))))))

theorem alpha_row_523 : alphaRow 523 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 523 380000000000000000000000000 alphaValues523
  · intro b
    fin_cases b
    · exact alpha_part_523_0
    · exact alpha_part_523_1
    · exact alpha_part_523_2
    · exact alpha_part_523_3
    · exact alpha_part_523_4
    · exact alpha_part_523_5
    · exact alpha_part_523_6
    · exact alpha_part_523_7
    · exact alpha_part_523_8
    · exact alpha_part_523_9
    · exact alpha_part_523_10
    · exact alpha_part_523_11
    · exact alpha_part_523_12
    · exact alpha_part_523_13
    · exact alpha_part_523_14
    · exact alpha_part_523_15
    · exact alpha_part_523_16
    · exact alpha_part_523_17
    · exact alpha_part_523_18
    · exact alpha_part_523_19
    · exact alpha_part_523_20
    · exact alpha_part_523_21
    · exact alpha_part_523_22
    · exact alpha_part_523_23
    · exact alpha_part_523_24
    · exact alpha_part_523_25
    · exact alpha_part_523_26
    · exact alpha_part_523_27
    · exact alpha_part_523_28
    · exact alpha_part_523_29
    · exact alpha_part_523_30
    · exact alpha_part_523_31
    · exact alpha_part_523_32
    · exact alpha_part_523_33
    · exact alpha_part_523_34
    · exact alpha_part_523_35
    · exact alpha_part_523_36
    · exact alpha_part_523_37
    · exact alpha_part_523_38
    · exact alpha_part_523_39
    · exact alpha_part_523_40
    · exact alpha_part_523_41
    · exact alpha_part_523_42
    · exact alpha_part_523_43
    · exact alpha_part_523_44
    · exact alpha_part_523_45
    · exact alpha_part_523_46
    · exact alpha_part_523_47
    · exact alpha_part_523_48
    · exact alpha_part_523_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
