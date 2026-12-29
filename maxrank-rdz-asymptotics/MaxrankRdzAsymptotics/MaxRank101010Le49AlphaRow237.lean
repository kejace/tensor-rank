module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized237 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217493101481558008419828 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r987 col / rDen col % 65536))) + (1253054944784120915387738 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r997 col / rDen col % 65536))) + (1132582523986819256543721 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1007 col / rDen col % 65536))) + (1204344059339605779973168 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1017 col / rDen col % 65536))) + (1095792806914785588411760 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1027 col / rDen col % 65536))) + (1207625517861083740059160 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1037 col / rDen col % 65536))) + (982809401319481887361101 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1047 col / rDen col % 65536))) + (1113676965050161175874221 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1057 col / rDen col % 65536))) + (1201465284405361825445026 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1067 col / rDen col % 65536))) + (1200462521550674095546691 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1077 col / rDen col % 65536))) + (1222748207336490325559338 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1087 col / rDen col % 65536))) + (1053358770629265831912452 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1097 col / rDen col % 65536))) + (1282383494849988606251992 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1107 col / rDen col % 65536))) + (1188276170528758832990080 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1117 col / rDen col % 65536))) + (1368697396335177861129950 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1127 col / rDen col % 65536))) + (1222259548643223649218538 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1137 col / rDen col % 65536))) + (1284381662924435495954272 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1147 col / rDen col % 65536))) + (1223401176328831322349037 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1157 col / rDen col % 65536))) + (1023139442176417878441034 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1167 col / rDen col % 65536))) + (1318297327612635470048628 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1177 col / rDen col % 65536))) + (1212884863992242176168900 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1187 col / rDen col % 65536))) + (1247292558732168887539104 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1197 col / rDen col % 65536))) + (1235949715475820264029268 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1207 col / rDen col % 65536))) + (1478364671362065558436357 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1217 col / rDen col % 65536))) + (1390358169904502746716168 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1227 col / rDen col % 65536))) + (1231155669541520994030602 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1237 col / rDen col % 65536))) + (1167296098628589554652160 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1247 col / rDen col % 65536))) + (1377863363945242251815068 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1257 col / rDen col % 65536))) + (1206522664432401376777512 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1267 col / rDen col % 65536))) + (1223387538410475451985318 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1277 col / rDen col % 65536))) + (1263702466835954220187030 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1287 col / rDen col % 65536))) + (1208888425833588313236298 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1297 col / rDen col % 65536))) + (1249411756284847914915526 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1307 col / rDen col % 65536))) + (1206986678880456385019938 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1317 col / rDen col % 65536))) + (1207883024133777390558465 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1327 col / rDen col % 65536))) + (1117416356764358350599120 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1337 col / rDen col % 65536))) + (1521381001622194668357788 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1347 col / rDen col % 65536))) + (1416180394088234698392796 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1357 col / rDen col % 65536))) + (1244147331016791325581901 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1367 col / rDen col % 65536))) + (1175803120804307887444315 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1377 col / rDen col % 65536))) + (1122342637952239978439640 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1387 col / rDen col % 65536))) + (1229643517871904384185301 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1397 col / rDen col % 65536))) + (1306230437613703510097076 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1407 col / rDen col % 65536))) + (1240211916099598831019742 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1417 col / rDen col % 65536))) + (1080396198832444256622505 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1427 col / rDen col % 65536))) + (1293297259511053262208061 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1437 col / rDen col % 65536))) + (1144805342070320230432618 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1447 col / rDen col % 65536))) + (1142454231271493994186510 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1457 col / rDen col % 65536))) + (1132939685949421543026791 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178321827017660603234345097 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_237 (col : Nat) : specialized237 col = jrNat 237 col := by
  rfl

def alphaSpecial237 (b : Nat) : Nat :=
  sumNat (fun j => (specialized237 (20*b+j) - if 237 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_237 (b : Nat) : alphaPart 237 b = alphaSpecial237 b := by
  unfold alphaPart alphaSpecial237
  simp only [specialized_correct_237]

theorem alpha_part_237_0 : alphaPart 237 0 = 5194768286892372942451349 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_1 : alphaPart 237 1 = 5036771800231567306324894 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_2 : alphaPart 237 2 = 5255616720204244209259908 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_3 : alphaPart 237 3 = 4545459833894352326194117 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_4 : alphaPart 237 4 = 5143654676628320637663905 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_5 : alphaPart 237 5 = 4487366828147890192570180 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_6 : alphaPart 237 6 = 6368539451327123100188934 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_7 : alphaPart 237 7 = 4929404006965435672992575 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_8 : alphaPart 237 8 = 5359333422005629842449655 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_9 : alphaPart 237 9 = 6652058301159236806611912 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_10 : alphaPart 237 10 = 5982732455235822040179503 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_11 : alphaPart 237 11 = 4847965698779874571318786 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_12 : alphaPart 237 12 = 4097601469450044307468408 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_13 : alphaPart 237 13 = 5695230885874006107290232 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_14 : alphaPart 237 14 = 5827003293678504707593053 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_15 : alphaPart 237 15 = 5568582927438392864427021 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_16 : alphaPart 237 16 = 5641825873629228918446594 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_17 : alphaPart 237 17 = 4893741081793927520020945 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_18 : alphaPart 237 18 = 4963671255091615758897690 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_19 : alphaPart 237 19 = 5288438347391505984499277 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_20 : alphaPart 237 20 = 5090210671976964463145524 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_21 : alphaPart 237 21 = 6436381003408256882205678 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_22 : alphaPart 237 22 = 5168999304666183130559183 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_23 : alphaPart 237 23 = 5293305992046623635058539 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_24 : alphaPart 237 24 = 5506458985369145784833356 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_25 : alphaPart 237 25 = 4566400246669063252953701 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_26 : alphaPart 237 26 = 5188796599226249757524588 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_27 : alphaPart 237 27 = 5420394110664092946231901 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_28 : alphaPart 237 28 = 4612173254173660899322266 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_29 : alphaPart 237 29 = 5542409607934046577450255 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_30 : alphaPart 237 30 = 5010052892547116292567546 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_31 : alphaPart 237 31 = 7098995804016676446185449 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_32 : alphaPart 237 32 = 5820944982700036271774992 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_33 : alphaPart 237 33 = 4565445164902665729166887 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_34 : alphaPart 237 34 = 5910025204878560861448239 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_35 : alphaPart 237 35 = 6188152077598938247345833 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_36 : alphaPart 237 36 = 6565305801326545122251216 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_37 : alphaPart 237 37 = 4814613159569418282431936 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_38 : alphaPart 237 38 = 5825856662005017480224013 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_39 : alphaPart 237 39 = 5299180204680742376107255 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_40 : alphaPart 237 40 = 5088284570403063647986992 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_41 : alphaPart 237 41 = 5337610098222640534267462 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_42 : alphaPart 237 42 = 6043539046461000668683606 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_43 : alphaPart 237 43 = 4439611177172975387393083 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_44 : alphaPart 237 44 = 5118645912203168984807670 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_45 : alphaPart 237 45 = 5269348544774606503696962 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_46 : alphaPart 237 46 = 5420590323745918486277621 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_47 : alphaPart 237 47 = 4807909406910153144893127 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_48 : alphaPart 237 48 = 5811985545887637687706295 := by
  rw [alpha_special_eq_237]
  decide +kernel
theorem alpha_part_237_49 : alphaPart 237 49 = 7629061913123568866612266 := by
  rw [alpha_special_eq_237]
  decide +kernel

def alphaValues237 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5194768286892372942451349 else (if b < 2 then 5036771800231567306324894 else 5255616720204244209259908)) else (if b < 4 then 4545459833894352326194117 else (if b < 5 then 5143654676628320637663905 else 4487366828147890192570180))) else (if b < 9 then (if b < 7 then 6368539451327123100188934 else (if b < 8 then 4929404006965435672992575 else 5359333422005629842449655)) else (if b < 10 then 6652058301159236806611912 else (if b < 11 then 5982732455235822040179503 else 4847965698779874571318786)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4097601469450044307468408 else (if b < 14 then 5695230885874006107290232 else 5827003293678504707593053)) else (if b < 16 then 5568582927438392864427021 else (if b < 17 then 5641825873629228918446594 else 4893741081793927520020945))) else (if b < 21 then (if b < 19 then 4963671255091615758897690 else (if b < 20 then 5288438347391505984499277 else 5090210671976964463145524)) else (if b < 23 then (if b < 22 then 6436381003408256882205678 else 5168999304666183130559183) else (if b < 24 then 5293305992046623635058539 else 5506458985369145784833356))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4566400246669063252953701 else (if b < 27 then 5188796599226249757524588 else 5420394110664092946231901)) else (if b < 29 then 4612173254173660899322266 else (if b < 30 then 5542409607934046577450255 else 5010052892547116292567546))) else (if b < 34 then (if b < 32 then 7098995804016676446185449 else (if b < 33 then 5820944982700036271774992 else 4565445164902665729166887)) else (if b < 35 then 5910025204878560861448239 else (if b < 36 then 6188152077598938247345833 else 6565305801326545122251216)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4814613159569418282431936 else (if b < 39 then 5825856662005017480224013 else 5299180204680742376107255)) else (if b < 41 then 5088284570403063647986992 else (if b < 42 then 5337610098222640534267462 else 6043539046461000668683606))) else (if b < 46 then (if b < 44 then 4439611177172975387393083 else (if b < 45 then 5118645912203168984807670 else 5269348544774606503696962)) else (if b < 48 then (if b < 47 then 5420590323745918486277621 else 4807909406910153144893127) else (if b < 49 then 5811985545887637687706295 else 7629061913123568866612266))))))

