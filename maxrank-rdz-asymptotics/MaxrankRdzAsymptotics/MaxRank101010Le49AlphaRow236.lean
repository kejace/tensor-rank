module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized236 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179438085482309149854038539 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_236 (col : Nat) : specialized236 col = jrNat 236 col := by
  rfl

def alphaSpecial236 (b : Nat) : Nat :=
  sumNat (fun j => (specialized236 (20*b+j) - if 236 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_236 (b : Nat) : alphaPart 236 b = alphaSpecial236 b := by
  unfold alphaPart alphaSpecial236
  simp only [specialized_correct_236]

theorem alpha_part_236_0 : alphaPart 236 0 = 5392709093308097177187534 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_1 : alphaPart 236 1 = 4043484803348715921015919 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_2 : alphaPart 236 2 = 4325166504490246817535530 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_3 : alphaPart 236 3 = 5432901985657743344812378 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_4 : alphaPart 236 4 = 5361617709175395107476475 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_5 : alphaPart 236 5 = 4855363802814308340852243 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_6 : alphaPart 236 6 = 4742181746933211746029365 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_7 : alphaPart 236 7 = 4676370630116077158081073 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_8 : alphaPart 236 8 = 5072604573611598089729827 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_9 : alphaPart 236 9 = 4207159210237918140905179 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_10 : alphaPart 236 10 = 6558345207380159070002170 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_11 : alphaPart 236 11 = 5735741718193689999024311 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_12 : alphaPart 236 12 = 4411243673380108650114937 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_13 : alphaPart 236 13 = 5868498544985040219299895 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_14 : alphaPart 236 14 = 5451249248789752465999360 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_15 : alphaPart 236 15 = 5375867940062479979142657 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_16 : alphaPart 236 16 = 4308194706238756271819917 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_17 : alphaPart 236 17 = 3141960102762767841771083 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_18 : alphaPart 236 18 = 5784274187114505176442736 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_19 : alphaPart 236 19 = 4676819401359508662266816 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_20 : alphaPart 236 20 = 4147687864643102755347899 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_21 : alphaPart 236 21 = 4062001991967849102143522 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_22 : alphaPart 236 22 = 6054728898674143655500928 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_23 : alphaPart 236 23 = 4863773379536517714611875 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_24 : alphaPart 236 24 = 3206748386222529428212424 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_25 : alphaPart 236 25 = 5865846997526557989368119 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_26 : alphaPart 236 26 = 4613183293167332840303751 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_27 : alphaPart 236 27 = 5345623177626459730414098 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_28 : alphaPart 236 28 = 4157176747224064884888388 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_29 : alphaPart 236 29 = 4107142112311435718322587 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_30 : alphaPart 236 30 = 5470353314200027983091322 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_31 : alphaPart 236 31 = 3912864486145591548840909 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_32 : alphaPart 236 32 = 5368567257814682068377200 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_33 : alphaPart 236 33 = 4031871052098520317430113 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_34 : alphaPart 236 34 = 5855420156215558848785437 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_35 : alphaPart 236 35 = 5289176522736656660235799 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_36 : alphaPart 236 36 = 5421928570286104990995445 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_37 : alphaPart 236 37 = 7447182208925277684358020 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_38 : alphaPart 236 38 = 4248097891337957820542322 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_39 : alphaPart 236 39 = 4199513992927714453023883 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_40 : alphaPart 236 40 = 5046256403137482699239423 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_41 : alphaPart 236 41 = 5948064279222305318313464 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_42 : alphaPart 236 42 = 6036607834903066693169338 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_43 : alphaPart 236 43 = 4132719014296966260350958 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_44 : alphaPart 236 44 = 8304004623932697470945126 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_45 : alphaPart 236 45 = 4539715581382357284197362 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_46 : alphaPart 236 46 = 6669443377277863045739629 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_47 : alphaPart 236 47 = 4395510004278930315845831 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_48 : alphaPart 236 48 = 7221279587996082760853894 := by
  rw [alpha_special_eq_236]
  decide +kernel
theorem alpha_part_236_49 : alphaPart 236 49 = 5715903427988722157817034 := by
  rw [alpha_special_eq_236]
  decide +kernel

def alphaValues236 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5392709093308097177187534 else (if b < 2 then 4043484803348715921015919 else 4325166504490246817535530)) else (if b < 4 then 5432901985657743344812378 else (if b < 5 then 5361617709175395107476475 else 4855363802814308340852243))) else (if b < 9 then (if b < 7 then 4742181746933211746029365 else (if b < 8 then 4676370630116077158081073 else 5072604573611598089729827)) else (if b < 10 then 4207159210237918140905179 else (if b < 11 then 6558345207380159070002170 else 5735741718193689999024311)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4411243673380108650114937 else (if b < 14 then 5868498544985040219299895 else 5451249248789752465999360)) else (if b < 16 then 5375867940062479979142657 else (if b < 17 then 4308194706238756271819917 else 3141960102762767841771083))) else (if b < 21 then (if b < 19 then 5784274187114505176442736 else (if b < 20 then 4676819401359508662266816 else 4147687864643102755347899)) else (if b < 23 then (if b < 22 then 4062001991967849102143522 else 6054728898674143655500928) else (if b < 24 then 4863773379536517714611875 else 3206748386222529428212424))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5865846997526557989368119 else (if b < 27 then 4613183293167332840303751 else 5345623177626459730414098)) else (if b < 29 then 4157176747224064884888388 else (if b < 30 then 4107142112311435718322587 else 5470353314200027983091322))) else (if b < 34 then (if b < 32 then 3912864486145591548840909 else (if b < 33 then 5368567257814682068377200 else 4031871052098520317430113)) else (if b < 35 then 5855420156215558848785437 else (if b < 36 then 5289176522736656660235799 else 5421928570286104990995445)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7447182208925277684358020 else (if b < 39 then 4248097891337957820542322 else 4199513992927714453023883)) else (if b < 41 then 5046256403137482699239423 else (if b < 42 then 5948064279222305318313464 else 6036607834903066693169338))) else (if b < 46 then (if b < 44 then 4132719014296966260350958 else (if b < 45 then 8304004623932697470945126 else 4539715581382357284197362)) else (if b < 48 then (if b < 47 then 6669443377277863045739629 else 4395510004278930315845831) else (if b < 49 then 7221279587996082760853894 else 5715903427988722157817034))))))

