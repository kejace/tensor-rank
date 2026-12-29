module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized343 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r494 col / rDen col % 65536) + 1255194742930247604383880 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r504 col / rDen col % 65536) + 1227156839469556065525746 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r514 col / rDen col % 65536) + 1294946170906719861392674 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r524 col / rDen col % 65536) + 1248172814723527521136690 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r534 col / rDen col % 65536) + 1218371908984807276623715 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r544 col / rDen col % 65536) + 1425640516390062391125351 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r554 col / rDen col % 65536) + 1291440431201404568875264 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r564 col / rDen col % 65536) + 1070206262323242511966748 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r574 col / rDen col % 65536) + 1130697308582933422443976 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r584 col / rDen col % 65536) + 1145716280307229214596432 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r594 col / rDen col % 65536) + 1267088350253398112396812 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r604 col / rDen col % 65536) + 1627628752658099773925314 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r614 col / rDen col % 65536) + 1177975287753796582384641 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r624 col / rDen col % 65536) + 1165857047835201818233078 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r634 col / rDen col % 65536) + 1236670557582155652838651 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r644 col / rDen col % 65536) + 1195129378725185663942791 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r654 col / rDen col % 65536) + 1164258426566785349316496 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r664 col / rDen col % 65536) + 1261564480930528210111091 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r674 col / rDen col % 65536) + 1167151165153194112016718 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r684 col / rDen col % 65536) + 1204830891280858486919176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r694 col / rDen col % 65536) + 1761251964063468529096786 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r704 col / rDen col % 65536) + 1157966512392538988662135 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r714 col / rDen col % 65536) + 1211647818155199941064770 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r724 col / rDen col % 65536) + 1208205697167736505524025 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r734 col / rDen col % 65536) + 1235719072762110614413744 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r744 col / rDen col % 65536) + 1287321785436228936402352 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r754 col / rDen col % 65536) + 1191806835490956595008298 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r764 col / rDen col % 65536) + 1225083674923981899392555 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r774 col / rDen col % 65536) + 1238673247097851665734383 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r784 col / rDen col % 65536) + 575695561345271569260072 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r794 col / rDen col % 65536) + 1186979787336271144182412 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r804 col / rDen col % 65536) + 1352238624496485650997224 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r814 col / rDen col % 65536) + 1197029961618973246292056 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r824 col / rDen col % 65536) + 1239922129696042028370470 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r834 col / rDen col % 65536) + 1235513695569597852800783 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r844 col / rDen col % 65536) + 1193778432703495301375175 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r854 col / rDen col % 65536) + 1182492876480109609434260 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r864 col / rDen col % 65536) + 1273590396931856222903036 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r874 col / rDen col % 65536) + 1184315318323626524873548 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r884 col / rDen col % 65536) + 1205023334815336145856570 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r894 col / rDen col % 65536) + 1185646204008309478234051 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r904 col / rDen col % 65536) + 1187788443145774754720549 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r914 col / rDen col % 65536) + 1188124106119013969634086 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r924 col / rDen col % 65536) + 1263757098395142381735844 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r934 col / rDen col % 65536) + 1236488067776066637540628 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r944 col / rDen col % 65536) + 1210081607596910598272608 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r954 col / rDen col % 65536) + 1430078823330426886703010 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r964 col / rDen col % 65536) + 1234578086580989843524984 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r974 col / rDen col % 65536) + 1205570237838487255862894 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177854830396590924923279053 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_343 (col : Nat) : specialized343 col = jrNat 343 col := by
  rfl

