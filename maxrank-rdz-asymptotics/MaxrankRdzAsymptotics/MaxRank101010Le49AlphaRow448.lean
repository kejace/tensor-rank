module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized448 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r494 col / rDen col % 65536) + 1170472080885899338664381 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r504 col / rDen col % 65536) + 1133839592424243580947271 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r514 col / rDen col % 65536) + 1311737331297143637498088 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r524 col / rDen col % 65536) + 1276677541735756290195426 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r534 col / rDen col % 65536) + 1238920809154753360196935 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r544 col / rDen col % 65536) + 1065356863436000242412479 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r554 col / rDen col % 65536) + 1156829462273032882990744 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r564 col / rDen col % 65536) + 1204825956776025691140604 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r574 col / rDen col % 65536) + 1241013499618856153030056 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r584 col / rDen col % 65536) + 1157862653819860085141008 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r594 col / rDen col % 65536) + 1143361760799265637824792 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r604 col / rDen col % 65536) + 1107017176432132114840072 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r614 col / rDen col % 65536) + 1119300845344635917319245 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r624 col / rDen col % 65536) + 1147659699129012357380950 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r634 col / rDen col % 65536) + 1261680306129916757924926 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r644 col / rDen col % 65536) + 1203325007684332646299246 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r654 col / rDen col % 65536) + 1217868615378381142738640 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r664 col / rDen col % 65536) + 1321382562620274054473686 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r674 col / rDen col % 65536) + 1228126077759589896571096 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r684 col / rDen col % 65536) + 992667444205709132156176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r694 col / rDen col % 65536) + 1257898574908262044834336 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r704 col / rDen col % 65536) + 1045517210490059549988274 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r714 col / rDen col % 65536) + 1198392019071094661896130 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r724 col / rDen col % 65536) + 1202226693772161459797867 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r734 col / rDen col % 65536) + 1189568614734955621297424 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r744 col / rDen col % 65536) + 1226618171535185477084278 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r754 col / rDen col % 65536) + 1214425312984609968866656 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r764 col / rDen col % 65536) + 1149096850357705346592083 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r774 col / rDen col % 65536) + 1161531721064965251708336 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r784 col / rDen col % 65536) + 1195658949452173949163620 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r794 col / rDen col % 65536) + 991567276853895239578200 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r804 col / rDen col % 65536) + 1021549544722825383330984 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r814 col / rDen col % 65536) + 1148646382721558126213336 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r824 col / rDen col % 65536) + 1256397793412309365647616 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r834 col / rDen col % 65536) + 1205949371883416431844704 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r844 col / rDen col % 65536) + 1236396892206346741190193 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r854 col / rDen col % 65536) + 1295567087074875839137010 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r864 col / rDen col % 65536) + 1171083729014474756411140 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r874 col / rDen col % 65536) + 1268059821897392869994788 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r884 col / rDen col % 65536) + 1225891195135375979701744 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r894 col / rDen col % 65536) + 1229079925250002118987806 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r904 col / rDen col % 65536) + 1244615779406784069861039 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r914 col / rDen col % 65536) + 1133478908933997810901844 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r924 col / rDen col % 65536) + 1262474715709201215450391 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r934 col / rDen col % 65536) + 1251798194774467950818100 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r944 col / rDen col % 65536) + 1205392278920793671807904 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r954 col / rDen col % 65536) + 1348897629140754887524580 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r964 col / rDen col % 65536) + 1252334097322935778298152 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r974 col / rDen col % 65536) + 1207298301907394256520720 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176577412610712141512411503 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_448 (col : Nat) : specialized448 col = jrNat 448 col := by
  rfl

