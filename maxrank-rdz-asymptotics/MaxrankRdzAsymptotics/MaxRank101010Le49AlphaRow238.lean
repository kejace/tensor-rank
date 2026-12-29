module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized238 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178241181419817862225287556 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_238 (col : Nat) : specialized238 col = jrNat 238 col := by
  rfl

def alphaSpecial238 (b : Nat) : Nat :=
  sumNat (fun j => (specialized238 (20*b+j) - if 238 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_238 (b : Nat) : alphaPart 238 b = alphaSpecial238 b := by
  unfold alphaPart alphaSpecial238
  simp only [specialized_correct_238]

theorem alpha_part_238_0 : alphaPart 238 0 = 3698875617002330409882526 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_1 : alphaPart 238 1 = 7719600648776121471847333 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_2 : alphaPart 238 2 = 4593450242493115909088968 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_3 : alphaPart 238 3 = 5213478038828952296794037 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_4 : alphaPart 238 4 = 5779784157785967228403826 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_5 : alphaPart 238 5 = 3475938996031670664387596 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_6 : alphaPart 238 6 = 4005452944680355468666328 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_7 : alphaPart 238 7 = 6791952487140421029265328 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_8 : alphaPart 238 8 = 5543751049855600517812088 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_9 : alphaPart 238 9 = 6007957486347727995004388 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_10 : alphaPart 238 10 = 5256495223090979248525560 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_11 : alphaPart 238 11 = 5344470009437838481301381 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_12 : alphaPart 238 12 = 4889657134323203567347611 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_13 : alphaPart 238 13 = 3704781974353905218725480 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_14 : alphaPart 238 14 = 6155981285278196007631902 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_15 : alphaPart 238 15 = 5260252709038674765450429 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_16 : alphaPart 238 16 = 5042199559945562546631868 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_17 : alphaPart 238 17 = 3957546029667384498191471 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_18 : alphaPart 238 18 = 5118773288153642770427282 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_19 : alphaPart 238 19 = 7367303472147904892492018 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_20 : alphaPart 238 20 = 4184059251069334710217906 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_21 : alphaPart 238 21 = 5461968306819606332759225 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_22 : alphaPart 238 22 = 5820264671729367317954462 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_23 : alphaPart 238 23 = 4595589229670283833684270 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_24 : alphaPart 238 24 = 4738341163147482318497087 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_25 : alphaPart 238 25 = 5051773983744169246392530 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_26 : alphaPart 238 26 = 5254860645872971645927512 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_27 : alphaPart 238 27 = 4949303666699635698796646 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_28 : alphaPart 238 28 = 4854994112038695086017445 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_29 : alphaPart 238 29 = 5428745775597938653732862 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_30 : alphaPart 238 30 = 4033503136584009969337417 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_31 : alphaPart 238 31 = 5672236397391216551795390 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_32 : alphaPart 238 32 = 4250040976916404626641858 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_33 : alphaPart 238 33 = 4846680314165199787482150 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_34 : alphaPart 238 34 = 4655916370916557603454132 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_35 : alphaPart 238 35 = 6424203146033670778223842 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_36 : alphaPart 238 36 = 4881831594270500510154724 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_37 : alphaPart 238 37 = 6194603728111397833778238 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_38 : alphaPart 238 38 = 4021875491613699254504393 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_39 : alphaPart 238 39 = 5866286860132736846517936 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_40 : alphaPart 238 40 = 3991768304777309366611022 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_41 : alphaPart 238 41 = 5805682147265500829556227 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_42 : alphaPart 238 42 = 6772338685999348504102309 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_43 : alphaPart 238 43 = 4339216996219243904771389 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_44 : alphaPart 238 44 = 5535430309297629893495363 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_45 : alphaPart 238 45 = 4072810425394123312262848 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_46 : alphaPart 238 46 = 3992970824211570776861263 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_47 : alphaPart 238 47 = 5695270817227477293126230 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_48 : alphaPart 238 48 = 3836432896674134132485134 := by
  rw [alpha_special_eq_238]
  decide +kernel
theorem alpha_part_238_49 : alphaPart 238 49 = 4716646779251995939744287 := by
  rw [alpha_special_eq_238]
  decide +kernel

def alphaValues238 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3698875617002330409882526 else (if b < 2 then 7719600648776121471847333 else 4593450242493115909088968)) else (if b < 4 then 5213478038828952296794037 else (if b < 5 then 5779784157785967228403826 else 3475938996031670664387596))) else (if b < 9 then (if b < 7 then 4005452944680355468666328 else (if b < 8 then 6791952487140421029265328 else 5543751049855600517812088)) else (if b < 10 then 6007957486347727995004388 else (if b < 11 then 5256495223090979248525560 else 5344470009437838481301381)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4889657134323203567347611 else (if b < 14 then 3704781974353905218725480 else 6155981285278196007631902)) else (if b < 16 then 5260252709038674765450429 else (if b < 17 then 5042199559945562546631868 else 3957546029667384498191471))) else (if b < 21 then (if b < 19 then 5118773288153642770427282 else (if b < 20 then 7367303472147904892492018 else 4184059251069334710217906)) else (if b < 23 then (if b < 22 then 5461968306819606332759225 else 5820264671729367317954462) else (if b < 24 then 4595589229670283833684270 else 4738341163147482318497087))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5051773983744169246392530 else (if b < 27 then 5254860645872971645927512 else 4949303666699635698796646)) else (if b < 29 then 4854994112038695086017445 else (if b < 30 then 5428745775597938653732862 else 4033503136584009969337417))) else (if b < 34 then (if b < 32 then 5672236397391216551795390 else (if b < 33 then 4250040976916404626641858 else 4846680314165199787482150)) else (if b < 35 then 4655916370916557603454132 else (if b < 36 then 6424203146033670778223842 else 4881831594270500510154724)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6194603728111397833778238 else (if b < 39 then 4021875491613699254504393 else 5866286860132736846517936)) else (if b < 41 then 3991768304777309366611022 else (if b < 42 then 5805682147265500829556227 else 6772338685999348504102309))) else (if b < 46 then (if b < 44 then 4339216996219243904771389 else (if b < 45 then 5535430309297629893495363 else 4072810425394123312262848)) else (if b < 48 then (if b < 47 then 3992970824211570776861263 else 5695270817227477293126230) else (if b < 49 then 3836432896674134132485134 else 4716646779251995939744287))))))

