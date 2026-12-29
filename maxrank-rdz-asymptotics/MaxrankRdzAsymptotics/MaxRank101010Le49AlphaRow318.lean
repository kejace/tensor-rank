module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized318 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r491 col / rDen col % 65536) + 1121683980368923378503568 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r501 col / rDen col % 65536) + 1220322283860739808802050 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r511 col / rDen col % 65536) + 1196779983176910057699154 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r521 col / rDen col % 65536) + 1239276844347547834112635 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r531 col / rDen col % 65536) + 1225626199150048699388937 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r541 col / rDen col % 65536) + 1103120427713682891670201 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r551 col / rDen col % 65536) + 1183897882074782153377792 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r561 col / rDen col % 65536) + 1044533522153673889393012 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r571 col / rDen col % 65536) + 1308450271431887017407041 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r581 col / rDen col % 65536) + 766237168096420952207218 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r591 col / rDen col % 65536) + 1225696968429039747753160 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r601 col / rDen col % 65536) + 1312103881821669847355022 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r611 col / rDen col % 65536) + 1234891453760284443155521 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r621 col / rDen col % 65536) + 1229699578001603465176466 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r631 col / rDen col % 65536) + 1130261214048474942692455 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r641 col / rDen col % 65536) + 1254994465932950632314547 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r651 col / rDen col % 65536) + 1274048333116850421884596 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r661 col / rDen col % 65536) + 1200450918297989133405581 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r671 col / rDen col % 65536) + 1212712841408838311165011 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r681 col / rDen col % 65536) + 1207785887796856469388084 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r691 col / rDen col % 65536) + 1253179086667319099951587 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r701 col / rDen col % 65536) + 1296943817617775241153145 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r711 col / rDen col % 65536) + 1213476647875070683704436 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r721 col / rDen col % 65536) + 1216760285502947933709436 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r731 col / rDen col % 65536) + 1138040574093598151623333 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r741 col / rDen col % 65536) + 1358702626303961342715640 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r751 col / rDen col % 65536) + 1499096644040559308052109 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r761 col / rDen col % 65536) + 1189376712312886084632577 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r771 col / rDen col % 65536) + 1252077520473579922942933 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r781 col / rDen col % 65536) + 1142191740916567575082656 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r791 col / rDen col % 65536) + 1203928881792455158106791 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r801 col / rDen col % 65536) + 1104008293176420996986824 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r811 col / rDen col % 65536) + 1193327376704992318121866 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r821 col / rDen col % 65536) + 1222304871383899906912601 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r831 col / rDen col % 65536) + 1143600528856144126840604 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r841 col / rDen col % 65536) + 1238676930283340676598460 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r851 col / rDen col % 65536) + 1171950049174839201959180 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r861 col / rDen col % 65536) + 1215206075763357001974696 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r871 col / rDen col % 65536) + 1277529404635170038010467 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r881 col / rDen col % 65536) + 1241351947990842450321750 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r891 col / rDen col % 65536) + 1230020035941333729300051 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r901 col / rDen col % 65536) + 1235246801929443567005170 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r911 col / rDen col % 65536) + 1238363566752946975694711 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r921 col / rDen col % 65536) + 1166789144123001324839676 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r931 col / rDen col % 65536) + 1247654900088588880124905 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r941 col / rDen col % 65536) + 1285857087820844925344998 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r951 col / rDen col % 65536) + 1573351796528946672512297 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r961 col / rDen col % 65536) + 1191534627770556331878040 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r971 col / rDen col % 65536) + 1186566850483586195276534 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177827725718529653125297367 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_318 (col : Nat) : specialized318 col = jrNat 318 col := by
  rfl

