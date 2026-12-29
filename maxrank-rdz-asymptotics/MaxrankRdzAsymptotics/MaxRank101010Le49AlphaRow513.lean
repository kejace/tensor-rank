module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized513 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178448943461909553085098751 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_513 (col : Nat) : specialized513 col = jrNat 513 col := by
  rfl

def alphaSpecial513 (b : Nat) : Nat :=
  sumNat (fun j => (specialized513 (20*b+j) - if 513 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_513 (b : Nat) : alphaPart 513 b = alphaSpecial513 b := by
  unfold alphaPart alphaSpecial513
  simp only [specialized_correct_513]

theorem alpha_part_513_0 : alphaPart 513 0 = 4757162249423193066883289 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_1 : alphaPart 513 1 = 4363278998637785776456259 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_2 : alphaPart 513 2 = 6778945866997895993810290 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_3 : alphaPart 513 3 = 9250842464756589133230917 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_4 : alphaPart 513 4 = 5645017346557489203974565 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_5 : alphaPart 513 5 = 6011063231710238099921958 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_6 : alphaPart 513 6 = 4609357042470042740649022 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_7 : alphaPart 513 7 = 6088953363767003300056843 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_8 : alphaPart 513 8 = 5663975541049131147757672 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_9 : alphaPart 513 9 = 6223220601661084028807019 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_10 : alphaPart 513 10 = 6549159104295811357953362 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_11 : alphaPart 513 11 = 8001551565419063122174042 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_12 : alphaPart 513 12 = 7229251240693550120656974 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_13 : alphaPart 513 13 = 4757510095443394125890971 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_14 : alphaPart 513 14 = 6309935464851103516966523 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_15 : alphaPart 513 15 = 7529977912618201972786918 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_16 : alphaPart 513 16 = 7037945034841920742976104 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_17 : alphaPart 513 17 = 6144719613010072684822352 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_18 : alphaPart 513 18 = 6104978290521779433728686 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_19 : alphaPart 513 19 = 7659715300312276964262843 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_20 : alphaPart 513 20 = 5603362016055117779136035 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_21 : alphaPart 513 21 = 5868829340130107039521789 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_22 : alphaPart 513 22 = 6302425519947808984008327 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_23 : alphaPart 513 23 = 5605765587317175369326965 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_24 : alphaPart 513 24 = 5829413762649166739099700 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_25 : alphaPart 513 25 = 6756083957929689277940812 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_26 : alphaPart 513 26 = 5796401046893501271824528 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_27 : alphaPart 513 27 = 4096626377445342842605105 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_28 : alphaPart 513 28 = 5277417013446526508358322 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_29 : alphaPart 513 29 = 7640940934026134339542039 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_30 : alphaPart 513 30 = 7751097086749572211691958 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_31 : alphaPart 513 31 = 6654665466948406326540754 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_32 : alphaPart 513 32 = 6603262676779436865467723 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_33 : alphaPart 513 33 = 5033750522878786878258044 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_34 : alphaPart 513 34 = 7351341455450379741378777 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_35 : alphaPart 513 35 = 4996459236628218631086586 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_36 : alphaPart 513 36 = 5102952434908756510042820 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_37 : alphaPart 513 37 = 5827744465610395709476592 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_38 : alphaPart 513 38 = 5800559084882036675793016 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_39 : alphaPart 513 39 = 8500338315057126364721665 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_40 : alphaPart 513 40 = 7125917183604045728330377 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_41 : alphaPart 513 41 = 7093101681844491528575661 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_42 : alphaPart 513 42 = 6607908792257278711946942 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_43 : alphaPart 513 43 = 6866460551296630198099713 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_44 : alphaPart 513 44 = 6090594250130338962842639 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_45 : alphaPart 513 45 = 7424017963332112236804158 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_46 : alphaPart 513 46 = 4552500003327901841270110 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_47 : alphaPart 513 47 = 6530688168837093584534594 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_48 : alphaPart 513 48 = 5729011749077651049374506 := by
  rw [alpha_special_eq_513]
  decide +kernel
theorem alpha_part_513_49 : alphaPart 513 49 = 5751965007716493835646892 := by
  rw [alpha_special_eq_513]
  decide +kernel

def alphaValues513 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4757162249423193066883289 else (if b < 2 then 4363278998637785776456259 else 6778945866997895993810290)) else (if b < 4 then 9250842464756589133230917 else (if b < 5 then 5645017346557489203974565 else 6011063231710238099921958))) else (if b < 9 then (if b < 7 then 4609357042470042740649022 else (if b < 8 then 6088953363767003300056843 else 5663975541049131147757672)) else (if b < 10 then 6223220601661084028807019 else (if b < 11 then 6549159104295811357953362 else 8001551565419063122174042)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7229251240693550120656974 else (if b < 14 then 4757510095443394125890971 else 6309935464851103516966523)) else (if b < 16 then 7529977912618201972786918 else (if b < 17 then 7037945034841920742976104 else 6144719613010072684822352))) else (if b < 21 then (if b < 19 then 6104978290521779433728686 else (if b < 20 then 7659715300312276964262843 else 5603362016055117779136035)) else (if b < 23 then (if b < 22 then 5868829340130107039521789 else 6302425519947808984008327) else (if b < 24 then 5605765587317175369326965 else 5829413762649166739099700))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6756083957929689277940812 else (if b < 27 then 5796401046893501271824528 else 4096626377445342842605105)) else (if b < 29 then 5277417013446526508358322 else (if b < 30 then 7640940934026134339542039 else 7751097086749572211691958))) else (if b < 34 then (if b < 32 then 6654665466948406326540754 else (if b < 33 then 6603262676779436865467723 else 5033750522878786878258044)) else (if b < 35 then 7351341455450379741378777 else (if b < 36 then 4996459236628218631086586 else 5102952434908756510042820)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5827744465610395709476592 else (if b < 39 then 5800559084882036675793016 else 8500338315057126364721665)) else (if b < 41 then 7125917183604045728330377 else (if b < 42 then 7093101681844491528575661 else 6607908792257278711946942))) else (if b < 46 then (if b < 44 then 6866460551296630198099713 else (if b < 45 then 6090594250130338962842639 else 7424017963332112236804158)) else (if b < 48 then (if b < 47 then 4552500003327901841270110 else 6530688168837093584534594) else (if b < 49 then 5729011749077651049374506 else 5751965007716493835646892))))))