def alphaSpecial343 (b : Nat) : Nat :=
  sumNat (fun j => (specialized343 (20*b+j) - if 343 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_343 (b : Nat) : alphaPart 343 b = alphaSpecial343 b := by
  unfold alphaPart alphaSpecial343
  simp only [specialized_correct_343]

theorem alpha_part_343_0 : alphaPart 343 0 = 6308559026888552793501166 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_1 : alphaPart 343 1 = 5499399214550070751814720 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_2 : alphaPart 343 2 = 6146250303224238581661463 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_3 : alphaPart 343 3 = 9422028521454018878758336 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_4 : alphaPart 343 4 = 6527162924667903160206534 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_5 : alphaPart 343 5 = 7396254253098974983521810 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_6 : alphaPart 343 6 = 5562772852766903580247593 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_7 : alphaPart 343 7 = 6327848892612211856087491 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_8 : alphaPart 343 8 = 5637907444612679771510669 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_9 : alphaPart 343 9 = 6274620738908060379152408 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_10 : alphaPart 343 10 = 6955431385906834475056401 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_11 : alphaPart 343 11 = 7648937940594370403481497 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_12 : alphaPart 343 12 = 5776878915861054474273694 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_13 : alphaPart 343 13 = 5259854046374590855443459 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_14 : alphaPart 343 14 = 6347004952942853409670497 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_15 : alphaPart 343 15 = 7165001519692948040572244 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_16 : alphaPart 343 16 = 7214726786631624455961692 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_17 : alphaPart 343 17 = 7638523974384996600093267 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_18 : alphaPart 343 18 = 5839387966219016891539432 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_19 : alphaPart 343 19 = 5148440865043079576988327 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_20 : alphaPart 343 20 = 8695303338347826024980565 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_21 : alphaPart 343 21 = 6713919117260497227861285 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_22 : alphaPart 343 22 = 6756399573356413215672813 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_23 : alphaPart 343 23 = 6877838561420087564916442 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_24 : alphaPart 343 24 = 8654412689645946694673054 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_25 : alphaPart 343 25 = 7105479093576497446723157 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_26 : alphaPart 343 26 = 7477972125701882246450002 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_27 : alphaPart 343 27 = 5235740888775166634815186 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_28 : alphaPart 343 28 = 6278231358420851823686001 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_29 : alphaPart 343 29 = 6859406783967530635839084 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_30 : alphaPart 343 30 = 5524748029528037306042345 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_31 : alphaPart 343 31 = 7207822016851408747397568 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_32 : alphaPart 343 32 = 8690646911208248689535519 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_33 : alphaPart 343 33 = 8656975302679059829192951 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_34 : alphaPart 343 34 = 8189424792242272746836949 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_35 : alphaPart 343 35 = 6136047183373896809032292 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_36 : alphaPart 343 36 = 8371921570863266328729338 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_37 : alphaPart 343 37 = 8134663422217350511730751 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_38 : alphaPart 343 38 = 5342073167106945889784378 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_39 : alphaPart 343 39 = 6589879583823789718795659 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_40 : alphaPart 343 40 = 9774780499636580768535699 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_41 : alphaPart 343 41 = 6801615307814279560007663 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_42 : alphaPart 343 42 = 7954913828637587414074062 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_43 : alphaPart 343 43 = 6963130008114262864654183 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_44 : alphaPart 343 44 = 8069208104908122247335780 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_45 : alphaPart 343 45 = 8534135406974384185250566 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_46 : alphaPart 343 46 = 6457714306616410997037670 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_47 : alphaPart 343 47 = 7387712921062160869008064 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_48 : alphaPart 343 48 = 5106292086722807455922446 := by
  rw [alpha_special_eq_343]
  decide +kernel
theorem alpha_part_343_49 : alphaPart 343 49 = 7611115813446064451555207 := by
  rw [alpha_special_eq_343]
  decide +kernel

def alphaValues343 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6308559026888552793501166 else (if b < 2 then 5499399214550070751814720 else 6146250303224238581661463)) else (if b < 4 then 9422028521454018878758336 else (if b < 5 then 6527162924667903160206534 else 7396254253098974983521810))) else (if b < 9 then (if b < 7 then 5562772852766903580247593 else (if b < 8 then 6327848892612211856087491 else 5637907444612679771510669)) else (if b < 10 then 6274620738908060379152408 else (if b < 11 then 6955431385906834475056401 else 7648937940594370403481497)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5776878915861054474273694 else (if b < 14 then 5259854046374590855443459 else 6347004952942853409670497)) else (if b < 16 then 7165001519692948040572244 else (if b < 17 then 7214726786631624455961692 else 7638523974384996600093267))) else (if b < 21 then (if b < 19 then 5839387966219016891539432 else (if b < 20 then 5148440865043079576988327 else 8695303338347826024980565)) else (if b < 23 then (if b < 22 then 6713919117260497227861285 else 6756399573356413215672813) else (if b < 24 then 6877838561420087564916442 else 8654412689645946694673054))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7105479093576497446723157 else (if b < 27 then 7477972125701882246450002 else 5235740888775166634815186)) else (if b < 29 then 6278231358420851823686001 else (if b < 30 then 6859406783967530635839084 else 5524748029528037306042345))) else (if b < 34 then (if b < 32 then 7207822016851408747397568 else (if b < 33 then 8690646911208248689535519 else 8656975302679059829192951)) else (if b < 35 then 8189424792242272746836949 else (if b < 36 then 6136047183373896809032292 else 8371921570863266328729338)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8134663422217350511730751 else (if b < 39 then 5342073167106945889784378 else 6589879583823789718795659)) else (if b < 41 then 9774780499636580768535699 else (if b < 42 then 6801615307814279560007663 else 7954913828637587414074062))) else (if b < 46 then (if b < 44 then 6963130008114262864654183 else (if b < 45 then 8069208104908122247335780 else 8534135406974384185250566)) else (if b < 48 then (if b < 47 then 6457714306616410997037670 else 7387712921062160869008064) else (if b < 49 then 5106292086722807455922446 else 7611115813446064451555207))))))

theorem alpha_row_343 : alphaRow 343 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 343 380000000000000000000000000 alphaValues343
  · intro b
    fin_cases b
    · exact alpha_part_343_0
    · exact alpha_part_343_1
    · exact alpha_part_343_2
    · exact alpha_part_343_3
    · exact alpha_part_343_4
    · exact alpha_part_343_5
    · exact alpha_part_343_6
    · exact alpha_part_343_7
    · exact alpha_part_343_8
    · exact alpha_part_343_9
    · exact alpha_part_343_10
    · exact alpha_part_343_11
    · exact alpha_part_343_12
    · exact alpha_part_343_13
    · exact alpha_part_343_14
    · exact alpha_part_343_15
    · exact alpha_part_343_16
    · exact alpha_part_343_17
    · exact alpha_part_343_18
    · exact alpha_part_343_19
    · exact alpha_part_343_20
    · exact alpha_part_343_21
    · exact alpha_part_343_22
    · exact alpha_part_343_23
    · exact alpha_part_343_24
    · exact alpha_part_343_25
    · exact alpha_part_343_26
    · exact alpha_part_343_27
    · exact alpha_part_343_28
    · exact alpha_part_343_29
    · exact alpha_part_343_30
    · exact alpha_part_343_31
    · exact alpha_part_343_32
    · exact alpha_part_343_33
    · exact alpha_part_343_34
    · exact alpha_part_343_35
    · exact alpha_part_343_36
    · exact alpha_part_343_37
    · exact alpha_part_343_38
    · exact alpha_part_343_39
    · exact alpha_part_343_40
    · exact alpha_part_343_41
    · exact alpha_part_343_42
    · exact alpha_part_343_43
    · exact alpha_part_343_44
    · exact alpha_part_343_45
    · exact alpha_part_343_46
    · exact alpha_part_343_47
    · exact alpha_part_343_48
    · exact alpha_part_343_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
