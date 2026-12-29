module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized228 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1223133741075022824788056 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r988 col / rDen col % 65536))) + (1470400781997810578952936 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r998 col / rDen col % 65536))) + (1034613944298694070148256 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1008 col / rDen col % 65536))) + (1221008514558566088087446 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1018 col / rDen col % 65536))) + (1169906696313009079613476 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1028 col / rDen col % 65536))) + (1002754738872034401947972 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1038 col / rDen col % 65536))) + (1232981347440079102590237 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1048 col / rDen col % 65536))) + (1178417536751211388364731 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1058 col / rDen col % 65536))) + (1187572356902301084118192 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1068 col / rDen col % 65536))) + (1246761506203882095486235 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1078 col / rDen col % 65536))) + (1317487970831195714049076 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1088 col / rDen col % 65536))) + (1225210240756662751809856 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1098 col / rDen col % 65536))) + (1117853592636690471723635 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1108 col / rDen col % 65536))) + (1223494730217878108056176 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1118 col / rDen col % 65536))) + (1190276416826281395684104 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1128 col / rDen col % 65536))) + (1414022776723576183008541 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1138 col / rDen col % 65536))) + (1118880480891269034359229 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1148 col / rDen col % 65536))) + (1191496317411959907355305 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1158 col / rDen col % 65536))) + (1245809226824912098414335 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1168 col / rDen col % 65536))) + (1234748967683187705186352 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1178 col / rDen col % 65536))) + (1169597331800445414141525 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1188 col / rDen col % 65536))) + (1211409230543174548497586 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1198 col / rDen col % 65536))) + (1130650723201289012006834 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1208 col / rDen col % 65536))) + (1216602091385267557707514 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1218 col / rDen col % 65536))) + (953128017389940513079375 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1228 col / rDen col % 65536))) + (1300144423111685450114000 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1238 col / rDen col % 65536))) + (1212539081726308609922812 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1248 col / rDen col % 65536))) + (979801320571691428528834 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1258 col / rDen col % 65536))) + (1364064243474900196414714 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1268 col / rDen col % 65536))) + (1196120291498175914541011 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1278 col / rDen col % 65536))) + (1231355649717711342218067 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1288 col / rDen col % 65536))) + (1029722884020173534580953 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1298 col / rDen col % 65536))) + (1207431144625395393761817 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1308 col / rDen col % 65536))) + (1168770992792288021118480 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1318 col / rDen col % 65536))) + (1208843647524836482009713 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1328 col / rDen col % 65536))) + (1353762548910880130614504 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1338 col / rDen col % 65536))) + (1300405088498782151620432 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1348 col / rDen col % 65536))) + (1209886136892101509197520 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1358 col / rDen col % 65536))) + (1211016375413203110892753 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1368 col / rDen col % 65536))) + (1223390571984181342074130 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1378 col / rDen col % 65536))) + (1224664226047767796433296 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1388 col / rDen col % 65536))) + (1194197086044311616338202 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1398 col / rDen col % 65536))) + (1193344457104584487221376 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1408 col / rDen col % 65536))) + (1485916534258351138579101 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1418 col / rDen col % 65536))) + (1180803817521384603724720 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1428 col / rDen col % 65536))) + (1214357589495888155256064 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1438 col / rDen col % 65536))) + (1199331214375987737442995 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1448 col / rDen col % 65536))) + (1214535521782192531042082 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1458 col / rDen col % 65536))) + (1144956608777726524056696 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 179294042603263624070267862 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_228 (col : Nat) : specialized228 col = jrNat 228 col := by
  rfl

def alphaSpecial228 (b : Nat) : Nat :=
  sumNat (fun j => (specialized228 (20*b+j) - if 228 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_228 (b : Nat) : alphaPart 228 b = alphaSpecial228 b := by
  unfold alphaPart alphaSpecial228
  simp only [specialized_correct_228]

theorem alpha_part_228_0 : alphaPart 228 0 = 5026383653495575740812070 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_1 : alphaPart 228 1 = 4957337773872204271206912 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_2 : alphaPart 228 2 = 6090777254677329708438408 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_3 : alphaPart 228 3 = 6515533137131088681120457 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_4 : alphaPart 228 4 = 5221068331508834686172972 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_5 : alphaPart 228 5 = 4422104568711651152364100 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_6 : alphaPart 228 6 = 4451844248798773641317310 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_7 : alphaPart 228 7 = 7210260817714948730009757 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_8 : alphaPart 228 8 = 5532751276725906990954209 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_9 : alphaPart 228 9 = 2965432177653121412544656 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_10 : alphaPart 228 10 = 5108930428008489212934934 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_11 : alphaPart 228 11 = 4190441422081589266570299 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_12 : alphaPart 228 12 = 4681853380174400435274719 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_13 : alphaPart 228 13 = 4562005398110488338729366 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_14 : alphaPart 228 14 = 5098307580055638338597380 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_15 : alphaPart 228 15 = 5087488514016899716631179 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_16 : alphaPart 228 16 = 6863912655464879400558729 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_17 : alphaPart 228 17 = 3868115518843009290113814 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_18 : alphaPart 228 18 = 4749024946438991225018262 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_19 : alphaPart 228 19 = 4549738517783098441168985 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_20 : alphaPart 228 20 = 4998076181441907156525492 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_21 : alphaPart 228 21 = 4007377120648790470588332 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_22 : alphaPart 228 22 = 6137357505291954414822330 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_23 : alphaPart 228 23 = 4577330211122134154340042 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_24 : alphaPart 228 24 = 3661256395385280436792953 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_25 : alphaPart 228 25 = 3814853213047155388110623 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_26 : alphaPart 228 26 = 6639143643707830884817643 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_27 : alphaPart 228 27 = 5408509915501406447262991 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_28 : alphaPart 228 28 = 4788427199731515067533883 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_29 : alphaPart 228 29 = 4517972147480718958154655 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_30 : alphaPart 228 30 = 4737075688899155256814307 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_31 : alphaPart 228 31 = 5037303095687443745379600 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_32 : alphaPart 228 32 = 4445948090664727632622342 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_33 : alphaPart 228 33 = 4899496256866431707825241 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_34 : alphaPart 228 34 = 8434546717823029847518962 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_35 : alphaPart 228 35 = 5640680450890191813107028 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_36 : alphaPart 228 36 = 3947588706481381386809200 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_37 : alphaPart 228 37 = 4264008900640341005019900 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_38 : alphaPart 228 38 = 6238010798472213728909675 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_39 : alphaPart 228 39 = 6690922007839330059999486 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_40 : alphaPart 228 40 = 4236357516236088743882843 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_41 : alphaPart 228 41 = 3715497773158360490650956 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_42 : alphaPart 228 42 = 5006449526285163303771811 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_43 : alphaPart 228 43 = 6173111694802203028297408 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_44 : alphaPart 228 44 = 5323170360121466555479078 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_45 : alphaPart 228 45 = 5371300358263674514471147 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_46 : alphaPart 228 46 = 4701318499104563838532234 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_47 : alphaPart 228 47 = 5018950426035503150997098 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_48 : alphaPart 228 48 = 6859325614869333651690518 := by
  rw [alpha_special_eq_228]
  decide +kernel
theorem alpha_part_228_49 : alphaPart 228 49 = 4904076585804215152098688 := by
  rw [alpha_special_eq_228]
  decide +kernel

def alphaValues228 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5026383653495575740812070 else (if b < 2 then 4957337773872204271206912 else 6090777254677329708438408)) else (if b < 4 then 6515533137131088681120457 else (if b < 5 then 5221068331508834686172972 else 4422104568711651152364100))) else (if b < 9 then (if b < 7 then 4451844248798773641317310 else (if b < 8 then 7210260817714948730009757 else 5532751276725906990954209)) else (if b < 10 then 2965432177653121412544656 else (if b < 11 then 5108930428008489212934934 else 4190441422081589266570299)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4681853380174400435274719 else (if b < 14 then 4562005398110488338729366 else 5098307580055638338597380)) else (if b < 16 then 5087488514016899716631179 else (if b < 17 then 6863912655464879400558729 else 3868115518843009290113814))) else (if b < 21 then (if b < 19 then 4749024946438991225018262 else (if b < 20 then 4549738517783098441168985 else 4998076181441907156525492)) else (if b < 23 then (if b < 22 then 4007377120648790470588332 else 6137357505291954414822330) else (if b < 24 then 4577330211122134154340042 else 3661256395385280436792953))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3814853213047155388110623 else (if b < 27 then 6639143643707830884817643 else 5408509915501406447262991)) else (if b < 29 then 4788427199731515067533883 else (if b < 30 then 4517972147480718958154655 else 4737075688899155256814307))) else (if b < 34 then (if b < 32 then 5037303095687443745379600 else (if b < 33 then 4445948090664727632622342 else 4899496256866431707825241)) else (if b < 35 then 8434546717823029847518962 else (if b < 36 then 5640680450890191813107028 else 3947588706481381386809200)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4264008900640341005019900 else (if b < 39 then 6238010798472213728909675 else 6690922007839330059999486)) else (if b < 41 then 4236357516236088743882843 else (if b < 42 then 3715497773158360490650956 else 5006449526285163303771811))) else (if b < 46 then (if b < 44 then 6173111694802203028297408 else (if b < 45 then 5323170360121466555479078 else 5371300358263674514471147)) else (if b < 48 then (if b < 47 then 4701318499104563838532234 else 5018950426035503150997098) else (if b < 49 then 6859325614869333651690518 else 4904076585804215152098688))))))

