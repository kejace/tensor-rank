module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized348 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r494 col / rDen col % 65536) + 1255194742930247604383880 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r504 col / rDen col % 65536) + 1227156839469556065525746 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r514 col / rDen col % 65536) + 1294946170906719861392674 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r524 col / rDen col % 65536) + 1248172814723527521136690 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r534 col / rDen col % 65536) + 1218371908984807276623715 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r544 col / rDen col % 65536) + 1425640516390062391125351 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r554 col / rDen col % 65536) + 1291440431201404568875264 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r564 col / rDen col % 65536) + 1070206262323242511966748 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r574 col / rDen col % 65536) + 1130697308582933422443976 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r584 col / rDen col % 65536) + 1145716280307229214596432 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r594 col / rDen col % 65536) + 1267088350253398112396812 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r604 col / rDen col % 65536) + 1627628752658099773925314 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r614 col / rDen col % 65536) + 1177975287753796582384641 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r624 col / rDen col % 65536) + 1165857047835201818233078 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r634 col / rDen col % 65536) + 1236670557582155652838651 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r644 col / rDen col % 65536) + 1195129378725185663942791 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r654 col / rDen col % 65536) + 1164258426566785349316496 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r664 col / rDen col % 65536) + 1261564480930528210111091 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r674 col / rDen col % 65536) + 1167151165153194112016718 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r684 col / rDen col % 65536) + 1204830891280858486919176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r694 col / rDen col % 65536) + 1761251964063468529096786 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r704 col / rDen col % 65536) + 1157966512392538988662135 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r714 col / rDen col % 65536) + 1211647818155199941064770 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r724 col / rDen col % 65536) + 1208205697167736505524025 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r734 col / rDen col % 65536) + 1235719072762110614413744 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r744 col / rDen col % 65536) + 1287321785436228936402352 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r754 col / rDen col % 65536) + 1191806835490956595008298 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r764 col / rDen col % 65536) + 1225083674923981899392555 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r774 col / rDen col % 65536) + 1238673247097851665734383 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r784 col / rDen col % 65536) + 575695561345271569260072 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r794 col / rDen col % 65536) + 1186979787336271144182412 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r804 col / rDen col % 65536) + 1352238624496485650997224 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r814 col / rDen col % 65536) + 1197029961618973246292056 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r824 col / rDen col % 65536) + 1239922129696042028370470 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r834 col / rDen col % 65536) + 1235513695569597852800783 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r844 col / rDen col % 65536) + 1193778432703495301375175 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r854 col / rDen col % 65536) + 1182492876480109609434260 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r864 col / rDen col % 65536) + 1273590396931856222903036 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r874 col / rDen col % 65536) + 1184315318323626524873548 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r884 col / rDen col % 65536) + 1205023334815336145856570 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r894 col / rDen col % 65536) + 1185646204008309478234051 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r904 col / rDen col % 65536) + 1187788443145774754720549 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r914 col / rDen col % 65536) + 1188124106119013969634086 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r924 col / rDen col % 65536) + 1263757098395142381735844 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r934 col / rDen col % 65536) + 1236488067776066637540628 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r944 col / rDen col % 65536) + 1210081607596910598272608 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r954 col / rDen col % 65536) + 1430078823330426886703010 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r964 col / rDen col % 65536) + 1234578086580989843524984 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r974 col / rDen col % 65536) + 1205570237838487255862894 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177934591953665775281314092 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_348 (col : Nat) : specialized348 col = jrNat 348 col := by
  rfl

