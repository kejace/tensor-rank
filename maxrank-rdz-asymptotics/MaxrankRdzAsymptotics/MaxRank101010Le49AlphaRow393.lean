module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized393 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1255398895633453605295234 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r983 col / rDen col % 65536))) + (1217293175028508562287348 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r993 col / rDen col % 65536))) + (1266283704122153359252600 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1003 col / rDen col % 65536))) + (1244952806369842218159760 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1013 col / rDen col % 65536))) + (1214099577904946581001901 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1023 col / rDen col % 65536))) + (1242012095155194348559249 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1033 col / rDen col % 65536))) + (1037619142673406980912327 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1043 col / rDen col % 65536))) + (858796033530724002289531 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1053 col / rDen col % 65536))) + (1190526085431885985071382 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1063 col / rDen col % 65536))) + (1252663793637099576176110 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1073 col / rDen col % 65536))) + (1114946721512185736100316 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1083 col / rDen col % 65536))) + (1223628942676058196656907 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1093 col / rDen col % 65536))) + (1162616353562153719601166 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1103 col / rDen col % 65536))) + (792028043772274189454760 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1113 col / rDen col % 65536))) + (1167327969714291354819637 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1123 col / rDen col % 65536))) + (1054789561628863157108462 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1133 col / rDen col % 65536))) + (1210586064338835197038144 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1143 col / rDen col % 65536))) + (1178824263852227627083692 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1153 col / rDen col % 65536))) + (1207877787249548458649308 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1163 col / rDen col % 65536))) + (1244085310626941890998166 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1173 col / rDen col % 65536))) + (1143969494301582835990963 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1183 col / rDen col % 65536))) + (1205219328258864167733078 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1193 col / rDen col % 65536))) + (1221494292462361592780984 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1203 col / rDen col % 65536))) + (1164734882520976772009158 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1213 col / rDen col % 65536))) + (1214874110121778089623814 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1223 col / rDen col % 65536))) + (1661341877160278117301071 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1233 col / rDen col % 65536))) + (1132006791587585818622031 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1243 col / rDen col % 65536))) + (1264271796100010397245062 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1253 col / rDen col % 65536))) + (1139938278174610023043714 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1263 col / rDen col % 65536))) + (1234196393392842845374517 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1273 col / rDen col % 65536))) + (1247994773398441605504224 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1283 col / rDen col % 65536))) + (1261097336783458332958588 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1293 col / rDen col % 65536))) + (1197162005950441825286764 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1303 col / rDen col % 65536))) + (1231928571983673728435591 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1313 col / rDen col % 65536))) + (1220348190591435432614236 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1323 col / rDen col % 65536))) + (1068852384841819914746551 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1333 col / rDen col % 65536))) + (1190749486943705033519040 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1343 col / rDen col % 65536))) + (1201736299468623636019415 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1353 col / rDen col % 65536))) + (1197396940666152207037312 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1363 col / rDen col % 65536))) + (1231895835950009305051981 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1373 col / rDen col % 65536))) + (968271429785195891757480 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1383 col / rDen col % 65536))) + (1204861157584848702232204 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1393 col / rDen col % 65536))) + (1208236634611241822241412 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1403 col / rDen col % 65536))) + (1270438083463401819462934 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1413 col / rDen col % 65536))) + (1199318342381079478357362 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1423 col / rDen col % 65536))) + (1305116295914773461573290 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1433 col / rDen col % 65536))) + (1197515365166706477481574 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1443 col / rDen col % 65536))) + (1589083713650469351720966 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1453 col / rDen col % 65536))) + (1301635598841438891112272 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177223373973196026649562055 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_393 (col : Nat) : specialized393 col = jrNat 393 col := by
  rfl

def alphaSpecial393 (b : Nat) : Nat :=
  sumNat (fun j => (specialized393 (20*b+j) - if 393 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_393 (b : Nat) : alphaPart 393 b = alphaSpecial393 b := by
  unfold alphaPart alphaSpecial393
  simp only [specialized_correct_393]

theorem alpha_part_393_0 : alphaPart 393 0 = 8197233810298978181816995 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_1 : alphaPart 393 1 = 5222693702729730610730193 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_2 : alphaPart 393 2 = 5186351273489793199073427 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_3 : alphaPart 393 3 = 6341359620760348421987951 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_4 : alphaPart 393 4 = 5178743624029015260295443 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_5 : alphaPart 393 5 = 5077898871988222590920591 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_6 : alphaPart 393 6 = 6249872080349325876157386 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_7 : alphaPart 393 7 = 6109445159188491406023191 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_8 : alphaPart 393 8 = 5602911706494547319156469 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_9 : alphaPart 393 9 = 5578301037368592632442422 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_10 : alphaPart 393 10 = 7431612509611701828539050 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_11 : alphaPart 393 11 = 7438449370954857068508890 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_12 : alphaPart 393 12 = 5040237301509399421393811 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_13 : alphaPart 393 13 = 6477831562906252108235823 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_14 : alphaPart 393 14 = 7936433562345683248330370 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_15 : alphaPart 393 15 = 7266510882039469461155094 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_16 : alphaPart 393 16 = 6198336599994723801506139 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_17 : alphaPart 393 17 = 6262442857617845233340695 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_18 : alphaPart 393 18 = 4461307524524895515979445 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_19 : alphaPart 393 19 = 7296933957494414856291196 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_20 : alphaPart 393 20 = 7422424315979226070497600 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_21 : alphaPart 393 21 = 5850364817577338519409814 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_22 : alphaPart 393 22 = 6527453930309869014653779 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_23 : alphaPart 393 23 = 3912987784455068583239660 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_24 : alphaPart 393 24 = 5386147268576498805366454 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_25 : alphaPart 393 25 = 5062428998161795914995516 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_26 : alphaPart 393 26 = 7601941817340293067985413 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_27 : alphaPart 393 27 = 5125094292810264267919212 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_28 : alphaPart 393 28 = 5730423042596969771143082 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_29 : alphaPart 393 29 = 5337783884849858145830797 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_30 : alphaPart 393 30 = 7403411861946347736013223 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_31 : alphaPart 393 31 = 8089596265290099532261009 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_32 : alphaPart 393 32 = 6849164044301521926116656 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_33 : alphaPart 393 33 = 8734990819410948424615390 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_34 : alphaPart 393 34 = 4448827258726582441112985 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_35 : alphaPart 393 35 = 4884065770153260225740234 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_36 : alphaPart 393 36 = 5084775475073296759016098 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_37 : alphaPart 393 37 = 5069955021651557215519583 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_38 : alphaPart 393 38 = 5232633558680159210088447 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_39 : alphaPart 393 39 = 6251742661793458482124566 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_40 : alphaPart 393 40 = 8013460715112114616315194 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_41 : alphaPart 393 41 = 7716201286888060498836154 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_42 : alphaPart 393 42 = 5552230028276267992722019 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_43 : alphaPart 393 43 = 6038687841386064739689235 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_44 : alphaPart 393 44 = 6675110341181226928722335 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_45 : alphaPart 393 45 = 7588659275215990914367192 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_46 : alphaPart 393 46 = 6288441550299658050224397 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_47 : alphaPart 393 47 = 7832488097945988806058147 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_48 : alphaPart 393 48 = 7274030572905936985358763 := by
  rw [alpha_special_eq_393]
  decide +kernel
theorem alpha_part_393_49 : alphaPart 393 49 = 5240196635335499982969988 := by
  rw [alpha_special_eq_393]
  decide +kernel

def alphaValues393 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8197233810298978181816995 else (if b < 2 then 5222693702729730610730193 else 5186351273489793199073427)) else (if b < 4 then 6341359620760348421987951 else (if b < 5 then 5178743624029015260295443 else 5077898871988222590920591))) else (if b < 9 then (if b < 7 then 6249872080349325876157386 else (if b < 8 then 6109445159188491406023191 else 5602911706494547319156469)) else (if b < 10 then 5578301037368592632442422 else (if b < 11 then 7431612509611701828539050 else 7438449370954857068508890)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5040237301509399421393811 else (if b < 14 then 6477831562906252108235823 else 7936433562345683248330370)) else (if b < 16 then 7266510882039469461155094 else (if b < 17 then 6198336599994723801506139 else 6262442857617845233340695))) else (if b < 21 then (if b < 19 then 4461307524524895515979445 else (if b < 20 then 7296933957494414856291196 else 7422424315979226070497600)) else (if b < 23 then (if b < 22 then 5850364817577338519409814 else 6527453930309869014653779) else (if b < 24 then 3912987784455068583239660 else 5386147268576498805366454))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5062428998161795914995516 else (if b < 27 then 7601941817340293067985413 else 5125094292810264267919212)) else (if b < 29 then 5730423042596969771143082 else (if b < 30 then 5337783884849858145830797 else 7403411861946347736013223))) else (if b < 34 then (if b < 32 then 8089596265290099532261009 else (if b < 33 then 6849164044301521926116656 else 8734990819410948424615390)) else (if b < 35 then 4448827258726582441112985 else (if b < 36 then 4884065770153260225740234 else 5084775475073296759016098)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5069955021651557215519583 else (if b < 39 then 5232633558680159210088447 else 6251742661793458482124566)) else (if b < 41 then 8013460715112114616315194 else (if b < 42 then 7716201286888060498836154 else 5552230028276267992722019))) else (if b < 46 then (if b < 44 then 6038687841386064739689235 else (if b < 45 then 6675110341181226928722335 else 7588659275215990914367192)) else (if b < 48 then (if b < 47 then 6288441550299658050224397 else 7832488097945988806058147) else (if b < 49 then 7274030572905936985358763 else 5240196635335499982969988))))))

