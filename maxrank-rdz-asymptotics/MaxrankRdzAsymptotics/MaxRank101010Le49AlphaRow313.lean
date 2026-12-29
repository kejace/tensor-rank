module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized313 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r491 col / rDen col % 65536) + 1121683980368923378503568 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r501 col / rDen col % 65536) + 1220322283860739808802050 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r511 col / rDen col % 65536) + 1196779983176910057699154 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r521 col / rDen col % 65536) + 1239276844347547834112635 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r531 col / rDen col % 65536) + 1225626199150048699388937 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r541 col / rDen col % 65536) + 1103120427713682891670201 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r551 col / rDen col % 65536) + 1183897882074782153377792 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r561 col / rDen col % 65536) + 1044533522153673889393012 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r571 col / rDen col % 65536) + 1308450271431887017407041 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r581 col / rDen col % 65536) + 766237168096420952207218 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r591 col / rDen col % 65536) + 1225696968429039747753160 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r601 col / rDen col % 65536) + 1312103881821669847355022 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r611 col / rDen col % 65536) + 1234891453760284443155521 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r621 col / rDen col % 65536) + 1229699578001603465176466 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r631 col / rDen col % 65536) + 1130261214048474942692455 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r641 col / rDen col % 65536) + 1254994465932950632314547 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r651 col / rDen col % 65536) + 1274048333116850421884596 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r661 col / rDen col % 65536) + 1200450918297989133405581 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r671 col / rDen col % 65536) + 1212712841408838311165011 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r681 col / rDen col % 65536) + 1207785887796856469388084 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r691 col / rDen col % 65536) + 1253179086667319099951587 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r701 col / rDen col % 65536) + 1296943817617775241153145 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r711 col / rDen col % 65536) + 1213476647875070683704436 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r721 col / rDen col % 65536) + 1216760285502947933709436 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r731 col / rDen col % 65536) + 1138040574093598151623333 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r741 col / rDen col % 65536) + 1358702626303961342715640 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r751 col / rDen col % 65536) + 1499096644040559308052109 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r761 col / rDen col % 65536) + 1189376712312886084632577 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r771 col / rDen col % 65536) + 1252077520473579922942933 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r781 col / rDen col % 65536) + 1142191740916567575082656 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r791 col / rDen col % 65536) + 1203928881792455158106791 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r801 col / rDen col % 65536) + 1104008293176420996986824 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r811 col / rDen col % 65536) + 1193327376704992318121866 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r821 col / rDen col % 65536) + 1222304871383899906912601 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r831 col / rDen col % 65536) + 1143600528856144126840604 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r841 col / rDen col % 65536) + 1238676930283340676598460 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r851 col / rDen col % 65536) + 1171950049174839201959180 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r861 col / rDen col % 65536) + 1215206075763357001974696 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r871 col / rDen col % 65536) + 1277529404635170038010467 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r881 col / rDen col % 65536) + 1241351947990842450321750 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r891 col / rDen col % 65536) + 1230020035941333729300051 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r901 col / rDen col % 65536) + 1235246801929443567005170 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r911 col / rDen col % 65536) + 1238363566752946975694711 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r921 col / rDen col % 65536) + 1166789144123001324839676 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r931 col / rDen col % 65536) + 1247654900088588880124905 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r941 col / rDen col % 65536) + 1285857087820844925344998 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r951 col / rDen col % 65536) + 1573351796528946672512297 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r961 col / rDen col % 65536) + 1191534627770556331878040 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r971 col / rDen col % 65536) + 1186566850483586195276534 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178794873668786234622279042 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_313 (col : Nat) : specialized313 col = jrNat 313 col := by
  rfl

