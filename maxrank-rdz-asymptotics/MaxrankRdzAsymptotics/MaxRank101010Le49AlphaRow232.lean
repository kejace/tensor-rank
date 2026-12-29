module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized232 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 180121176686243121661045930 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_232 (col : Nat) : specialized232 col = jrNat 232 col := by
  rfl

def alphaSpecial232 (b : Nat) : Nat :=
  sumNat (fun j => (specialized232 (20*b+j) - if 232 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_232 (b : Nat) : alphaPart 232 b = alphaSpecial232 b := by
  unfold alphaPart alphaSpecial232
  simp only [specialized_correct_232]

theorem alpha_part_232_0 : alphaPart 232 0 = 4471909813476429249009304 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_1 : alphaPart 232 1 = 4705835814885087254840110 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_2 : alphaPart 232 2 = 5180935993259670944318033 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_3 : alphaPart 232 3 = 5004393794328356020952395 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_4 : alphaPart 232 4 = 6458058738627394436698086 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_5 : alphaPart 232 5 = 4555346813994169108248046 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_6 : alphaPart 232 6 = 5708687725846433875181223 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_7 : alphaPart 232 7 = 5609090487493252663776533 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_8 : alphaPart 232 8 = 6520316695937075401049674 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_9 : alphaPart 232 9 = 4812700082813444168794911 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_10 : alphaPart 232 10 = 5105140925190292839995581 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_11 : alphaPart 232 11 = 4973891333578212158572700 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_12 : alphaPart 232 12 = 5541108094309897490225225 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_13 : alphaPart 232 13 = 5171687488240092329615233 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_14 : alphaPart 232 14 = 5861365779687784098701827 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_15 : alphaPart 232 15 = 5530712520493544135887284 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_16 : alphaPart 232 16 = 5828559125338790464682921 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_17 : alphaPart 232 17 = 4438001335838914811160381 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_18 : alphaPart 232 18 = 5026424340185002320286619 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_19 : alphaPart 232 19 = 5671939617336408046843696 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_20 : alphaPart 232 20 = 5648549452721755918499517 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_21 : alphaPart 232 21 = 5694962501093936493666411 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_22 : alphaPart 232 22 = 3674781128751455963179290 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_23 : alphaPart 232 23 = 6413917620985469698874733 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_24 : alphaPart 232 24 = 5460348904183131342248453 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_25 : alphaPart 232 25 = 6142102456155384111697057 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_26 : alphaPart 232 26 = 6319436578670342700359485 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_27 : alphaPart 232 27 = 6280511233114593509532146 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_28 : alphaPart 232 28 = 4738572797835130928280246 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_29 : alphaPart 232 29 = 6132589510116181514329247 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_30 : alphaPart 232 30 = 4813778184222008108014728 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_31 : alphaPart 232 31 = 5363749791606212075041045 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_32 : alphaPart 232 32 = 4467717550382550840396615 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_33 : alphaPart 232 33 = 4634788194769997240063799 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_34 : alphaPart 232 34 = 4215232274843848987045795 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_35 : alphaPart 232 35 = 4726441753546107060176533 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_36 : alphaPart 232 36 = 5937521943740416747896804 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_37 : alphaPart 232 37 = 5597586993889664199372831 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_38 : alphaPart 232 38 = 6734129771111781894953193 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_39 : alphaPart 232 39 = 5623824272734743036765009 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_40 : alphaPart 232 40 = 5411873050673051693898952 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_41 : alphaPart 232 41 = 5824117090796273600708154 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_42 : alphaPart 232 42 = 7308121123249816074994921 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_43 : alphaPart 232 43 = 7480764004978199676806375 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_44 : alphaPart 232 44 = 4952898544926294798377688 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_45 : alphaPart 232 45 = 5931155928070671129651073 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_46 : alphaPart 232 46 = 7018881886392630278264941 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_47 : alphaPart 232 47 = 4953810321465588315825078 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_48 : alphaPart 232 48 = 5244156906453831430990125 := by
  rw [alpha_special_eq_232]
  decide +kernel
theorem alpha_part_232_49 : alphaPart 232 49 = 4473200966528210235145490 := by
  rw [alpha_special_eq_232]
  decide +kernel

def alphaValues232 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4471909813476429249009304 else (if b < 2 then 4705835814885087254840110 else 5180935993259670944318033)) else (if b < 4 then 5004393794328356020952395 else (if b < 5 then 6458058738627394436698086 else 4555346813994169108248046))) else (if b < 9 then (if b < 7 then 5708687725846433875181223 else (if b < 8 then 5609090487493252663776533 else 6520316695937075401049674)) else (if b < 10 then 4812700082813444168794911 else (if b < 11 then 5105140925190292839995581 else 4973891333578212158572700)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5541108094309897490225225 else (if b < 14 then 5171687488240092329615233 else 5861365779687784098701827)) else (if b < 16 then 5530712520493544135887284 else (if b < 17 then 5828559125338790464682921 else 4438001335838914811160381))) else (if b < 21 then (if b < 19 then 5026424340185002320286619 else (if b < 20 then 5671939617336408046843696 else 5648549452721755918499517)) else (if b < 23 then (if b < 22 then 5694962501093936493666411 else 3674781128751455963179290) else (if b < 24 then 6413917620985469698874733 else 5460348904183131342248453))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6142102456155384111697057 else (if b < 27 then 6319436578670342700359485 else 6280511233114593509532146)) else (if b < 29 then 4738572797835130928280246 else (if b < 30 then 6132589510116181514329247 else 4813778184222008108014728))) else (if b < 34 then (if b < 32 then 5363749791606212075041045 else (if b < 33 then 4467717550382550840396615 else 4634788194769997240063799)) else (if b < 35 then 4215232274843848987045795 else (if b < 36 then 4726441753546107060176533 else 5937521943740416747896804)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5597586993889664199372831 else (if b < 39 then 6734129771111781894953193 else 5623824272734743036765009)) else (if b < 41 then 5411873050673051693898952 else (if b < 42 then 5824117090796273600708154 else 7308121123249816074994921))) else (if b < 46 then (if b < 44 then 7480764004978199676806375 else (if b < 45 then 4952898544926294798377688 else 5931155928070671129651073)) else (if b < 48 then (if b < 47 then 7018881886392630278264941 else 4953810321465588315825078) else (if b < 49 then 5244156906453831430990125 else 4473200966528210235145490))))))