def alphaSpecial318 (b : Nat) : Nat :=
  sumNat (fun j => (specialized318 (20*b+j) - if 318 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_318 (b : Nat) : alphaPart 318 b = alphaSpecial318 b := by
  unfold alphaPart alphaSpecial318
  simp only [specialized_correct_318]

theorem alpha_part_318_0 : alphaPart 318 0 = 6210730866886140066576095 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_1 : alphaPart 318 1 = 6805671765250553139739470 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_2 : alphaPart 318 2 = 5754676505808855706407271 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_3 : alphaPart 318 3 = 7618851868495923884631635 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_4 : alphaPart 318 4 = 6514905483918831603386451 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_5 : alphaPart 318 5 = 5947700163369500785310944 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_6 : alphaPart 318 6 = 6523666780640957934110987 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_7 : alphaPart 318 7 = 6048907075300285795821511 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_8 : alphaPart 318 8 = 5870783164472841041558908 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_9 : alphaPart 318 9 = 6918318589460030819087029 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_10 : alphaPart 318 10 = 7633054560584961213209306 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_11 : alphaPart 318 11 = 5281540155830100415969713 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_12 : alphaPart 318 12 = 5697968271725371596151688 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_13 : alphaPart 318 13 = 5622589279364307925338090 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_14 : alphaPart 318 14 = 7747081032433964986192884 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_15 : alphaPart 318 15 = 6700915096858059626658955 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_16 : alphaPart 318 16 = 6157105024001140848021464 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_17 : alphaPart 318 17 = 5981469257477619928145568 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_18 : alphaPart 318 18 = 7161111577929612199619326 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_19 : alphaPart 318 19 = 4911586952735227877822255 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_20 : alphaPart 318 20 = 5475972751513600772989858 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_21 : alphaPart 318 21 = 7068900255289952379723256 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_22 : alphaPart 318 22 = 5020464481118193507895754 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_23 : alphaPart 318 23 = 8170874080125804146333030 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_24 : alphaPart 318 24 = 6931288384015280997828301 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_25 : alphaPart 318 25 = 5453718866928501700097038 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_26 : alphaPart 318 26 = 5732090040434784216657668 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_27 : alphaPart 318 27 = 5881953659269328957660281 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_28 : alphaPart 318 28 = 5623864714434762529323667 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_29 : alphaPart 318 29 = 5927743805888355309099362 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_30 : alphaPart 318 30 = 6740070529456545414516976 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_31 : alphaPart 318 31 = 6339491922709070049352599 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_32 : alphaPart 318 32 = 6506172996767022431234049 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_33 : alphaPart 318 33 = 6222391898048346540718262 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_34 : alphaPart 318 34 = 6655934716955851679744075 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_35 : alphaPart 318 35 = 8598507541842288128225440 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_36 : alphaPart 318 36 = 4697477006127613240374553 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_37 : alphaPart 318 37 = 5355759800569373213942436 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_38 : alphaPart 318 38 = 5937813742021350786745295 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_39 : alphaPart 318 39 = 5500126565944986182416152 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_40 : alphaPart 318 40 = 6800589231227369880975448 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_41 : alphaPart 318 41 = 6405526986212928459620386 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_42 : alphaPart 318 42 = 7085085035263856562252794 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_43 : alphaPart 318 43 = 6970653296732702292713955 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_44 : alphaPart 318 44 = 7827554756411045552028075 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_45 : alphaPart 318 45 = 6727729250259325770027622 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_46 : alphaPart 318 46 = 6911620721670101271530409 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_47 : alphaPart 318 47 = 5713338799139562921132059 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_48 : alphaPart 318 48 = 5000812734275758703058025 := by
  rw [alpha_special_eq_318]
  decide +kernel
theorem alpha_part_318_49 : alphaPart 318 49 = 7095958827156307274531047 := by
  rw [alpha_special_eq_318]
  decide +kernel

def alphaValues318 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6210730866886140066576095 else (if b < 2 then 6805671765250553139739470 else 5754676505808855706407271)) else (if b < 4 then 7618851868495923884631635 else (if b < 5 then 6514905483918831603386451 else 5947700163369500785310944))) else (if b < 9 then (if b < 7 then 6523666780640957934110987 else (if b < 8 then 6048907075300285795821511 else 5870783164472841041558908)) else (if b < 10 then 6918318589460030819087029 else (if b < 11 then 7633054560584961213209306 else 5281540155830100415969713)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5697968271725371596151688 else (if b < 14 then 5622589279364307925338090 else 7747081032433964986192884)) else (if b < 16 then 6700915096858059626658955 else (if b < 17 then 6157105024001140848021464 else 5981469257477619928145568))) else (if b < 21 then (if b < 19 then 7161111577929612199619326 else (if b < 20 then 4911586952735227877822255 else 5475972751513600772989858)) else (if b < 23 then (if b < 22 then 7068900255289952379723256 else 5020464481118193507895754) else (if b < 24 then 8170874080125804146333030 else 6931288384015280997828301))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5453718866928501700097038 else (if b < 27 then 5732090040434784216657668 else 5881953659269328957660281)) else (if b < 29 then 5623864714434762529323667 else (if b < 30 then 5927743805888355309099362 else 6740070529456545414516976))) else (if b < 34 then (if b < 32 then 6339491922709070049352599 else (if b < 33 then 6506172996767022431234049 else 6222391898048346540718262)) else (if b < 35 then 6655934716955851679744075 else (if b < 36 then 8598507541842288128225440 else 4697477006127613240374553)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5355759800569373213942436 else (if b < 39 then 5937813742021350786745295 else 5500126565944986182416152)) else (if b < 41 then 6800589231227369880975448 else (if b < 42 then 6405526986212928459620386 else 7085085035263856562252794))) else (if b < 46 then (if b < 44 then 6970653296732702292713955 else (if b < 45 then 7827554756411045552028075 else 6727729250259325770027622)) else (if b < 48 then (if b < 47 then 6911620721670101271530409 else 5713338799139562921132059) else (if b < 49 then 5000812734275758703058025 else 7095958827156307274531047))))))