theorem alpha_row_393 : alphaRow 393 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 393 380000000000000000000000000 alphaValues393
  · intro b
    fin_cases b
    · exact alpha_part_393_0
    · exact alpha_part_393_1
    · exact alpha_part_393_2
    · exact alpha_part_393_3
    · exact alpha_part_393_4
    · exact alpha_part_393_5
    · exact alpha_part_393_6
    · exact alpha_part_393_7
    · exact alpha_part_393_8
    · exact alpha_part_393_9
    · exact alpha_part_393_10
    · exact alpha_part_393_11
    · exact alpha_part_393_12
    · exact alpha_part_393_13
    · exact alpha_part_393_14
    · exact alpha_part_393_15
    · exact alpha_part_393_16
    · exact alpha_part_393_17
    · exact alpha_part_393_18
    · exact alpha_part_393_19
    · exact alpha_part_393_20
    · exact alpha_part_393_21
    · exact alpha_part_393_22
    · exact alpha_part_393_23
    · exact alpha_part_393_24
    · exact alpha_part_393_25
    · exact alpha_part_393_26
    · exact alpha_part_393_27
    · exact alpha_part_393_28
    · exact alpha_part_393_29
    · exact alpha_part_393_30
    · exact alpha_part_393_31
    · exact alpha_part_393_32
    · exact alpha_part_393_33
    · exact alpha_part_393_34
    · exact alpha_part_393_35
    · exact alpha_part_393_36
    · exact alpha_part_393_37
    · exact alpha_part_393_38
    · exact alpha_part_393_39
    · exact alpha_part_393_40
    · exact alpha_part_393_41
    · exact alpha_part_393_42
    · exact alpha_part_393_43
    · exact alpha_part_393_44
    · exact alpha_part_393_45
    · exact alpha_part_393_46
    · exact alpha_part_393_47
    · exact alpha_part_393_48
    · exact alpha_part_393_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