theorem alpha_row_513 : alphaRow 513 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 513 380000000000000000000000000 alphaValues513
  · intro b
    fin_cases b
    · exact alpha_part_513_0
    · exact alpha_part_513_1
    · exact alpha_part_513_2
    · exact alpha_part_513_3
    · exact alpha_part_513_4
    · exact alpha_part_513_5
    · exact alpha_part_513_6
    · exact alpha_part_513_7
    · exact alpha_part_513_8
    · exact alpha_part_513_9
    · exact alpha_part_513_10
    · exact alpha_part_513_11
    · exact alpha_part_513_12
    · exact alpha_part_513_13
    · exact alpha_part_513_14
    · exact alpha_part_513_15
    · exact alpha_part_513_16
    · exact alpha_part_513_17
    · exact alpha_part_513_18
    · exact alpha_part_513_19
    · exact alpha_part_513_20
    · exact alpha_part_513_21
    · exact alpha_part_513_22
    · exact alpha_part_513_23
    · exact alpha_part_513_24
    · exact alpha_part_513_25
    · exact alpha_part_513_26
    · exact alpha_part_513_27
    · exact alpha_part_513_28
    · exact alpha_part_513_29
    · exact alpha_part_513_30
    · exact alpha_part_513_31
    · exact alpha_part_513_32
    · exact alpha_part_513_33
    · exact alpha_part_513_34
    · exact alpha_part_513_35
    · exact alpha_part_513_36
    · exact alpha_part_513_37
    · exact alpha_part_513_38
    · exact alpha_part_513_39
    · exact alpha_part_513_40
    · exact alpha_part_513_41
    · exact alpha_part_513_42
    · exact alpha_part_513_43
    · exact alpha_part_513_44
    · exact alpha_part_513_45
    · exact alpha_part_513_46
    · exact alpha_part_513_47
    · exact alpha_part_513_48
    · exact alpha_part_513_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