def alphaSpecial313 (b : Nat) : Nat :=
  sumNat (fun j => (specialized313 (20*b+j) - if 313 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_313 (b : Nat) : alphaPart 313 b = alphaSpecial313 b := by
  unfold alphaPart alphaSpecial313
  simp only [specialized_correct_313]

theorem alpha_part_313_0 : alphaPart 313 0 = 5784992009254646658899074 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_1 : alphaPart 313 1 = 5015414674283965518178231 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_2 : alphaPart 313 2 = 4903025351970342954561710 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_3 : alphaPart 313 3 = 3003509802116371947530150 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_4 : alphaPart 313 4 = 5971377041075216347518953 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_5 : alphaPart 313 5 = 6152717756282881685402923 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_6 : alphaPart 313 6 = 4848435466099280718791739 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_7 : alphaPart 313 7 = 5440484647564362642563214 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_8 : alphaPart 313 8 = 5331031056174146054488951 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_9 : alphaPart 313 9 = 5197999682130585065709399 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_10 : alphaPart 313 10 = 6254958941103022204108478 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_11 : alphaPart 313 11 = 4992231998955830347946281 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_12 : alphaPart 313 12 = 5386559078867545353417581 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_13 : alphaPart 313 13 = 6549158469160139767260338 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_14 : alphaPart 313 14 = 5117055536746994599386101 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_15 : alphaPart 313 15 = 4980228551331352374357034 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_16 : alphaPart 313 16 = 5325191694093700730629648 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_17 : alphaPart 313 17 = 5260757863214040253832371 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_18 : alphaPart 313 18 = 6928987304746539534555440 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_19 : alphaPart 313 19 = 6095022165271066219046110 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_20 : alphaPart 313 20 = 6531769497337376094578910 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_21 : alphaPart 313 21 = 7092117173887520668248486 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_22 : alphaPart 313 22 = 6350265119636566910198839 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_23 : alphaPart 313 23 = 5639926557738750547594899 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_24 : alphaPart 313 24 = 5573280428117216449352310 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_25 : alphaPart 313 25 = 8679680982648715604381765 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_26 : alphaPart 313 26 = 7153457450079102361755401 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_27 : alphaPart 313 27 = 5895890048323396029094500 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_28 : alphaPart 313 28 = 6567003525389536411681909 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_29 : alphaPart 313 29 = 6085175348033033346550798 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_30 : alphaPart 313 30 = 9541263675478805415206845 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_31 : alphaPart 313 31 = 4658829646686726246058503 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_32 : alphaPart 313 32 = 6673782549602198310916035 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_33 : alphaPart 313 33 = 5697510630709722326486283 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_34 : alphaPart 313 34 = 7984279144241513342765649 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_35 : alphaPart 313 35 = 4127656958030544759448555 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_36 : alphaPart 313 36 = 6720195741633664063961649 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_37 : alphaPart 313 37 = 5153362409482416343256418 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_38 : alphaPart 313 38 = 6928695026966267626304769 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_39 : alphaPart 313 39 = 4737492254505760764213553 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_40 : alphaPart 313 40 = 6567186789448197726348129 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_41 : alphaPart 313 41 = 5471936238833562000900983 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_42 : alphaPart 313 42 = 4358388515261266818391482 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_43 : alphaPart 313 43 = 6763911396467906211518921 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_44 : alphaPart 313 44 = 4944124197540996870987325 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_45 : alphaPart 313 45 = 4482754947230207566432968 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_46 : alphaPart 313 46 = 5083153954702473951324166 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_47 : alphaPart 313 47 = 5448087186409655493082212 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_48 : alphaPart 313 48 = 5669669373490051893253255 := by
  rw [alpha_special_eq_313]
  decide +kernel
theorem alpha_part_313_49 : alphaPart 313 49 = 4258225588600922448655132 := by
  rw [alpha_special_eq_313]
  decide +kernel

def alphaValues313 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5784992009254646658899074 else (if b < 2 then 5015414674283965518178231 else 4903025351970342954561710)) else (if b < 4 then 3003509802116371947530150 else (if b < 5 then 5971377041075216347518953 else 6152717756282881685402923))) else (if b < 9 then (if b < 7 then 4848435466099280718791739 else (if b < 8 then 5440484647564362642563214 else 5331031056174146054488951)) else (if b < 10 then 5197999682130585065709399 else (if b < 11 then 6254958941103022204108478 else 4992231998955830347946281)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5386559078867545353417581 else (if b < 14 then 6549158469160139767260338 else 5117055536746994599386101)) else (if b < 16 then 4980228551331352374357034 else (if b < 17 then 5325191694093700730629648 else 5260757863214040253832371))) else (if b < 21 then (if b < 19 then 6928987304746539534555440 else (if b < 20 then 6095022165271066219046110 else 6531769497337376094578910)) else (if b < 23 then (if b < 22 then 7092117173887520668248486 else 6350265119636566910198839) else (if b < 24 then 5639926557738750547594899 else 5573280428117216449352310))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8679680982648715604381765 else (if b < 27 then 7153457450079102361755401 else 5895890048323396029094500)) else (if b < 29 then 6567003525389536411681909 else (if b < 30 then 6085175348033033346550798 else 9541263675478805415206845))) else (if b < 34 then (if b < 32 then 4658829646686726246058503 else (if b < 33 then 6673782549602198310916035 else 5697510630709722326486283)) else (if b < 35 then 7984279144241513342765649 else (if b < 36 then 4127656958030544759448555 else 6720195741633664063961649)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5153362409482416343256418 else (if b < 39 then 6928695026966267626304769 else 4737492254505760764213553)) else (if b < 41 then 6567186789448197726348129 else (if b < 42 then 5471936238833562000900983 else 4358388515261266818391482))) else (if b < 46 then (if b < 44 then 6763911396467906211518921 else (if b < 45 then 4944124197540996870987325 else 4482754947230207566432968)) else (if b < 48 then (if b < 47 then 5083153954702473951324166 else 5448087186409655493082212) else (if b < 49 then 5669669373490051893253255 else 4258225588600922448655132))))))

