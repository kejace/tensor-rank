module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized593 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1255398895633453605295234 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r983 col / rDen col % 65536))) + (1217293175028508562287348 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r993 col / rDen col % 65536))) + (1266283704122153359252600 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1003 col / rDen col % 65536))) + (1244952806369842218159760 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1013 col / rDen col % 65536))) + (1214099577904946581001901 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1023 col / rDen col % 65536))) + (1242012095155194348559249 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1033 col / rDen col % 65536))) + (1037619142673406980912327 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1043 col / rDen col % 65536))) + (858796033530724002289531 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1053 col / rDen col % 65536))) + (1190526085431885985071382 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1063 col / rDen col % 65536))) + (1252663793637099576176110 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1073 col / rDen col % 65536))) + (1114946721512185736100316 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1083 col / rDen col % 65536))) + (1223628942676058196656907 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1093 col / rDen col % 65536))) + (1162616353562153719601166 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1103 col / rDen col % 65536))) + (792028043772274189454760 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1113 col / rDen col % 65536))) + (1167327969714291354819637 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1123 col / rDen col % 65536))) + (1054789561628863157108462 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1133 col / rDen col % 65536))) + (1210586064338835197038144 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1143 col / rDen col % 65536))) + (1178824263852227627083692 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1153 col / rDen col % 65536))) + (1207877787249548458649308 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1163 col / rDen col % 65536))) + (1244085310626941890998166 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1173 col / rDen col % 65536))) + (1143969494301582835990963 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1183 col / rDen col % 65536))) + (1205219328258864167733078 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1193 col / rDen col % 65536))) + (1221494292462361592780984 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1203 col / rDen col % 65536))) + (1164734882520976772009158 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1213 col / rDen col % 65536))) + (1214874110121778089623814 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1223 col / rDen col % 65536))) + (1661341877160278117301071 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1233 col / rDen col % 65536))) + (1132006791587585818622031 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1243 col / rDen col % 65536))) + (1264271796100010397245062 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1253 col / rDen col % 65536))) + (1139938278174610023043714 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1263 col / rDen col % 65536))) + (1234196393392842845374517 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1273 col / rDen col % 65536))) + (1247994773398441605504224 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1283 col / rDen col % 65536))) + (1261097336783458332958588 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1293 col / rDen col % 65536))) + (1197162005950441825286764 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1303 col / rDen col % 65536))) + (1231928571983673728435591 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1313 col / rDen col % 65536))) + (1220348190591435432614236 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1323 col / rDen col % 65536))) + (1068852384841819914746551 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1333 col / rDen col % 65536))) + (1190749486943705033519040 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1343 col / rDen col % 65536))) + (1201736299468623636019415 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1353 col / rDen col % 65536))) + (1197396940666152207037312 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1363 col / rDen col % 65536))) + (1231895835950009305051981 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1373 col / rDen col % 65536))) + (968271429785195891757480 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1383 col / rDen col % 65536))) + (1204861157584848702232204 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1393 col / rDen col % 65536))) + (1208236634611241822241412 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1403 col / rDen col % 65536))) + (1270438083463401819462934 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1413 col / rDen col % 65536))) + (1199318342381079478357362 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1423 col / rDen col % 65536))) + (1305116295914773461573290 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1433 col / rDen col % 65536))) + (1197515365166706477481574 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1443 col / rDen col % 65536))) + (1589083713650469351720966 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1453 col / rDen col % 65536))) + (1301635598841438891112272 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176930461267566758574672334 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_593 (col : Nat) : specialized593 col = jrNat 593 col := by
  rfl

def alphaSpecial593 (b : Nat) : Nat :=
  sumNat (fun j => (specialized593 (20*b+j) - if 593 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_593 (b : Nat) : alphaPart 593 b = alphaSpecial593 b := by
  unfold alphaPart alphaSpecial593
  simp only [specialized_correct_593]

theorem alpha_part_593_0 : alphaPart 593 0 = 5981102672115290489883320 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_1 : alphaPart 593 1 = 7847854490310935384342259 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_2 : alphaPart 593 2 = 8412740053605400792393238 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_3 : alphaPart 593 3 = 4598438498358367829479453 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_4 : alphaPart 593 4 = 7579301601057448590290042 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_5 : alphaPart 593 5 = 5818914358871201568242355 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_6 : alphaPart 593 6 = 7166372136966799328272326 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_7 : alphaPart 593 7 = 5844631792368684921760345 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_8 : alphaPart 593 8 = 8101835558229124064486390 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_9 : alphaPart 593 9 = 9142003046290626602929924 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_10 : alphaPart 593 10 = 10900407984372591415218348 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_11 : alphaPart 593 11 = 7041813010338679336950451 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_12 : alphaPart 593 12 = 8872781808260533020108062 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_13 : alphaPart 593 13 = 9596484531723708304815402 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_14 : alphaPart 593 14 = 7122233996174837402915271 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_15 : alphaPart 593 15 = 7523212889372873126074718 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_16 : alphaPart 593 16 = 6533875957104280089864348 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_17 : alphaPart 593 17 = 8902536008574173504203134 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_18 : alphaPart 593 18 = 5275084462959359463021448 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_19 : alphaPart 593 19 = 8596576932358561489782085 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_20 : alphaPart 593 20 = 7296915256019920755718804 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_21 : alphaPart 593 21 = 8035627290933021627082250 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_22 : alphaPart 593 22 = 7450300058854790151798527 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_23 : alphaPart 593 23 = 7299077687142642913988580 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_24 : alphaPart 593 24 = 6613823711207790944902097 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_25 : alphaPart 593 25 = 6368937684752206131232492 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_26 : alphaPart 593 26 = 6025463968731968369455127 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_27 : alphaPart 593 27 = 5899176517747931845905991 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_28 : alphaPart 593 28 = 5371169491561479997850665 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_29 : alphaPart 593 29 = 7457402209031950360514925 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_30 : alphaPart 593 30 = 6144900350685503365172850 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_31 : alphaPart 593 31 = 7025294914205029652084767 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_32 : alphaPart 593 32 = 9045131083657457795650333 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_33 : alphaPart 593 33 = 7970328063299017434252799 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_34 : alphaPart 593 34 = 6539641323471270896880436 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_35 : alphaPart 593 35 = 6079423833510285181894793 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_36 : alphaPart 593 36 = 6856198809069831593856731 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_37 : alphaPart 593 37 = 8398636513271508243001862 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_38 : alphaPart 593 38 = 6750889894756042308252218 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_39 : alphaPart 593 39 = 7210556122397767775386307 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_40 : alphaPart 593 40 = 6748159293528403967294826 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_41 : alphaPart 593 41 = 7213602828405094083469991 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_42 : alphaPart 593 42 = 8898378794026045740919330 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_43 : alphaPart 593 43 = 6527415684789843635505528 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_44 : alphaPart 593 44 = 8432187034752622091327777 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_45 : alphaPart 593 45 = 6691900874966480253356239 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_46 : alphaPart 593 46 = 5597336051083578519547742 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_47 : alphaPart 593 47 = 7877164407114712329454213 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_48 : alphaPart 593 48 = 7608600502994626328789475 := by
  rw [alpha_special_eq_593]
  decide +kernel
theorem alpha_part_593_49 : alphaPart 593 49 = 6661223430396286508837508 := by
  rw [alpha_special_eq_593]
  decide +kernel

def alphaValues593 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5981102672115290489883320 else (if b < 2 then 7847854490310935384342259 else 8412740053605400792393238)) else (if b < 4 then 4598438498358367829479453 else (if b < 5 then 7579301601057448590290042 else 5818914358871201568242355))) else (if b < 9 then (if b < 7 then 7166372136966799328272326 else (if b < 8 then 5844631792368684921760345 else 8101835558229124064486390)) else (if b < 10 then 9142003046290626602929924 else (if b < 11 then 10900407984372591415218348 else 7041813010338679336950451)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8872781808260533020108062 else (if b < 14 then 9596484531723708304815402 else 7122233996174837402915271)) else (if b < 16 then 7523212889372873126074718 else (if b < 17 then 6533875957104280089864348 else 8902536008574173504203134))) else (if b < 21 then (if b < 19 then 5275084462959359463021448 else (if b < 20 then 8596576932358561489782085 else 7296915256019920755718804)) else (if b < 23 then (if b < 22 then 8035627290933021627082250 else 7450300058854790151798527) else (if b < 24 then 7299077687142642913988580 else 6613823711207790944902097))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6368937684752206131232492 else (if b < 27 then 6025463968731968369455127 else 5899176517747931845905991)) else (if b < 29 then 5371169491561479997850665 else (if b < 30 then 7457402209031950360514925 else 6144900350685503365172850))) else (if b < 34 then (if b < 32 then 7025294914205029652084767 else (if b < 33 then 9045131083657457795650333 else 7970328063299017434252799)) else (if b < 35 then 6539641323471270896880436 else (if b < 36 then 6079423833510285181894793 else 6856198809069831593856731)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8398636513271508243001862 else (if b < 39 then 6750889894756042308252218 else 7210556122397767775386307)) else (if b < 41 then 6748159293528403967294826 else (if b < 42 then 7213602828405094083469991 else 8898378794026045740919330))) else (if b < 46 then (if b < 44 then 6527415684789843635505528 else (if b < 45 then 8432187034752622091327777 else 6691900874966480253356239)) else (if b < 48 then (if b < 47 then 5597336051083578519547742 else 7877164407114712329454213) else (if b < 49 then 7608600502994626328789475 else 6661223430396286508837508))))))

