module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized587 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r5 col / rDen col % 65536) + 1142759785182944097500728 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r15 col / rDen col % 65536) + 1199007379749361814605404 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r25 col / rDen col % 65536) + 1134724544639030290898481 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r35 col / rDen col % 65536) + 1206304553197477867916092 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r45 col / rDen col % 65536) + 1248035775755404951570828 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r55 col / rDen col % 65536) + 1301094466605337769184496 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r65 col / rDen col % 65536) + 1078838398243727576649701 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r75 col / rDen col % 65536) + 1429992046937367809578176 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r85 col / rDen col % 65536) + 1185416213085943357087336 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r95 col / rDen col % 65536) + 1208524913671808396555281 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r105 col / rDen col % 65536) + 1251518600385402178873936 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r115 col / rDen col % 65536) + 921806900556026883220873 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r125 col / rDen col % 65536) + 1186177405467447955376644 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r135 col / rDen col % 65536) + 1232979425038087446259118 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r145 col / rDen col % 65536) + 1291698863262589983419387 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r155 col / rDen col % 65536) + 1283669217584524803725832 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r165 col / rDen col % 65536) + 1342566884449456536875264 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r175 col / rDen col % 65536) + 1218363537095799613290364 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r185 col / rDen col % 65536) + 1003756304063288676860782 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r195 col / rDen col % 65536) + 1223074570837185615411720 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r205 col / rDen col % 65536) + 1207516252724046253246648 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r215 col / rDen col % 65536) + 1388072598697962874704820 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r225 col / rDen col % 65536) + 1201596641874489778074792 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r235 col / rDen col % 65536) + 1097856418832029094023474 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r245 col / rDen col % 65536) + 1022792972088923145636156 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r255 col / rDen col % 65536) + 1253454453596796850523317 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r265 col / rDen col % 65536) + 1208671251243639828666880 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r275 col / rDen col % 65536) + 1123514009157667734759538 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r285 col / rDen col % 65536) + 1199223369686875761634785 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r295 col / rDen col % 65536) + 1159649484325710031020308 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r305 col / rDen col % 65536) + 1206139560378206802672814 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r315 col / rDen col % 65536) + 1200079663087288149662422 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r325 col / rDen col % 65536) + 1187584303585755855744351 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r335 col / rDen col % 65536) + 1190451334125532834273160 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r345 col / rDen col % 65536) + 1215589225168695422367534 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r355 col / rDen col % 65536) + 1130173727169166789633616 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r365 col / rDen col % 65536) + 1184667522303232614413084 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r375 col / rDen col % 65536) + 1084449379458183165410899 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r385 col / rDen col % 65536) + 1169918647488090881545326 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r395 col / rDen col % 65536) + 1272795676996997843611519 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r405 col / rDen col % 65536) + 1250755050521244301601396 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r415 col / rDen col % 65536) + 1168949940558966222439701 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r425 col / rDen col % 65536) + 1376009519933102084666616 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r435 col / rDen col % 65536) + 1267732839782713661748623 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r445 col / rDen col % 65536) + 1208582120697838537171108 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r455 col / rDen col % 65536) + 1211540290669488315570221 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r465 col / rDen col % 65536) + 1197835183758120955880743 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r475 col / rDen col % 65536) + 1095076923132736818673686 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r485 col / rDen col % 65536) + 982390145053590301172706 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177968802875590080604360545 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_587 (col : Nat) : specialized587 col = jrNat 587 col := by
  rfl