theorem alpha_row_237 : alphaRow 237 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 237 380000000000000000000000000 alphaValues237
  · intro b
    fin_cases b
    · exact alpha_part_237_0
    · exact alpha_part_237_1
    · exact alpha_part_237_2
    · exact alpha_part_237_3
    · exact alpha_part_237_4
    · exact alpha_part_237_5
    · exact alpha_part_237_6
    · exact alpha_part_237_7
    · exact alpha_part_237_8
    · exact alpha_part_237_9
    · exact alpha_part_237_10
    · exact alpha_part_237_11
    · exact alpha_part_237_12
    · exact alpha_part_237_13
    · exact alpha_part_237_14
    · exact alpha_part_237_15
    · exact alpha_part_237_16
    · exact alpha_part_237_17
    · exact alpha_part_237_18
    · exact alpha_part_237_19
    · exact alpha_part_237_20
    · exact alpha_part_237_21
    · exact alpha_part_237_22
    · exact alpha_part_237_23
    · exact alpha_part_237_24
    · exact alpha_part_237_25
    · exact alpha_part_237_26
    · exact alpha_part_237_27
    · exact alpha_part_237_28
    · exact alpha_part_237_29
    · exact alpha_part_237_30
    · exact alpha_part_237_31
    · exact alpha_part_237_32
    · exact alpha_part_237_33
    · exact alpha_part_237_34
    · exact alpha_part_237_35
    · exact alpha_part_237_36
    · exact alpha_part_237_37
    · exact alpha_part_237_38
    · exact alpha_part_237_39
    · exact alpha_part_237_40
    · exact alpha_part_237_41
    · exact alpha_part_237_42
    · exact alpha_part_237_43
    · exact alpha_part_237_44
    · exact alpha_part_237_45
    · exact alpha_part_237_46
    · exact alpha_part_237_47
    · exact alpha_part_237_48
    · exact alpha_part_237_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