theorem alpha_row_593 : alphaRow 593 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 593 380000000000000000000000000 alphaValues593
  · intro b
    fin_cases b
    · exact alpha_part_593_0
    · exact alpha_part_593_1
    · exact alpha_part_593_2
    · exact alpha_part_593_3
    · exact alpha_part_593_4
    · exact alpha_part_593_5
    · exact alpha_part_593_6
    · exact alpha_part_593_7
    · exact alpha_part_593_8
    · exact alpha_part_593_9
    · exact alpha_part_593_10
    · exact alpha_part_593_11
    · exact alpha_part_593_12
    · exact alpha_part_593_13
    · exact alpha_part_593_14
    · exact alpha_part_593_15
    · exact alpha_part_593_16
    · exact alpha_part_593_17
    · exact alpha_part_593_18
    · exact alpha_part_593_19
    · exact alpha_part_593_20
    · exact alpha_part_593_21
    · exact alpha_part_593_22
    · exact alpha_part_593_23
    · exact alpha_part_593_24
    · exact alpha_part_593_25
    · exact alpha_part_593_26
    · exact alpha_part_593_27
    · exact alpha_part_593_28
    · exact alpha_part_593_29
    · exact alpha_part_593_30
    · exact alpha_part_593_31
    · exact alpha_part_593_32
    · exact alpha_part_593_33
    · exact alpha_part_593_34
    · exact alpha_part_593_35
    · exact alpha_part_593_36
    · exact alpha_part_593_37
    · exact alpha_part_593_38
    · exact alpha_part_593_39
    · exact alpha_part_593_40
    · exact alpha_part_593_41
    · exact alpha_part_593_42
    · exact alpha_part_593_43
    · exact alpha_part_593_44
    · exact alpha_part_593_45
    · exact alpha_part_593_46
    · exact alpha_part_593_47
    · exact alpha_part_593_48
    · exact alpha_part_593_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