def alphaSpecial587 (b : Nat) : Nat :=
  sumNat (fun j => (specialized587 (20*b+j) - if 587 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_587 (b : Nat) : alphaPart 587 b = alphaSpecial587 b := by
  unfold alphaPart alphaSpecial587
  simp only [specialized_correct_587]

theorem alpha_part_587_0 : alphaPart 587 0 = 5688898889635820412707808 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_1 : alphaPart 587 1 = 6896152628772384509777459 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_2 : alphaPart 587 2 = 6224637892009223174872909 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_3 : alphaPart 587 3 = 6440782679970197953004609 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_4 : alphaPart 587 4 = 4835191692467949148897630 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_5 : alphaPart 587 5 = 5614724210880490015690769 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_6 : alphaPart 587 6 = 5597431669366958686871988 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_7 : alphaPart 587 7 = 5348380141715762053178682 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_8 : alphaPart 587 8 = 5600210153478794014199328 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_9 : alphaPart 587 9 = 5799039483790636661931863 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_10 : alphaPart 587 10 = 5044027078795629258798600 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_11 : alphaPart 587 11 = 6743459129534836172556942 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_12 : alphaPart 587 12 = 5586307216942669313560989 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_13 : alphaPart 587 13 = 4517693311518756109856372 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_14 : alphaPart 587 14 = 6434292972748693767849508 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_15 : alphaPart 587 15 = 4795179200240408547847867 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_16 : alphaPart 587 16 = 5563706864033638557084877 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_17 : alphaPart 587 17 = 6138533743019048760578361 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_18 : alphaPart 587 18 = 6079012084569069875226190 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_19 : alphaPart 587 19 = 4005160353251746285308168 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_20 : alphaPart 587 20 = 6487748959681876526419681 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_21 : alphaPart 587 21 = 5573416282927160138089011 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_22 : alphaPart 587 22 = 5353343252028094240687596 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_23 : alphaPart 587 23 = 4387698139917592886449662 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_24 : alphaPart 587 24 = 6365495747158519924056721 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_25 : alphaPart 587 25 = 5673311555922920403965220 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_26 : alphaPart 587 26 = 5256459855119623694198875 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_27 : alphaPart 587 27 = 6278562985669126175062366 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_28 : alphaPart 587 28 = 5061692912490458140814338 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_29 : alphaPart 587 29 = 5627738925057710434255878 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_30 : alphaPart 587 30 = 4369718431716966298974520 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_31 : alphaPart 587 31 = 3718609331805348264195345 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_32 : alphaPart 587 32 = 5967917111053529624886376 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_33 : alphaPart 587 33 = 5666689813490352232748296 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_34 : alphaPart 587 34 = 4632312594560523479450890 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_35 : alphaPart 587 35 = 4795168856262217285461443 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_36 : alphaPart 587 36 = 4913395400107401343640532 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_37 : alphaPart 587 37 = 3659219947700700183813688 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_38 : alphaPart 587 38 = 8111609211011189318107223 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_39 : alphaPart 587 39 = 4660369595103654076996313 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_40 : alphaPart 587 40 = 5899385883153694770878313 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_41 : alphaPart 587 41 = 4092621519113562101301932 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_42 : alphaPart 587 42 = 6573725503181907917587292 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_43 : alphaPart 587 43 = 4151509059052713979392811 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_44 : alphaPart 587 44 = 7236370347991385791729130 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_45 : alphaPart 587 45 = 5612766259529240133064998 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_46 : alphaPart 587 46 = 5352663931538834920734165 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_47 : alphaPart 587 47 = 5237074774063136376480048 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_48 : alphaPart 587 48 = 3482378571263914861850004 := by
  rw [alpha_special_eq_587]
  decide +kernel
theorem alpha_part_587_49 : alphaPart 587 49 = 6159710402489198838833486 := by
  rw [alpha_special_eq_587]
  decide +kernel

def alphaValues587 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5688898889635820412707808 else (if b < 2 then 6896152628772384509777459 else 6224637892009223174872909)) else (if b < 4 then 6440782679970197953004609 else (if b < 5 then 4835191692467949148897630 else 5614724210880490015690769))) else (if b < 9 then (if b < 7 then 5597431669366958686871988 else (if b < 8 then 5348380141715762053178682 else 5600210153478794014199328)) else (if b < 10 then 5799039483790636661931863 else (if b < 11 then 5044027078795629258798600 else 6743459129534836172556942)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5586307216942669313560989 else (if b < 14 then 4517693311518756109856372 else 6434292972748693767849508)) else (if b < 16 then 4795179200240408547847867 else (if b < 17 then 5563706864033638557084877 else 6138533743019048760578361))) else (if b < 21 then (if b < 19 then 6079012084569069875226190 else (if b < 20 then 4005160353251746285308168 else 6487748959681876526419681)) else (if b < 23 then (if b < 22 then 5573416282927160138089011 else 5353343252028094240687596) else (if b < 24 then 4387698139917592886449662 else 6365495747158519924056721))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5673311555922920403965220 else (if b < 27 then 5256459855119623694198875 else 6278562985669126175062366)) else (if b < 29 then 5061692912490458140814338 else (if b < 30 then 5627738925057710434255878 else 4369718431716966298974520))) else (if b < 34 then (if b < 32 then 3718609331805348264195345 else (if b < 33 then 5967917111053529624886376 else 5666689813490352232748296)) else (if b < 35 then 4632312594560523479450890 else (if b < 36 then 4795168856262217285461443 else 4913395400107401343640532)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3659219947700700183813688 else (if b < 39 then 8111609211011189318107223 else 4660369595103654076996313)) else (if b < 41 then 5899385883153694770878313 else (if b < 42 then 4092621519113562101301932 else 6573725503181907917587292))) else (if b < 46 then (if b < 44 then 4151509059052713979392811 else (if b < 45 then 7236370347991385791729130 else 5612766259529240133064998)) else (if b < 48 then (if b < 47 then 5352663931538834920734165 else 5237074774063136376480048) else (if b < 49 then 3482378571263914861850004 else 6159710402489198838833486))))))

theorem alpha_row_587 : alphaRow 587 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 587 380000000000000000000000000 alphaValues587
  · intro b
    fin_cases b
    · exact alpha_part_587_0
    · exact alpha_part_587_1
    · exact alpha_part_587_2
    · exact alpha_part_587_3
    · exact alpha_part_587_4
    · exact alpha_part_587_5
    · exact alpha_part_587_6
    · exact alpha_part_587_7
    · exact alpha_part_587_8
    · exact alpha_part_587_9
    · exact alpha_part_587_10
    · exact alpha_part_587_11
    · exact alpha_part_587_12
    · exact alpha_part_587_13
    · exact alpha_part_587_14
    · exact alpha_part_587_15
    · exact alpha_part_587_16
    · exact alpha_part_587_17
    · exact alpha_part_587_18
    · exact alpha_part_587_19
    · exact alpha_part_587_20
    · exact alpha_part_587_21
    · exact alpha_part_587_22
    · exact alpha_part_587_23
    · exact alpha_part_587_24
    · exact alpha_part_587_25
    · exact alpha_part_587_26
    · exact alpha_part_587_27
    · exact alpha_part_587_28
    · exact alpha_part_587_29
    · exact alpha_part_587_30
    · exact alpha_part_587_31
    · exact alpha_part_587_32
    · exact alpha_part_587_33
    · exact alpha_part_587_34
    · exact alpha_part_587_35
    · exact alpha_part_587_36
    · exact alpha_part_587_37
    · exact alpha_part_587_38
    · exact alpha_part_587_39
    · exact alpha_part_587_40
    · exact alpha_part_587_41
    · exact alpha_part_587_42
    · exact alpha_part_587_43
    · exact alpha_part_587_44
    · exact alpha_part_587_45
    · exact alpha_part_587_46
    · exact alpha_part_587_47
    · exact alpha_part_587_48
    · exact alpha_part_587_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