theorem alpha_row_313 : alphaRow 313 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 313 380000000000000000000000000 alphaValues313
  · intro b
    fin_cases b
    · exact alpha_part_313_0
    · exact alpha_part_313_1
    · exact alpha_part_313_2
    · exact alpha_part_313_3
    · exact alpha_part_313_4
    · exact alpha_part_313_5
    · exact alpha_part_313_6
    · exact alpha_part_313_7
    · exact alpha_part_313_8
    · exact alpha_part_313_9
    · exact alpha_part_313_10
    · exact alpha_part_313_11
    · exact alpha_part_313_12
    · exact alpha_part_313_13
    · exact alpha_part_313_14
    · exact alpha_part_313_15
    · exact alpha_part_313_16
    · exact alpha_part_313_17
    · exact alpha_part_313_18
    · exact alpha_part_313_19
    · exact alpha_part_313_20
    · exact alpha_part_313_21
    · exact alpha_part_313_22
    · exact alpha_part_313_23
    · exact alpha_part_313_24
    · exact alpha_part_313_25
    · exact alpha_part_313_26
    · exact alpha_part_313_27
    · exact alpha_part_313_28
    · exact alpha_part_313_29
    · exact alpha_part_313_30
    · exact alpha_part_313_31
    · exact alpha_part_313_32
    · exact alpha_part_313_33
    · exact alpha_part_313_34
    · exact alpha_part_313_35
    · exact alpha_part_313_36
    · exact alpha_part_313_37
    · exact alpha_part_313_38
    · exact alpha_part_313_39
    · exact alpha_part_313_40
    · exact alpha_part_313_41
    · exact alpha_part_313_42
    · exact alpha_part_313_43
    · exact alpha_part_313_44
    · exact alpha_part_313_45
    · exact alpha_part_313_46
    · exact alpha_part_313_47
    · exact alpha_part_313_48
    · exact alpha_part_313_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
