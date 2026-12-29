module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized543 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175007717346622430675734182 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_543 (col : Nat) : specialized543 col = jrNat 543 col := by
  rfl

def alphaSpecial543 (b : Nat) : Nat :=
  sumNat (fun j => (specialized543 (20*b+j) - if 543 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_543 (b : Nat) : alphaPart 543 b = alphaSpecial543 b := by
  unfold alphaPart alphaSpecial543
  simp only [specialized_correct_543]

theorem alpha_part_543_0 : alphaPart 543 0 = 7493210038303331192078223 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_1 : alphaPart 543 1 = 7220087950291020054600527 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_2 : alphaPart 543 2 = 5971771377629158341595476 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_3 : alphaPart 543 3 = 7219491317188709120453319 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_4 : alphaPart 543 4 = 8720815557496132651461241 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_5 : alphaPart 543 5 = 8911300891585935099194175 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_6 : alphaPart 543 6 = 8139243394568866511919793 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_7 : alphaPart 543 7 = 7640830010013793116152119 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_8 : alphaPart 543 8 = 7156179838617837162114721 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_9 : alphaPart 543 9 = 6174655213902997089060402 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_10 : alphaPart 543 10 = 6703179030053396451791534 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_11 : alphaPart 543 11 = 6258403874806549315881761 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_12 : alphaPart 543 12 = 8480093863156506989173018 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_13 : alphaPart 543 13 = 4775896182641042095589862 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_14 : alphaPart 543 14 = 4160997889549259122582538 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_15 : alphaPart 543 15 = 6807231308789791037417874 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_16 : alphaPart 543 16 = 6542531506279078160577324 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_17 : alphaPart 543 17 = 7867961180816521931739324 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_18 : alphaPart 543 18 = 5721855907455078721741375 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_19 : alphaPart 543 19 = 5179672611296809115630477 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_20 : alphaPart 543 20 = 5870325968095759064923703 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_21 : alphaPart 543 21 = 7662133199550687654828216 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_22 : alphaPart 543 22 = 8432077860134120844931082 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_23 : alphaPart 543 23 = 4846784357044212229188859 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_24 : alphaPart 543 24 = 6046643566631103326240011 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_25 : alphaPart 543 25 = 7123248181597351910415034 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_26 : alphaPart 543 26 = 7455499787650624115884635 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_27 : alphaPart 543 27 = 6220776226856892790649124 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_28 : alphaPart 543 28 = 7653048415432376683204445 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_29 : alphaPart 543 29 = 4972544069445868072187146 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_30 : alphaPart 543 30 = 5826409104206138716525675 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_31 : alphaPart 543 31 = 5877244014200978491726300 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_32 : alphaPart 543 32 = 5961826761022953618557716 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_33 : alphaPart 543 33 = 5606318957936165013924393 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_34 : alphaPart 543 34 = 5130682574563248074226961 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_35 : alphaPart 543 35 = 6367713220052688325245839 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_36 : alphaPart 543 36 = 5419279319927013903265691 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_37 : alphaPart 543 37 = 6333737774134303561135427 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_38 : alphaPart 543 38 = 5244129067893247759751983 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_39 : alphaPart 543 39 = 6574791422850106393612969 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_40 : alphaPart 543 40 = 4968324479815354300493847 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_41 : alphaPart 543 41 = 7024132709398936220827777 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_42 : alphaPart 543 42 = 6021893733056642479342183 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_43 : alphaPart 543 43 = 8584462306004367731229606 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_44 : alphaPart 543 44 = 6638629089634771918028507 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_45 : alphaPart 543 45 = 6621833385872069035332296 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_46 : alphaPart 543 46 = 6066654778963639580335207 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_47 : alphaPart 543 47 = 6547106275823835438295622 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_48 : alphaPart 543 48 = 7525750854985836323623725 := by
  rw [alpha_special_eq_543]
  decide +kernel
theorem alpha_part_543_49 : alphaPart 543 49 = 7464724642386868743498102 := by
  rw [alpha_special_eq_543]
  decide +kernel

def alphaValues543 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7493210038303331192078223 else (if b < 2 then 7220087950291020054600527 else 5971771377629158341595476)) else (if b < 4 then 7219491317188709120453319 else (if b < 5 then 8720815557496132651461241 else 8911300891585935099194175))) else (if b < 9 then (if b < 7 then 8139243394568866511919793 else (if b < 8 then 7640830010013793116152119 else 7156179838617837162114721)) else (if b < 10 then 6174655213902997089060402 else (if b < 11 then 6703179030053396451791534 else 6258403874806549315881761)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8480093863156506989173018 else (if b < 14 then 4775896182641042095589862 else 4160997889549259122582538)) else (if b < 16 then 6807231308789791037417874 else (if b < 17 then 6542531506279078160577324 else 7867961180816521931739324))) else (if b < 21 then (if b < 19 then 5721855907455078721741375 else (if b < 20 then 5179672611296809115630477 else 5870325968095759064923703)) else (if b < 23 then (if b < 22 then 7662133199550687654828216 else 8432077860134120844931082) else (if b < 24 then 4846784357044212229188859 else 6046643566631103326240011))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7123248181597351910415034 else (if b < 27 then 7455499787650624115884635 else 6220776226856892790649124)) else (if b < 29 then 7653048415432376683204445 else (if b < 30 then 4972544069445868072187146 else 5826409104206138716525675))) else (if b < 34 then (if b < 32 then 5877244014200978491726300 else (if b < 33 then 5961826761022953618557716 else 5606318957936165013924393)) else (if b < 35 then 5130682574563248074226961 else (if b < 36 then 6367713220052688325245839 else 5419279319927013903265691)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6333737774134303561135427 else (if b < 39 then 5244129067893247759751983 else 6574791422850106393612969)) else (if b < 41 then 4968324479815354300493847 else (if b < 42 then 7024132709398936220827777 else 6021893733056642479342183))) else (if b < 46 then (if b < 44 then 8584462306004367731229606 else (if b < 45 then 6638629089634771918028507 else 6621833385872069035332296)) else (if b < 48 then (if b < 47 then 6066654778963639580335207 else 6547106275823835438295622) else (if b < 49 then 7525750854985836323623725 else 7464724642386868743498102))))))