def alphaSpecial448 (b : Nat) : Nat :=
  sumNat (fun j => (specialized448 (20*b+j) - if 448 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_448 (b : Nat) : alphaPart 448 b = alphaSpecial448 b := by
  unfold alphaPart alphaSpecial448
  simp only [specialized_correct_448]

theorem alpha_part_448_0 : alphaPart 448 0 = 4804433382882365330626300 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_1 : alphaPart 448 1 = 5369944541501442888356470 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_2 : alphaPart 448 2 = 6758382635564847456063768 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_3 : alphaPart 448 3 = 3928442610707035802062110 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_4 : alphaPart 448 4 = 5174978420769412067143163 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_5 : alphaPart 448 5 = 5079695221095595672121767 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_6 : alphaPart 448 6 = 3724390544453574853912191 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_7 : alphaPart 448 7 = 7624449877148594862844560 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_8 : alphaPart 448 8 = 5984097149663201186070520 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_9 : alphaPart 448 9 = 5755004411399690009616335 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_10 : alphaPart 448 10 = 5442395848499610234489887 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_11 : alphaPart 448 11 = 4298752086041486980198640 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_12 : alphaPart 448 12 = 5289721458574481671558117 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_13 : alphaPart 448 13 = 5446629002399444104121464 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_14 : alphaPart 448 14 = 4909919087791445265435932 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_15 : alphaPart 448 15 = 5135872621125657277385717 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_16 : alphaPart 448 16 = 5395389778085966673364894 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_17 : alphaPart 448 17 = 5094703734076542058097626 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_18 : alphaPart 448 18 = 4762354407020066408525109 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_19 : alphaPart 448 19 = 4519036379481877279688462 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_20 : alphaPart 448 20 = 7122738400753826714009686 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_21 : alphaPart 448 21 = 4578455004616230384796503 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_22 : alphaPart 448 22 = 4857562598472268476780326 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_23 : alphaPart 448 23 = 5041604937859172515818237 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_24 : alphaPart 448 24 = 5346763518181480230100234 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_25 : alphaPart 448 25 = 6333894161584981943637567 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_26 : alphaPart 448 26 = 5166984422777072268714682 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_27 : alphaPart 448 27 = 3980080246096993668300757 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_28 : alphaPart 448 28 = 3970171846895136179033071 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_29 : alphaPart 448 29 = 4782956065129337077352712 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_30 : alphaPart 448 30 = 7330801001447274347701799 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_31 : alphaPart 448 31 = 5581440212090071570802842 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_32 : alphaPart 448 32 = 5940530209694857376188294 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_33 : alphaPart 448 33 = 6510397779578387680458240 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_34 : alphaPart 448 34 = 5515489894300998460567880 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_35 : alphaPart 448 35 = 5154275840769006873343346 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_36 : alphaPart 448 36 = 5175557980468295808890825 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_37 : alphaPart 448 37 = 4744261986470999660596610 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_38 : alphaPart 448 38 = 5100452627414650711105542 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_39 : alphaPart 448 39 = 5879167315164145516229554 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_40 : alphaPart 448 40 = 6967720204976690762233072 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_41 : alphaPart 448 41 = 5661571218711391534437212 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_42 : alphaPart 448 42 = 6573593361544816080150842 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_43 : alphaPart 448 43 = 5709192864918173434798065 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_44 : alphaPart 448 44 = 3196214578688309438675884 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_45 : alphaPart 448 45 = 6749333516705188667231868 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_46 : alphaPart 448 46 = 5903356825752851898250334 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_47 : alphaPart 448 47 = 5637804182223731731233946 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_48 : alphaPart 448 48 = 5313472439019277692678617 := by
  rw [alpha_special_eq_448]
  decide +kernel
theorem alpha_part_448_49 : alphaPart 448 49 = 5772127459925529724222671 := by
  rw [alpha_special_eq_448]
  decide +kernel

def alphaValues448 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4804433382882365330626300 else (if b < 2 then 5369944541501442888356470 else 6758382635564847456063768)) else (if b < 4 then 3928442610707035802062110 else (if b < 5 then 5174978420769412067143163 else 5079695221095595672121767))) else (if b < 9 then (if b < 7 then 3724390544453574853912191 else (if b < 8 then 7624449877148594862844560 else 5984097149663201186070520)) else (if b < 10 then 5755004411399690009616335 else (if b < 11 then 5442395848499610234489887 else 4298752086041486980198640)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5289721458574481671558117 else (if b < 14 then 5446629002399444104121464 else 4909919087791445265435932)) else (if b < 16 then 5135872621125657277385717 else (if b < 17 then 5395389778085966673364894 else 5094703734076542058097626))) else (if b < 21 then (if b < 19 then 4762354407020066408525109 else (if b < 20 then 4519036379481877279688462 else 7122738400753826714009686)) else (if b < 23 then (if b < 22 then 4578455004616230384796503 else 4857562598472268476780326) else (if b < 24 then 5041604937859172515818237 else 5346763518181480230100234))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6333894161584981943637567 else (if b < 27 then 5166984422777072268714682 else 3980080246096993668300757)) else (if b < 29 then 3970171846895136179033071 else (if b < 30 then 4782956065129337077352712 else 7330801001447274347701799))) else (if b < 34 then (if b < 32 then 5581440212090071570802842 else (if b < 33 then 5940530209694857376188294 else 6510397779578387680458240)) else (if b < 35 then 5515489894300998460567880 else (if b < 36 then 5154275840769006873343346 else 5175557980468295808890825)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4744261986470999660596610 else (if b < 39 then 5100452627414650711105542 else 5879167315164145516229554)) else (if b < 41 then 6967720204976690762233072 else (if b < 42 then 5661571218711391534437212 else 6573593361544816080150842))) else (if b < 46 then (if b < 44 then 5709192864918173434798065 else (if b < 45 then 3196214578688309438675884 else 6749333516705188667231868)) else (if b < 48 then (if b < 47 then 5903356825752851898250334 else 5637804182223731731233946) else (if b < 49 then 5313472439019277692678617 else 5772127459925529724222671))))))