def alphaSpecial348 (b : Nat) : Nat :=
  sumNat (fun j => (specialized348 (20*b+j) - if 348 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_348 (b : Nat) : alphaPart 348 b = alphaSpecial348 b := by
  unfold alphaPart alphaSpecial348
  simp only [specialized_correct_348]

theorem alpha_part_348_0 : alphaPart 348 0 = 8383125401350994572504443 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_1 : alphaPart 348 1 = 6471604382239320874779671 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_2 : alphaPart 348 2 = 7580915731281728626060511 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_3 : alphaPart 348 3 = 7796607211490779960032146 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_4 : alphaPart 348 4 = 7461155050406861084423729 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_5 : alphaPart 348 5 = 8936188480300903329043250 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_6 : alphaPart 348 6 = 6799376846711208809774546 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_7 : alphaPart 348 7 = 7533196078555462142773906 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_8 : alphaPart 348 8 = 8131166768200996173577396 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_9 : alphaPart 348 9 = 5539656421390147463330825 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_10 : alphaPart 348 10 = 8351517809984545706565987 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_11 : alphaPart 348 11 = 9347759308567727392243982 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_12 : alphaPart 348 12 = 9163386225443611529336776 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_13 : alphaPart 348 13 = 7288565394075893206960447 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_14 : alphaPart 348 14 = 6414328391551480068151598 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_15 : alphaPart 348 15 = 6828835456722095021320298 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_16 : alphaPart 348 16 = 7965001950730022515445396 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_17 : alphaPart 348 17 = 6247502530324566604750227 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_18 : alphaPart 348 18 = 7413267235785325613622969 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_19 : alphaPart 348 19 = 7155662206283776735986149 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_20 : alphaPart 348 20 = 9895608575974217935300650 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_21 : alphaPart 348 21 = 8120732245883059142870717 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_22 : alphaPart 348 22 = 8574530070610216729389913 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_23 : alphaPart 348 23 = 7362701186235425447423804 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_24 : alphaPart 348 24 = 7838782359477837048445508 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_25 : alphaPart 348 25 = 7558648438837310409582601 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_26 : alphaPart 348 26 = 5566413896021714102912828 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_27 : alphaPart 348 27 = 8374875301772349465827132 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_28 : alphaPart 348 28 = 6514954065754918049592189 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_29 : alphaPart 348 29 = 9122507381479664460007270 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_30 : alphaPart 348 30 = 4806821544016791364997175 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_31 : alphaPart 348 31 = 5727522658060136457996293 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_32 : alphaPart 348 32 = 5882157067698046565439816 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_33 : alphaPart 348 33 = 4824448465958030387174782 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_34 : alphaPart 348 34 = 8815858413379467462691307 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_35 : alphaPart 348 35 = 6913064555919199801398430 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_36 : alphaPart 348 36 = 7160042666494724690240815 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_37 : alphaPart 348 37 = 7366483596993500446626666 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_38 : alphaPart 348 38 = 6779428001749871922942476 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_39 : alphaPart 348 39 = 5380315542924711693506344 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_40 : alphaPart 348 40 = 7079698818669478702535321 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_41 : alphaPart 348 41 = 8507274664479628864449616 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_42 : alphaPart 348 42 = 9474786002199065974427102 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_43 : alphaPart 348 43 = 6802730436138075970700070 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_44 : alphaPart 348 44 = 7723061171869022481000023 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_45 : alphaPart 348 45 = 6021131844072011480855986 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_46 : alphaPart 348 46 = 6742069724287719757320085 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_47 : alphaPart 348 47 = 7788601118787561441367182 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_48 : alphaPart 348 48 = 8240519045786277556527384 := by
  rw [alpha_special_eq_348]
  decide +kernel
theorem alpha_part_348_49 : alphaPart 348 49 = 7038468629364482959537205 := by
  rw [alpha_special_eq_348]
  decide +kernel

def alphaValues348 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8383125401350994572504443 else (if b < 2 then 6471604382239320874779671 else 7580915731281728626060511)) else (if b < 4 then 7796607211490779960032146 else (if b < 5 then 7461155050406861084423729 else 8936188480300903329043250))) else (if b < 9 then (if b < 7 then 6799376846711208809774546 else (if b < 8 then 7533196078555462142773906 else 8131166768200996173577396)) else (if b < 10 then 5539656421390147463330825 else (if b < 11 then 8351517809984545706565987 else 9347759308567727392243982)))) else (if b < 18 then (if b < 15 then (if b < 13 then 9163386225443611529336776 else (if b < 14 then 7288565394075893206960447 else 6414328391551480068151598)) else (if b < 16 then 6828835456722095021320298 else (if b < 17 then 7965001950730022515445396 else 6247502530324566604750227))) else (if b < 21 then (if b < 19 then 7413267235785325613622969 else (if b < 20 then 7155662206283776735986149 else 9895608575974217935300650)) else (if b < 23 then (if b < 22 then 8120732245883059142870717 else 8574530070610216729389913) else (if b < 24 then 7362701186235425447423804 else 7838782359477837048445508))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7558648438837310409582601 else (if b < 27 then 5566413896021714102912828 else 8374875301772349465827132)) else (if b < 29 then 6514954065754918049592189 else (if b < 30 then 9122507381479664460007270 else 4806821544016791364997175))) else (if b < 34 then (if b < 32 then 5727522658060136457996293 else (if b < 33 then 5882157067698046565439816 else 4824448465958030387174782)) else (if b < 35 then 8815858413379467462691307 else (if b < 36 then 6913064555919199801398430 else 7160042666494724690240815)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7366483596993500446626666 else (if b < 39 then 6779428001749871922942476 else 5380315542924711693506344)) else (if b < 41 then 7079698818669478702535321 else (if b < 42 then 8507274664479628864449616 else 9474786002199065974427102))) else (if b < 46 then (if b < 44 then 6802730436138075970700070 else (if b < 45 then 7723061171869022481000023 else 6021131844072011480855986)) else (if b < 48 then (if b < 47 then 6742069724287719757320085 else 7788601118787561441367182) else (if b < 49 then 8240519045786277556527384 else 7038468629364482959537205))))))

theorem alpha_row_348 : alphaRow 348 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 348 380000000000000000000000000 alphaValues348
  · intro b
    fin_cases b
    · exact alpha_part_348_0
    · exact alpha_part_348_1
    · exact alpha_part_348_2
    · exact alpha_part_348_3
    · exact alpha_part_348_4
    · exact alpha_part_348_5
    · exact alpha_part_348_6
    · exact alpha_part_348_7
    · exact alpha_part_348_8
    · exact alpha_part_348_9
    · exact alpha_part_348_10
    · exact alpha_part_348_11
    · exact alpha_part_348_12
    · exact alpha_part_348_13
    · exact alpha_part_348_14
    · exact alpha_part_348_15
    · exact alpha_part_348_16
    · exact alpha_part_348_17
    · exact alpha_part_348_18
    · exact alpha_part_348_19
    · exact alpha_part_348_20
    · exact alpha_part_348_21
    · exact alpha_part_348_22
    · exact alpha_part_348_23
    · exact alpha_part_348_24
    · exact alpha_part_348_25
    · exact alpha_part_348_26
    · exact alpha_part_348_27
    · exact alpha_part_348_28
    · exact alpha_part_348_29
    · exact alpha_part_348_30
    · exact alpha_part_348_31
    · exact alpha_part_348_32
    · exact alpha_part_348_33
    · exact alpha_part_348_34
    · exact alpha_part_348_35
    · exact alpha_part_348_36
    · exact alpha_part_348_37
    · exact alpha_part_348_38
    · exact alpha_part_348_39
    · exact alpha_part_348_40
    · exact alpha_part_348_41
    · exact alpha_part_348_42
    · exact alpha_part_348_43
    · exact alpha_part_348_44
    · exact alpha_part_348_45
    · exact alpha_part_348_46
    · exact alpha_part_348_47
    · exact alpha_part_348_48
    · exact alpha_part_348_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