theorem alpha_row_543 : alphaRow 543 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 543 380000000000000000000000000 alphaValues543
  · intro b
    fin_cases b
    · exact alpha_part_543_0
    · exact alpha_part_543_1
    · exact alpha_part_543_2
    · exact alpha_part_543_3
    · exact alpha_part_543_4
    · exact alpha_part_543_5
    · exact alpha_part_543_6
    · exact alpha_part_543_7
    · exact alpha_part_543_8
    · exact alpha_part_543_9
    · exact alpha_part_543_10
    · exact alpha_part_543_11
    · exact alpha_part_543_12
    · exact alpha_part_543_13
    · exact alpha_part_543_14
    · exact alpha_part_543_15
    · exact alpha_part_543_16
    · exact alpha_part_543_17
    · exact alpha_part_543_18
    · exact alpha_part_543_19
    · exact alpha_part_543_20
    · exact alpha_part_543_21
    · exact alpha_part_543_22
    · exact alpha_part_543_23
    · exact alpha_part_543_24
    · exact alpha_part_543_25
    · exact alpha_part_543_26
    · exact alpha_part_543_27
    · exact alpha_part_543_28
    · exact alpha_part_543_29
    · exact alpha_part_543_30
    · exact alpha_part_543_31
    · exact alpha_part_543_32
    · exact alpha_part_543_33
    · exact alpha_part_543_34
    · exact alpha_part_543_35
    · exact alpha_part_543_36
    · exact alpha_part_543_37
    · exact alpha_part_543_38
    · exact alpha_part_543_39
    · exact alpha_part_543_40
    · exact alpha_part_543_41
    · exact alpha_part_543_42
    · exact alpha_part_543_43
    · exact alpha_part_543_44
    · exact alpha_part_543_45
    · exact alpha_part_543_46
    · exact alpha_part_543_47
    · exact alpha_part_543_48
    · exact alpha_part_543_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