theorem alpha_row_236 : alphaRow 236 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 236 380000000000000000000000000 alphaValues236
  · intro b
    fin_cases b
    · exact alpha_part_236_0
    · exact alpha_part_236_1
    · exact alpha_part_236_2
    · exact alpha_part_236_3
    · exact alpha_part_236_4
    · exact alpha_part_236_5
    · exact alpha_part_236_6
    · exact alpha_part_236_7
    · exact alpha_part_236_8
    · exact alpha_part_236_9
    · exact alpha_part_236_10
    · exact alpha_part_236_11
    · exact alpha_part_236_12
    · exact alpha_part_236_13
    · exact alpha_part_236_14
    · exact alpha_part_236_15
    · exact alpha_part_236_16
    · exact alpha_part_236_17
    · exact alpha_part_236_18
    · exact alpha_part_236_19
    · exact alpha_part_236_20
    · exact alpha_part_236_21
    · exact alpha_part_236_22
    · exact alpha_part_236_23
    · exact alpha_part_236_24
    · exact alpha_part_236_25
    · exact alpha_part_236_26
    · exact alpha_part_236_27
    · exact alpha_part_236_28
    · exact alpha_part_236_29
    · exact alpha_part_236_30
    · exact alpha_part_236_31
    · exact alpha_part_236_32
    · exact alpha_part_236_33
    · exact alpha_part_236_34
    · exact alpha_part_236_35
    · exact alpha_part_236_36
    · exact alpha_part_236_37
    · exact alpha_part_236_38
    · exact alpha_part_236_39
    · exact alpha_part_236_40
    · exact alpha_part_236_41
    · exact alpha_part_236_42
    · exact alpha_part_236_43
    · exact alpha_part_236_44
    · exact alpha_part_236_45
    · exact alpha_part_236_46
    · exact alpha_part_236_47
    · exact alpha_part_236_48
    · exact alpha_part_236_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