theorem alpha_row_238 : alphaRow 238 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 238 380000000000000000000000000 alphaValues238
  · intro b
    fin_cases b
    · exact alpha_part_238_0
    · exact alpha_part_238_1
    · exact alpha_part_238_2
    · exact alpha_part_238_3
    · exact alpha_part_238_4
    · exact alpha_part_238_5
    · exact alpha_part_238_6
    · exact alpha_part_238_7
    · exact alpha_part_238_8
    · exact alpha_part_238_9
    · exact alpha_part_238_10
    · exact alpha_part_238_11
    · exact alpha_part_238_12
    · exact alpha_part_238_13
    · exact alpha_part_238_14
    · exact alpha_part_238_15
    · exact alpha_part_238_16
    · exact alpha_part_238_17
    · exact alpha_part_238_18
    · exact alpha_part_238_19
    · exact alpha_part_238_20
    · exact alpha_part_238_21
    · exact alpha_part_238_22
    · exact alpha_part_238_23
    · exact alpha_part_238_24
    · exact alpha_part_238_25
    · exact alpha_part_238_26
    · exact alpha_part_238_27
    · exact alpha_part_238_28
    · exact alpha_part_238_29
    · exact alpha_part_238_30
    · exact alpha_part_238_31
    · exact alpha_part_238_32
    · exact alpha_part_238_33
    · exact alpha_part_238_34
    · exact alpha_part_238_35
    · exact alpha_part_238_36
    · exact alpha_part_238_37
    · exact alpha_part_238_38
    · exact alpha_part_238_39
    · exact alpha_part_238_40
    · exact alpha_part_238_41
    · exact alpha_part_238_42
    · exact alpha_part_238_43
    · exact alpha_part_238_44
    · exact alpha_part_238_45
    · exact alpha_part_238_46
    · exact alpha_part_238_47
    · exact alpha_part_238_48
    · exact alpha_part_238_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