theorem alpha_row_232 : alphaRow 232 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 232 380000000000000000000000000 alphaValues232
  · intro b
    fin_cases b
    · exact alpha_part_232_0
    · exact alpha_part_232_1
    · exact alpha_part_232_2
    · exact alpha_part_232_3
    · exact alpha_part_232_4
    · exact alpha_part_232_5
    · exact alpha_part_232_6
    · exact alpha_part_232_7
    · exact alpha_part_232_8
    · exact alpha_part_232_9
    · exact alpha_part_232_10
    · exact alpha_part_232_11
    · exact alpha_part_232_12
    · exact alpha_part_232_13
    · exact alpha_part_232_14
    · exact alpha_part_232_15
    · exact alpha_part_232_16
    · exact alpha_part_232_17
    · exact alpha_part_232_18
    · exact alpha_part_232_19
    · exact alpha_part_232_20
    · exact alpha_part_232_21
    · exact alpha_part_232_22
    · exact alpha_part_232_23
    · exact alpha_part_232_24
    · exact alpha_part_232_25
    · exact alpha_part_232_26
    · exact alpha_part_232_27
    · exact alpha_part_232_28
    · exact alpha_part_232_29
    · exact alpha_part_232_30
    · exact alpha_part_232_31
    · exact alpha_part_232_32
    · exact alpha_part_232_33
    · exact alpha_part_232_34
    · exact alpha_part_232_35
    · exact alpha_part_232_36
    · exact alpha_part_232_37
    · exact alpha_part_232_38
    · exact alpha_part_232_39
    · exact alpha_part_232_40
    · exact alpha_part_232_41
    · exact alpha_part_232_42
    · exact alpha_part_232_43
    · exact alpha_part_232_44
    · exact alpha_part_232_45
    · exact alpha_part_232_46
    · exact alpha_part_232_47
    · exact alpha_part_232_48
    · exact alpha_part_232_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