theorem alpha_row_228 : alphaRow 228 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 228 380000000000000000000000000 alphaValues228
  · intro b
    fin_cases b
    · exact alpha_part_228_0
    · exact alpha_part_228_1
    · exact alpha_part_228_2
    · exact alpha_part_228_3
    · exact alpha_part_228_4
    · exact alpha_part_228_5
    · exact alpha_part_228_6
    · exact alpha_part_228_7
    · exact alpha_part_228_8
    · exact alpha_part_228_9
    · exact alpha_part_228_10
    · exact alpha_part_228_11
    · exact alpha_part_228_12
    · exact alpha_part_228_13
    · exact alpha_part_228_14
    · exact alpha_part_228_15
    · exact alpha_part_228_16
    · exact alpha_part_228_17
    · exact alpha_part_228_18
    · exact alpha_part_228_19
    · exact alpha_part_228_20
    · exact alpha_part_228_21
    · exact alpha_part_228_22
    · exact alpha_part_228_23
    · exact alpha_part_228_24
    · exact alpha_part_228_25
    · exact alpha_part_228_26
    · exact alpha_part_228_27
    · exact alpha_part_228_28
    · exact alpha_part_228_29
    · exact alpha_part_228_30
    · exact alpha_part_228_31
    · exact alpha_part_228_32
    · exact alpha_part_228_33
    · exact alpha_part_228_34
    · exact alpha_part_228_35
    · exact alpha_part_228_36
    · exact alpha_part_228_37
    · exact alpha_part_228_38
    · exact alpha_part_228_39
    · exact alpha_part_228_40
    · exact alpha_part_228_41
    · exact alpha_part_228_42
    · exact alpha_part_228_43
    · exact alpha_part_228_44
    · exact alpha_part_228_45
    · exact alpha_part_228_46
    · exact alpha_part_228_47
    · exact alpha_part_228_48
    · exact alpha_part_228_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
