module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized806 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177884595626964626713172934 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_806 (col : Nat) : specialized806 col = jrNat 806 col := by
  rfl

def alphaSpecial806 (b : Nat) : Nat :=
  sumNat (fun j => (specialized806 (20*b+j) - if 806 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_806 (b : Nat) : alphaPart 806 b = alphaSpecial806 b := by
  unfold alphaPart alphaSpecial806
  simp only [specialized_correct_806]

theorem alpha_part_806_0 : alphaPart 806 0 = 3546521884812842475141290 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_1 : alphaPart 806 1 = 4519701911003397268971794 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_2 : alphaPart 806 2 = 4795086930063880102768676 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_3 : alphaPart 806 3 = 3923376469272331984012736 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_4 : alphaPart 806 4 = 5089498083107987673200352 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_5 : alphaPart 806 5 = 5121110356026820319268581 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_6 : alphaPart 806 6 = 4623598361290793039166541 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_7 : alphaPart 806 7 = 3453566144472609082116230 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_8 : alphaPart 806 8 = 5445465722120732426861901 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_9 : alphaPart 806 9 = 5311742496650501867571246 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_10 : alphaPart 806 10 = 4726689904095461457144266 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_11 : alphaPart 806 11 = 6525819183089358994841240 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_12 : alphaPart 806 12 = 4532263659912609234703629 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_13 : alphaPart 806 13 = 4529058731423317066329202 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_14 : alphaPart 806 14 = 4819065729312502262588712 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_15 : alphaPart 806 15 = 3580768340355916500137531 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_16 : alphaPart 806 16 = 4144119376802325533140750 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_17 : alphaPart 806 17 = 3723661675618706548232295 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_18 : alphaPart 806 18 = 6239032100396172823603300 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_19 : alphaPart 806 19 = 3713155469404256269756830 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_20 : alphaPart 806 20 = 3114808043496123209282281 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_21 : alphaPart 806 21 = 4028761035463180121219929 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_22 : alphaPart 806 22 = 4243133014828870528108843 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_23 : alphaPart 806 23 = 4082596656094913363813516 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_24 : alphaPart 806 24 = 4397843971943776911898187 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_25 : alphaPart 806 25 = 5694835359173793177631810 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_26 : alphaPart 806 26 = 4859042281432821554968660 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_27 : alphaPart 806 27 = 4859757171883932539156480 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_28 : alphaPart 806 28 = 4462916355896609385387589 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_29 : alphaPart 806 29 = 6537976735491078009021334 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_30 : alphaPart 806 30 = 5730669877805549039182509 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_31 : alphaPart 806 31 = 4629391211318363210505820 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_32 : alphaPart 806 32 = 3513228996870554369193891 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_33 : alphaPart 806 33 = 3676215975170716247827220 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_34 : alphaPart 806 34 = 4076637431495890993099718 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_35 : alphaPart 806 35 = 5221582448565606813738350 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_36 : alphaPart 806 36 = 4724877138493399538751516 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_37 : alphaPart 806 37 = 4528058522905197314919723 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_38 : alphaPart 806 38 = 4340088245307922350636391 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_39 : alphaPart 806 39 = 3983924489720020869616461 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_40 : alphaPart 806 40 = 4275413705778933998640165 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_41 : alphaPart 806 41 = 3909138992779796271378258 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_42 : alphaPart 806 42 = 3906522683952640673100016 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_43 : alphaPart 806 43 = 3768760791219590343064590 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_44 : alphaPart 806 44 = 6102514402141639722608299 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_45 : alphaPart 806 45 = 5012392871273733937692428 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_46 : alphaPart 806 46 = 5077478480236844263507833 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_47 : alphaPart 806 47 = 3581481685477179132389792 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_48 : alphaPart 806 48 = 4171328953556885971346800 := by
  rw [alpha_special_eq_806]
  decide +kernel
theorem alpha_part_806_49 : alphaPart 806 49 = 5305056608843202063902559 := by
  rw [alpha_special_eq_806]
  decide +kernel

def alphaValues806 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3546521884812842475141290 else (if b < 2 then 4519701911003397268971794 else 4795086930063880102768676)) else (if b < 4 then 3923376469272331984012736 else (if b < 5 then 5089498083107987673200352 else 5121110356026820319268581))) else (if b < 9 then (if b < 7 then 4623598361290793039166541 else (if b < 8 then 3453566144472609082116230 else 5445465722120732426861901)) else (if b < 10 then 5311742496650501867571246 else (if b < 11 then 4726689904095461457144266 else 6525819183089358994841240)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4532263659912609234703629 else (if b < 14 then 4529058731423317066329202 else 4819065729312502262588712)) else (if b < 16 then 3580768340355916500137531 else (if b < 17 then 4144119376802325533140750 else 3723661675618706548232295))) else (if b < 21 then (if b < 19 then 6239032100396172823603300 else (if b < 20 then 3713155469404256269756830 else 3114808043496123209282281)) else (if b < 23 then (if b < 22 then 4028761035463180121219929 else 4243133014828870528108843) else (if b < 24 then 4082596656094913363813516 else 4397843971943776911898187))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5694835359173793177631810 else (if b < 27 then 4859042281432821554968660 else 4859757171883932539156480)) else (if b < 29 then 4462916355896609385387589 else (if b < 30 then 6537976735491078009021334 else 5730669877805549039182509))) else (if b < 34 then (if b < 32 then 4629391211318363210505820 else (if b < 33 then 3513228996870554369193891 else 3676215975170716247827220)) else (if b < 35 then 4076637431495890993099718 else (if b < 36 then 5221582448565606813738350 else 4724877138493399538751516)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4528058522905197314919723 else (if b < 39 then 4340088245307922350636391 else 3983924489720020869616461)) else (if b < 41 then 4275413705778933998640165 else (if b < 42 then 3909138992779796271378258 else 3906522683952640673100016))) else (if b < 46 then (if b < 44 then 3768760791219590343064590 else (if b < 45 then 6102514402141639722608299 else 5012392871273733937692428)) else (if b < 48 then (if b < 47 then 5077478480236844263507833 else 3581481685477179132389792) else (if b < 49 then 4171328953556885971346800 else 5305056608843202063902559))))))

