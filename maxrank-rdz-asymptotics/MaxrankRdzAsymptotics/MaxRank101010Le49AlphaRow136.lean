module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized136 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177441643437993102472368189 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_136 (col : Nat) : specialized136 col = jrNat 136 col := by
  rfl

def alphaSpecial136 (b : Nat) : Nat :=
  sumNat (fun j => (specialized136 (20*b+j) - if 136 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_136 (b : Nat) : alphaPart 136 b = alphaSpecial136 b := by
  unfold alphaPart alphaSpecial136
  simp only [specialized_correct_136]

theorem alpha_part_136_0 : alphaPart 136 0 = 4793482391668790795886186 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_1 : alphaPart 136 1 = 5121899203196508548595463 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_2 : alphaPart 136 2 = 4939319497282675078911425 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_3 : alphaPart 136 3 = 4437584797489489011318227 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_4 : alphaPart 136 4 = 5316910139589205348009761 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_5 : alphaPart 136 5 = 3978476166684526531182064 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_6 : alphaPart 136 6 = 4174943679534668042930214 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_7 : alphaPart 136 7 = 5300020942796492182913350 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_8 : alphaPart 136 8 = 4872425196987442592098834 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_9 : alphaPart 136 9 = 5312255108243710977472507 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_10 : alphaPart 136 10 = 4430658307377375366015387 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_11 : alphaPart 136 11 = 5536933549038287341616392 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_12 : alphaPart 136 12 = 4382995197647579556224917 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_13 : alphaPart 136 13 = 6838824570241732192222829 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_14 : alphaPart 136 14 = 5745377451723996905574902 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_15 : alphaPart 136 15 = 4400049361098251950297981 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_16 : alphaPart 136 16 = 5357395985813942248048976 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_17 : alphaPart 136 17 = 6050961367171815088024314 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_18 : alphaPart 136 18 = 5452134439249403643036825 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_19 : alphaPart 136 19 = 3900492770015356269281928 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_20 : alphaPart 136 20 = 3376692978685303058671389 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_21 : alphaPart 136 21 = 4616251265108567140349369 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_22 : alphaPart 136 22 = 4354237340047421307223901 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_23 : alphaPart 136 23 = 4306503570898607930580629 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_24 : alphaPart 136 24 = 4632883410197996182152688 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_25 : alphaPart 136 25 = 3610426484118883089539922 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_26 : alphaPart 136 26 = 5509193459014126421552936 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_27 : alphaPart 136 27 = 5030984652380670989372238 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_28 : alphaPart 136 28 = 2567283992527191412968575 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_29 : alphaPart 136 29 = 5840716497390492803142552 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_30 : alphaPart 136 30 = 4271809331836007867046112 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_31 : alphaPart 136 31 = 4291316237132976169597648 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_32 : alphaPart 136 32 = 4875029416195819717610212 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_33 : alphaPart 136 33 = 3629632989159255367763850 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_34 : alphaPart 136 34 = 7772894417510548388631098 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_35 : alphaPart 136 35 = 4999793321066740411070425 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_36 : alphaPart 136 36 = 5833031931535887680668218 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_37 : alphaPart 136 37 = 6225723457207280859750316 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_38 : alphaPart 136 38 = 5647113874390656091521183 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_39 : alphaPart 136 39 = 4811945528085150139919830 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_40 : alphaPart 136 40 = 4973995497251636209438619 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_41 : alphaPart 136 41 = 3634980670335957311965977 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_42 : alphaPart 136 42 = 4689554079193827482053156 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_43 : alphaPart 136 43 = 5106769048151870824834121 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_44 : alphaPart 136 44 = 5011625916011278675500670 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_45 : alphaPart 136 45 = 5041384430565751041786256 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_46 : alphaPart 136 46 = 5206422830838101144979940 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_47 : alphaPart 136 47 = 4960714316440345408587817 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_48 : alphaPart 136 48 = 4722672420585620440790762 := by
  rw [alpha_special_eq_136]
  decide +kernel
theorem alpha_part_136_49 : alphaPart 136 49 = 5954227728663444348797974 := by
  rw [alpha_special_eq_136]
  decide +kernel

def alphaValues136 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4793482391668790795886186 else (if b < 2 then 5121899203196508548595463 else 4939319497282675078911425)) else (if b < 4 then 4437584797489489011318227 else (if b < 5 then 5316910139589205348009761 else 3978476166684526531182064))) else (if b < 9 then (if b < 7 then 4174943679534668042930214 else (if b < 8 then 5300020942796492182913350 else 4872425196987442592098834)) else (if b < 10 then 5312255108243710977472507 else (if b < 11 then 4430658307377375366015387 else 5536933549038287341616392)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4382995197647579556224917 else (if b < 14 then 6838824570241732192222829 else 5745377451723996905574902)) else (if b < 16 then 4400049361098251950297981 else (if b < 17 then 5357395985813942248048976 else 6050961367171815088024314))) else (if b < 21 then (if b < 19 then 5452134439249403643036825 else (if b < 20 then 3900492770015356269281928 else 3376692978685303058671389)) else (if b < 23 then (if b < 22 then 4616251265108567140349369 else 4354237340047421307223901) else (if b < 24 then 4306503570898607930580629 else 4632883410197996182152688))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3610426484118883089539922 else (if b < 27 then 5509193459014126421552936 else 5030984652380670989372238)) else (if b < 29 then 2567283992527191412968575 else (if b < 30 then 5840716497390492803142552 else 4271809331836007867046112))) else (if b < 34 then (if b < 32 then 4291316237132976169597648 else (if b < 33 then 4875029416195819717610212 else 3629632989159255367763850)) else (if b < 35 then 7772894417510548388631098 else (if b < 36 then 4999793321066740411070425 else 5833031931535887680668218)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6225723457207280859750316 else (if b < 39 then 5647113874390656091521183 else 4811945528085150139919830)) else (if b < 41 then 4973995497251636209438619 else (if b < 42 then 3634980670335957311965977 else 4689554079193827482053156))) else (if b < 46 then (if b < 44 then 5106769048151870824834121 else (if b < 45 then 5011625916011278675500670 else 5041384430565751041786256)) else (if b < 48 then (if b < 47 then 5206422830838101144979940 else 4960714316440345408587817) else (if b < 49 then 4722672420585620440790762 else 5954227728663444348797974))))))