theorem alpha_row_318 : alphaRow 318 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 318 380000000000000000000000000 alphaValues318
  · intro b
    fin_cases b
    · exact alpha_part_318_0
    · exact alpha_part_318_1
    · exact alpha_part_318_2
    · exact alpha_part_318_3
    · exact alpha_part_318_4
    · exact alpha_part_318_5
    · exact alpha_part_318_6
    · exact alpha_part_318_7
    · exact alpha_part_318_8
    · exact alpha_part_318_9
    · exact alpha_part_318_10
    · exact alpha_part_318_11
    · exact alpha_part_318_12
    · exact alpha_part_318_13
    · exact alpha_part_318_14
    · exact alpha_part_318_15
    · exact alpha_part_318_16
    · exact alpha_part_318_17
    · exact alpha_part_318_18
    · exact alpha_part_318_19
    · exact alpha_part_318_20
    · exact alpha_part_318_21
    · exact alpha_part_318_22
    · exact alpha_part_318_23
    · exact alpha_part_318_24
    · exact alpha_part_318_25
    · exact alpha_part_318_26
    · exact alpha_part_318_27
    · exact alpha_part_318_28
    · exact alpha_part_318_29
    · exact alpha_part_318_30
    · exact alpha_part_318_31
    · exact alpha_part_318_32
    · exact alpha_part_318_33
    · exact alpha_part_318_34
    · exact alpha_part_318_35
    · exact alpha_part_318_36
    · exact alpha_part_318_37
    · exact alpha_part_318_38
    · exact alpha_part_318_39
    · exact alpha_part_318_40
    · exact alpha_part_318_41
    · exact alpha_part_318_42
    · exact alpha_part_318_43
    · exact alpha_part_318_44
    · exact alpha_part_318_45
    · exact alpha_part_318_46
    · exact alpha_part_318_47
    · exact alpha_part_318_48
    · exact alpha_part_318_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