theorem alpha_row_806 : alphaRow 806 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 806 380000000000000000000000000 alphaValues806
  · intro b
    fin_cases b
    · exact alpha_part_806_0
    · exact alpha_part_806_1
    · exact alpha_part_806_2
    · exact alpha_part_806_3
    · exact alpha_part_806_4
    · exact alpha_part_806_5
    · exact alpha_part_806_6
    · exact alpha_part_806_7
    · exact alpha_part_806_8
    · exact alpha_part_806_9
    · exact alpha_part_806_10
    · exact alpha_part_806_11
    · exact alpha_part_806_12
    · exact alpha_part_806_13
    · exact alpha_part_806_14
    · exact alpha_part_806_15
    · exact alpha_part_806_16
    · exact alpha_part_806_17
    · exact alpha_part_806_18
    · exact alpha_part_806_19
    · exact alpha_part_806_20
    · exact alpha_part_806_21
    · exact alpha_part_806_22
    · exact alpha_part_806_23
    · exact alpha_part_806_24
    · exact alpha_part_806_25
    · exact alpha_part_806_26
    · exact alpha_part_806_27
    · exact alpha_part_806_28
    · exact alpha_part_806_29
    · exact alpha_part_806_30
    · exact alpha_part_806_31
    · exact alpha_part_806_32
    · exact alpha_part_806_33
    · exact alpha_part_806_34
    · exact alpha_part_806_35
    · exact alpha_part_806_36
    · exact alpha_part_806_37
    · exact alpha_part_806_38
    · exact alpha_part_806_39
    · exact alpha_part_806_40
    · exact alpha_part_806_41
    · exact alpha_part_806_42
    · exact alpha_part_806_43
    · exact alpha_part_806_44
    · exact alpha_part_806_45
    · exact alpha_part_806_46
    · exact alpha_part_806_47
    · exact alpha_part_806_48
    · exact alpha_part_806_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