theorem alpha_row_448 : alphaRow 448 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 448 380000000000000000000000000 alphaValues448
  · intro b
    fin_cases b
    · exact alpha_part_448_0
    · exact alpha_part_448_1
    · exact alpha_part_448_2
    · exact alpha_part_448_3
    · exact alpha_part_448_4
    · exact alpha_part_448_5
    · exact alpha_part_448_6
    · exact alpha_part_448_7
    · exact alpha_part_448_8
    · exact alpha_part_448_9
    · exact alpha_part_448_10
    · exact alpha_part_448_11
    · exact alpha_part_448_12
    · exact alpha_part_448_13
    · exact alpha_part_448_14
    · exact alpha_part_448_15
    · exact alpha_part_448_16
    · exact alpha_part_448_17
    · exact alpha_part_448_18
    · exact alpha_part_448_19
    · exact alpha_part_448_20
    · exact alpha_part_448_21
    · exact alpha_part_448_22
    · exact alpha_part_448_23
    · exact alpha_part_448_24
    · exact alpha_part_448_25
    · exact alpha_part_448_26
    · exact alpha_part_448_27
    · exact alpha_part_448_28
    · exact alpha_part_448_29
    · exact alpha_part_448_30
    · exact alpha_part_448_31
    · exact alpha_part_448_32
    · exact alpha_part_448_33
    · exact alpha_part_448_34
    · exact alpha_part_448_35
    · exact alpha_part_448_36
    · exact alpha_part_448_37
    · exact alpha_part_448_38
    · exact alpha_part_448_39
    · exact alpha_part_448_40
    · exact alpha_part_448_41
    · exact alpha_part_448_42
    · exact alpha_part_448_43
    · exact alpha_part_448_44
    · exact alpha_part_448_45
    · exact alpha_part_448_46
    · exact alpha_part_448_47
    · exact alpha_part_448_48
    · exact alpha_part_448_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