theorem alpha_row_136 : alphaRow 136 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 136 380000000000000000000000000 alphaValues136
  · intro b
    fin_cases b
    · exact alpha_part_136_0
    · exact alpha_part_136_1
    · exact alpha_part_136_2
    · exact alpha_part_136_3
    · exact alpha_part_136_4
    · exact alpha_part_136_5
    · exact alpha_part_136_6
    · exact alpha_part_136_7
    · exact alpha_part_136_8
    · exact alpha_part_136_9
    · exact alpha_part_136_10
    · exact alpha_part_136_11
    · exact alpha_part_136_12
    · exact alpha_part_136_13
    · exact alpha_part_136_14
    · exact alpha_part_136_15
    · exact alpha_part_136_16
    · exact alpha_part_136_17
    · exact alpha_part_136_18
    · exact alpha_part_136_19
    · exact alpha_part_136_20
    · exact alpha_part_136_21
    · exact alpha_part_136_22
    · exact alpha_part_136_23
    · exact alpha_part_136_24
    · exact alpha_part_136_25
    · exact alpha_part_136_26
    · exact alpha_part_136_27
    · exact alpha_part_136_28
    · exact alpha_part_136_29
    · exact alpha_part_136_30
    · exact alpha_part_136_31
    · exact alpha_part_136_32
    · exact alpha_part_136_33
    · exact alpha_part_136_34
    · exact alpha_part_136_35
    · exact alpha_part_136_36
    · exact alpha_part_136_37
    · exact alpha_part_136_38
    · exact alpha_part_136_39
    · exact alpha_part_136_40
    · exact alpha_part_136_41
    · exact alpha_part_136_42
    · exact alpha_part_136_43
    · exact alpha_part_136_44
    · exact alpha_part_136_45
    · exact alpha_part_136_46
    · exact alpha_part_136_47
    · exact alpha_part_136_48
    · exact alpha_part_136_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
